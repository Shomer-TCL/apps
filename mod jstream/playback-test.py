"""Native Android 11 exact-station fallback test. Only local synthetic PCM silence."""
import os, re, sqlite3, subprocess, tempfile, time, sys
from pathlib import Path
from xml.etree import ElementTree as ET
ADB=[os.environ.get('ADB','adb'),'-s',os.environ.get('ANDROID_SERIAL','emulator-5560')]
PKG='com.shomer.jstream'
def adb(*args,timeout=30):
    return subprocess.check_output(ADB+list(args),text=True,timeout=timeout,stderr=subprocess.STDOUT)
def fence():
    adb('shell','iptables -C OUTPUT ! -o lo -j REJECT && ip6tables -C OUTPUT ! -o lo -j REJECT')
def key(code):
    adb('shell','input','keyevent',code);time.sleep(.3)
def tree():
    adb('shell','uiautomator','dump','/sdcard/offline-playback-ui.xml',timeout=15)
    return list(ET.fromstring(adb('exec-out','cat','/sdcard/offline-playback-ui.xml',timeout=10)).iter('node'))
def rid(name):return lambda n:n.get('resource-id','').endswith('/'+name)
def text(s):return lambda n:n.get('text','')==s
def has(nodes,test):return any(test(n) for n in nodes)
def wait(test,label,timeout=60):
    end=time.monotonic()+timeout
    while time.monotonic()<end:
        try:
            n=tree()
            if test(n):
                print('PASS:',label,flush=True);return n
        except (subprocess.SubprocessError,ET.ParseError):pass
        time.sleep(.5)
    raise AssertionError(label)
def home(n):return has(n,rid('mainContent')) and has(n,rid('playButton'))
def elapsed(n):
    if not home(n):return False
    for v in n:
        if not rid('perinf')(v):continue
        shown=v.get('text','')
        if re.fullmatch(r'(?:\d+:)?\d{2}:\d{2}',shown):
            seconds=sum(int(x)*60**i for i,x in enumerate(reversed(shown.split(':'))))
            if seconds>0:return has(n,lambda x:rid('playButton')(x) and x.get('content-desc')=='Stop')
    return False
def status(name):
    if name=='Playing':return lambda n: home(n) and (has(n,lambda x:rid('perinf')(x) and text(name)(x)) or elapsed(n))
    return lambda n: home(n) and has(n,lambda x:rid('perinf')(x) and text(name)(x))
def focus_bounds(n):
    m=re.fullmatch(r'\[(\d+),(\d+)\]\[(\d+),(\d+)\]',n.get('bounds',''))
    return tuple(map(int,m.groups())) if m else None
def selected_row(nodes,label):
    chosen=[n for n in nodes if text(label)(n)]
    if len(chosen)!=1:return False
    row=chosen[0]
    if row.get('focused')=='true' or row.get('selected')=='true':return True
    child=focus_bounds(row)
    for n in nodes:
        p=focus_bounds(n)
        if (p and child and n.get('selected')=='true' and n.get('package')==PKG
            and not n.get('class','').endswith(('ListView','ScrollView','ViewPager'))
            and p[0]<=child[0] and p[1]<=child[1] and p[2]>=child[2] and p[3]>=child[3]):
            return True
    return False
def choose(label,index,names_expected=None,before_center=None):
    fence();key('KEYCODE_SOFT_RIGHT')
    wait(lambda n:has(n,rid('qualityHigh')) and has(n,rid('pager')) and has(n,text(label)),'synthetic station picker '+label)
    # The High tab receives focus on launch; down enters the first sorted row.
    # Exact label/row selection is checked when accessibility exposes the row.
    for _ in range(index+1):key('KEYCODE_DPAD_DOWN')
    nodes=tree()
    if not selected_row(nodes,label):
        # Some native ListView children expose only ListView focus, not row
        # selection; only synthetic rows are present and deterministic order
        # is checked before activation and exact Home title afterwards.
        names=[n.get('text') for n in nodes if rid('stationName')(n)]
        assert names==(names_expected or ['Synthetic A Slow','Synthetic B Fallback','Synthetic C Rejected']),names
        assert any(x.get('focused')=='true' and x.get('class','').endswith('ListView') for x in nodes),'no native ListView focus'
    if before_center is not None:before_center()
    key('KEYCODE_DPAD_CENTER')
    if before_center is None:
        wait(lambda n:home(n) and has(n,lambda x:rid('thestream')(x) and text(label)(x)),'Home selected exact '+label)
    else:
        wait(home,'Home after selected cached row vanished from current DB')
