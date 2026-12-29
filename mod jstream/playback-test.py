"""Native Android 11 exact-station fallback test. Only local synthetic PCM silence."""
import io, os, re, sqlite3, subprocess, tempfile, threading, time, wave
from collections import Counter
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from xml.etree import ElementTree as ET
from urllib.parse import urlsplit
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
def choose(label,index,names_expected=None):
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
    key('KEYCODE_DPAD_CENTER')
    wait(lambda n:home(n) and has(n,lambda x:rid('thestream')(x) and text(label)(x)),'Home selected exact '+label)
def logs():
    return adb('logcat','-d','-s','JStreamPlayback:I',timeout=15)
def count_log(marker):return logs().count(marker)
def pref_native():
    p=adb('shell','cat',f'/data/user/0/{PKG}/shared_prefs/{PKG}_preferences.xml')
    v=ET.fromstring(p).find("./boolean[@name='useNative']")
    return None if v is None else v.get('value')

# Generated zero-valued PCM frames only; never downloaded or musical audio.
out=io.BytesIO()
with wave.open(out,'wb') as w:
    w.setnchannels(1);w.setsampwidth(2);w.setframerate(16000)
    w.writeframes(b'\x00'*(16000*90*2))
SILENCE=out.getvalue()
counts=Counter();lock=threading.Lock();slow_release=threading.Event()
class Handler(BaseHTTPRequestHandler):
    protocol_version='HTTP/1.0'
    def log_message(self,*args):pass
    def do_HEAD(self):self.serve(False)
    def do_GET(self):self.serve(True)
    def serve(self,body):
        path=urlsplit(self.path).path
        if path=='/probe':
            self.send_response(200);self.send_header('Content-Length','0');self.end_headers();return
        legacy=self.headers.get('User-Agent')=='JStream'
        route={'/slow/':'slow','/fallback/':'fallback','/rejected/':'rejected','/first-hdb/':'direct-hdb','/first-rkhmusic/':'direct-rkhmusic','/document/':'document'}.get(path)
        if not route:
            with lock:counts['unexpected']+=1
            self.send_response(404);self.send_header('Content-Length','0');self.end_headers();return
        with lock:counts[(route,'legacy' if legacy else 'native')]+=1
        if route=='rejected':
            self.send_response(403);self.send_header('Content-Length','0');self.end_headers();return
        if route=='document':
            # Synthetic HTML challenge-shaped response only; no browser, remote
            # document, actual media or content is accessed.
            data=b'<!doctype html><html><body>Non-audio test document</body></html>'
            self.send_response(200);self.send_header('Content-Type','text/html; charset=UTF-8')
            self.send_header('Content-Length',str(len(data)));self.end_headers()
            if body:
                try:self.wfile.write(data)
                except (BrokenPipeError,ConnectionResetError):pass
            return
        if route=='slow':
            self.send_response(200);self.send_header('Content-Type','audio/mpeg')
            self.end_headers()
            slow_release.wait(15)
            if body:
                try:self.wfile.write(b'\x00'*65536)
                except (BrokenPipeError,ConnectionResetError):pass
            return
        # HTTP 200 with invalid bytes causes a legacy extractor failure, not
        # an auth or access rejection. The exact same endpoint returns generated
        # silent PCM WAV to Android's direct native transport.
        data=b'\x00'*65536 if legacy and route=='fallback' else SILENCE
        content='audio/mpeg' if legacy and route=='fallback' else 'audio/wav'
        start,end=0,len(data)-1
        r=self.headers.get('Range')
        if r:
            m=re.fullmatch(r'bytes=(\d+)-(\d*)',r)
            if not m or int(m.group(1))>=len(data):
                self.send_response(416);self.send_header('Content-Range',f'bytes */{len(data)}');self.send_header('Content-Length','0');self.end_headers();return
            start=int(m.group(1));end=min(int(m.group(2)) if m.group(2) else len(data)-1,len(data)-1)
            self.send_response(206);self.send_header('Content-Range',f'bytes {start}-{end}/{len(data)}')
        else:self.send_response(200)
        self.send_header('Content-Type',content);self.send_header('Content-Length',str(end-start+1))
        self.send_header('Accept-Ranges','bytes');self.end_headers()
        if body:
            try:self.wfile.write(data[start:end+1])
            except (BrokenPipeError,ConnectionResetError):pass

def request_seen(route,mode,timeout=20):
    end=time.monotonic()+timeout
    while time.monotonic()<end:
        with lock:
            if counts[(route,mode)]:return
        time.sleep(.25)
    raise AssertionError(f'expected {route} {mode} fixture request absent')
def count(route,mode):
    with lock:return counts[(route,mode)]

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
def loopback_probe(port):
    try:
        out=adb('shell',f"printf 'GET /probe HTTP/1.0\\r\\n\\r\\n' | nc -w 3 127.0.0.1 {port}",timeout=8)
        return '200 OK' in out
    except subprocess.SubprocessError:return False
server=ThreadingHTTPServer(('127.0.0.1',0),Handler)
server.daemon_threads=True
port=server.server_port
threading.Thread(target=server.serve_forever,daemon=True).start()
network_changed=False
try:
    fence();adb('shell','am','force-stop',PKG);adb('reverse',f'tcp:{port}',f'tcp:{port}')
    fence()
    # Actual playback start has no generic NetworkInfo gate (only wifi-only
    # preference). Usually adb reverse loopback works even in airplane mode.
    # If native nc is available, explicitly verify local reachability first.
    if adb('shell','command -v nc || true').strip():
        if not loopback_probe(port):
            fence();network_changed=True
            adb('shell','cmd connectivity airplane-mode disable; svc data disable; svc wifi enable')
            fence()
            end=time.monotonic()+20
            connected=False
            while time.monotonic()<end:
                state=adb('shell','dumpsys','connectivity',timeout=10)
                connected=bool(re.search(r'(?mi)^.*(?:Active default network|mActiveDefaultNetwork)[:=\s]+\d+',state) or re.search(r'(?i)NetworkAgentInfo[^\n]*CONNECTED',state))
                if connected and loopback_probe(port):break
                time.sleep(1)
            assert connected and loopback_probe(port),'isolated guest network indication/loopback unavailable'
            fence()
        print('PASS: synthetic guest loopback reachability; external egress denied.',flush=True)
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
        slow_release.set()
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
        assert counts['unexpected']==0,'selected station path unexpectedly modified'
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
        assert counts['unexpected']==0,'selected station path unexpectedly modified'
        verify_db(direct_rows,Path(td)/'after-direct.db')
        print('PASS: exact hdb/rkhmusic native-first silent playback, no legacy request, HTTP 200 HTML rejection without fallback.',flush=True)
finally:
    slow_release.set()
    try:adb('shell','am','force-stop',PKG)
    finally:
        try:adb('reverse','--remove',f'tcp:{port}')
        finally:
            server.shutdown();server.server_close()
            if network_changed:
                fence()
                adb('shell','svc wifi disable; svc data disable; cmd connectivity airplane-mode enable')
            fence()