def logs():
    return adb('logcat','-d','-s','JStreamPlayback:I',timeout=15)
def count_log(marker):return logs().count(marker)
def pref_native():
    p=adb('shell','cat',f'/data/user/0/{PKG}/shared_prefs/{PKG}_preferences.xml')
    v=ET.fromstring(p).find("./boolean[@name='useNative']")
    return None if v is None else v.get('value')

# Guest-only local synthetic server (compiled separately, never APK payload).
STATE='/data/local/tmp/shomer-playback-test'
def counters():
    data=adb('shell','cat',STATE+'/counts')
    result={}
    for line in data.splitlines():
        k,sep,v=line.partition('=')
        assert sep and re.fullmatch(r'[a-z.-]+',k) and v.isdigit(),line
        result[k]=int(v)
    return result
def request_seen(route,mode,timeout=20):
    end=time.monotonic()+timeout
    while time.monotonic()<end:
        if count(route,mode):return
        time.sleep(.25)
    raise AssertionError(f'expected {route} {mode} fixture request absent')
def count(route,mode):
    return counters().get(route+'.'+mode,0)
def release_slow():
    adb('shell','touch',STATE+'/release-slow')

def seed(rows,path):
    with sqlite3.connect(path) as db:
        db.executescript('CREATE TABLE stations(_id text primary key,name text not null,url text not null,kbps integer,lv integer); CREATE INDEX nameidx ON stations(name); CREATE TABLE favs(_id integer primary key,station text not null); PRAGMA user_version=2;')
        db.executemany('INSERT INTO stations VALUES(?,?,?,?,?)',rows)
    adb('shell','am','force-stop',PKG)
    adb('push',str(path),'/data/local/tmp/jstream-playback-synthetic.db')
    adb('shell','set -e; d=/data/user/0/com.shomer.jstream; u=$(stat -c %u "$d"); g=$(stat -c %g "$d"); test "$u" -ge 10000; mkdir -p "$d/databases"; rm -f "$d/databases/stations.db-wal" "$d/databases/stations.db-shm" "$d/databases/stations.db-journal"; cp /data/local/tmp/jstream-playback-synthetic.db "$d/databases/stations.db"; chown "$u:$g" "$d/databases/stations.db"; chmod 600 "$d/databases/stations.db"; restorecon -RF "$d/databases"; rm /data/local/tmp/jstream-playback-synthetic.db')
    fence()
def verify_db(rows,path):
    adb('shell','am','force-stop',PKG);adb('pull',f'/data/user/0/{PKG}/databases/stations.db',str(path))
    with sqlite3.connect(f'file:{path}?mode=ro',uri=True) as db:
        assert db.execute('PRAGMA user_version').fetchone()==(2,)
        assert db.execute('SELECT _id,name,url,kbps,lv FROM stations ORDER BY _id').fetchall()==sorted(rows)
assert len(sys.argv)==3, 'usage: playback-test.py BUILD_TOOLS WORK'
bt,work=map(Path,sys.argv[1:])
src=Path(__file__).resolve().parent
classes=work/'playback-smoke-classes'
classes.mkdir(parents=True,exist_ok=True)
jar=work/'playback-smoke-classes.jar'
dex=work/'playback-smoke.zip'
subprocess.run(['javac','--release','8','-d',str(classes),str(src/'PlaybackSmokeServer.java'),str(src/'FixtureRows.java')],check=True)
subprocess.run(['jar','cf',str(jar),'-C',str(classes),'.'],check=True)
subprocess.run([str(bt/'d8'),'--min-api','21','--output',str(dex),str(jar)],check=True)
server=None
try:
    fence();adb('shell','am','force-stop',PKG)
    adb('shell','mkdir -p '+STATE+'; rm -f '+STATE+'/ready '+STATE+'/counts '+STATE+'/stop '+STATE+'/stopped '+STATE+'/release-slow '+STATE+'/pid')
    adb('push',str(dex),STATE+'/server.zip')
    server=subprocess.Popen(ADB+['shell',f'echo $$ > {STATE}/pid; CLASSPATH={STATE}/server.zip exec app_process /system/bin com.shomer.test.PlaybackSmokeServer {STATE}'],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    end=time.monotonic()+20
    port=None
    while time.monotonic()<end:
        if server.poll() is not None:raise AssertionError('guest fixture failed: '+server.communicate()[0])
        ready=adb('shell',f'cat {STATE}/ready 2>/dev/null || true').strip()
        if ready.isdigit():
            port=int(ready)
            assert 0<port<65536
            break
        time.sleep(.25)
    assert port is not None,'guest fixture failed to bind local loopback'
    fence()
    print('PASS: guest-local synthetic server bound loopback with external egress denied.',flush=True)
    with tempfile.TemporaryDirectory() as td:
        dbpath=Path(td)/'stations.db'
        rows=[('fixture-a','Synthetic A Slow',f'http://127.0.0.1:{port}/slow/',128,0),
              ('fixture-b','Synthetic B Fallback',f'http://127.0.0.1:{port}/fallback/',128,0),
              ('fixture-c','Synthetic C Rejected',f'http://127.0.0.1:{port}/rejected/',128,0)]
        seed(rows,dbpath)
        before=pref_native()
        assert before in (None,'false'),'default legacy player expected'
        fallback_baseline=count_log('Fallback: direct native player for selected station')
        adb('shell','am','start','-W','-n',f'{PKG}/com.brochos.jstream.activity.HomeActivity')
        wait(home,'playback test Home')
        choose('Synthetic A Slow',0);request_seen('slow','legacy')
        wait(lambda n:status('Preparing')(n) or status('Buffering')(n),'legacy engine preparing before explicit Stop')
        key('KEYCODE_DPAD_CENTER');wait(status('Stopped'),'explicit Stop cancels preparing attempt')
        release_slow()
        canceled_at=time.monotonic()
        choose('Synthetic B Fallback',1);request_seen('fallback','legacy')
        request_seen('fallback','native',timeout=60)
        wait(status('Playing'),'native MediaPlayer starts exact synthetic silent WAV after legacy failure',timeout=60)
        wait(elapsed,'native playback elapsed time advances on synthetic silence',timeout=20)
        assert count_log('Fallback: direct native player for selected station')==fallback_baseline+1
        # Check retired watchdog cannot restart the old station or stop current playback.
        time.sleep(max(0,27-(time.monotonic()-canceled_at)))
        wait(status('Playing'),'new native playback remains active past retired attempt deadline')
        assert count('slow','native')==0
        assert count_log('Fallback: direct native player for selected station')==fallback_baseline+1
        key('KEYCODE_DPAD_CENTER');wait(status('Stopped'),'explicit Stop ends active native playback')
        choose('Synthetic C Rejected',2);request_seen('rejected','legacy')
        wait(status('Stopped'),'HTTP 403 produces terminal stopped state',timeout=60)
        assert 'Station HTTP error (403)' in logs()
        assert count('rejected','native')==0
        assert count_log('Fallback: direct native player for selected station')==fallback_baseline+1
        assert pref_native()==before,'global streaming preference changed'
        assert counters().get('unexpected',0)==0,'selected station path unexpectedly modified'
        fence()
        verify_db(rows,Path(td)/'after.db')
        print('PASS: actual Android native silent playback, exactly one fallback, old attempt cancellation, Stop, unchanged preferences and no 403 retry.',flush=True)
        # Actual known station IDs, but exact synthetic loopback URLs: the
        # catalog resolver only rewrites known stale publisher URL strings.
        direct_rows=[('hdb','Synthetic D Direct JRoot',f'http://127.0.0.1:{port}/first-hdb/',128,0),
                     ('rkhmusic','Synthetic E Direct KCM',f'http://127.0.0.1:{port}/first-rkhmusic/',128,0),
                     ('fixture-document','Synthetic F Document',f'http://127.0.0.1:{port}/document/',128,0)]
        expected_names=[row[1] for row in direct_rows]
        seed(direct_rows,Path(td)/'direct.db')
        direct_baseline=count_log('Direct native first for selected known station')
        document_baseline=count_log('Station returned a non-audio document')
        adb('shell','am','start','-W','-n',f'{PKG}/com.brochos.jstream.activity.HomeActivity')
        wait(home,'direct-first test Home')
        for index,route in enumerate(('direct-hdb','direct-rkhmusic')):
            choose(expected_names[index],index,expected_names)
            request_seen(route,'native')
            wait(elapsed,'exact station ID native-first elapsed playback '+route,timeout=45)
            assert count(route,'legacy')==0,'known exact station attempted legacy first'
            assert count_log('Direct native first for selected known station')==direct_baseline+index+1
            assert count_log('Fallback: direct native player for selected station')==fallback_baseline+1
            key('KEYCODE_DPAD_CENTER');wait(status('Stopped'),'Stop exact native-first station')
        choose(expected_names[2],2,expected_names);request_seen('document','legacy')
        wait(status('Stopped'),'HTTP 200 HTML document terminal state',timeout=45)
        assert count_log('Station returned a non-audio document')==document_baseline+1
        assert count('document','native')==0,'nonmedia document must never lead to native fallback'
        assert count_log('Fallback: direct native player for selected station')==fallback_baseline+1
        assert pref_native()==before,'global streaming preference changed'
        assert counters().get('unexpected',0)==0,'selected station path unexpectedly modified'
        verify_db(direct_rows,Path(td)/'after-direct.db')
        print('PASS: exact hdb/rkhmusic native-first silent playback, no legacy request, HTTP 200 HTML rejection without fallback.',flush=True)
        # Reproduce an indefinitely preparing transport and cached station
        # selection removed by catalog refresh. All rows remain synthetic.
        deadline_rows=[('hdb','Synthetic G Stalled Direct',f'http://127.0.0.1:{port}/stall/',128,0),
                       ('fixture-missing','Synthetic H Vanished Row',f'http://127.0.0.1:{port}/missing/',128,0)]
        deadline_names=[row[1] for row in deadline_rows]
        seed(deadline_rows,Path(td)/'deadline.db')
        timeout_baseline=count_log('Station playback timed out')
        missing_baseline=count_log('Station unavailable in the current catalog')
        adb('shell','am','start','-W','-n',f'{PKG}/com.brochos.jstream.activity.HomeActivity')
        wait(home,'deadline test Home')
        choose(deadline_names[0],0,deadline_names)
        request_seen('stall','native')
        wait(status('Preparing'),'actual native attempt is preparing without HTTP response',timeout=10)
        wait(status('Stopped'),'native no-response preparation terminates at engine deadline',timeout=40)
        assert count_log('Station playback timed out')==timeout_baseline+1
        assert count('stall','legacy')==0
        assert count_log('Fallback: direct native player for selected station')==fallback_baseline+1
        def remove_cached_fixture():
            fence()
            out=adb('shell',f'CLASSPATH={STATE}/server.zip app_process /system/bin com.shomer.test.FixtureRows')
            assert 'PASS exact synthetic fixture row removed' in out,out
        choose(deadline_names[1],1,deadline_names,before_center=remove_cached_fixture)
        # Home could still show the previous Stopped status before the
        # asynchronous result. Wait for a new exact terminal event first.
        end=time.monotonic()+15
        while time.monotonic()<end:
            if count_log('Station unavailable in the current catalog')==missing_baseline+1:break
            time.sleep(.25)
        assert count_log('Station unavailable in the current catalog')==missing_baseline+1
        wait(status('Stopped'),'cached station missing from database terminates without engine',timeout=15)
        assert counters().get('unexpected',0)==0,'missing row started a media request'
        assert pref_native()==before
        verify_db(deadline_rows[:1],Path(td)/'after-deadline.db')
        print('PASS: actual native 25-second stalled preparation deadline and removed cached station lookup terminal.',flush=True)

finally:
    try:adb('shell','am','force-stop',PKG)
    finally:
        try:
            if server is not None:
                adb('shell','touch',STATE+'/stop')
                try:
                    out,_=server.communicate(timeout=15)
                except subprocess.TimeoutExpired:
                    # The shell exec's exact PID is owned only by this fixture.
                    adb('shell',f'p=$(cat {STATE}/pid); test -n "$p" && tr "\\000" " " < /proc/$p/cmdline | grep -q com.shomer.test.PlaybackSmokeServer && kill "$p"')
                    server.communicate(timeout=10)
                    raise AssertionError('guest fixture did not stop within 15 seconds')
                assert server.returncode==0,'guest fixture process failed: '+out
                assert adb('shell','cat',STATE+'/stopped').strip()=='1','guest fixture did not stop'
        finally:
            adb('shell','rm -rf',STATE)
            fence()
