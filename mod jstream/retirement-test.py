"""Verify actual Android fresh creation and v3 upgrade. Guest egress denied."""
import os, subprocess, sqlite3, sys, time
from pathlib import Path
ADB=[os.environ.get('ADB','adb'),'-s',os.environ.get('ANDROID_SERIAL','emulator-5560')]
PKG='com.shomer.jstream'
APP=f'{PKG}/com.brochos.jstream.activity.HomeActivity'
P='/data/user/0/com.shomer.jstream/databases/stations.db'
REMOVED={'gula','hdb','rkhmusic','tlc','tline'}
KEPT={'shr24','tkr','nyjr','rkh1','jen1','jms','jms2','jm1'}
WORK=Path(sys.argv[1])
def adb(*args):
 return subprocess.check_output(ADB+list(args),text=True,stderr=subprocess.STDOUT,timeout=30)
def fence():
 adb('shell','iptables -C OUTPUT ! -o lo -j REJECT && ip6tables -C OUTPUT ! -o lo -j REJECT')
def snapshot(label):
 fence()
 adb('shell','am','start','-W','-n',APP)
 # Home can be blocked at the Android legacy permission/warning and app
 # disclaimer; the real Stations entry point initializes the catalog.
 subprocess.run([sys.executable,str(Path(__file__).with_name('keypad-test.py')),'--open-stations-only'],check=True,timeout=240)
 fence()
 deadline=time.monotonic()+20
 while time.monotonic()<deadline:
  try:
   adb('shell','test','-s',P)
   break
  except subprocess.CalledProcessError:time.sleep(.5)
 else:raise AssertionError('database missing '+label)
 time.sleep(2)
 adb('shell','am','force-stop',PKG)
 dest=WORK/(label+'.db')
 adb('pull',P,str(dest))
 fence()
 return sqlite3.connect(f'file:{dest}?mode=ro',uri=True)
def check(db):
 assert db.execute('PRAGMA user_version').fetchone()==(4,)
 assert db.execute('PRAGMA integrity_check').fetchone()==('ok',)
fence()
with snapshot('fresh-retirement') as db:
 check(db)
 assert {x[0] for x in db.execute('SELECT _id FROM stations')}==KEPT
 print('PASS: actual APK fresh database contains exactly eight intended stations.',flush=True)
adb('shell','pm','clear',PKG)
fixture=WORK/'upgrade-v3-retirement.db'
rows=[(k,'Synthetic '+k,'http://127.0.0.1:9/synthetic',128,999) for k in sorted(REMOVED|KEPT|{'future-unrelated'})]
favs=list(enumerate(('gula','shr24','tlc','hdb','rkhmusic','jm1'),1))
with sqlite3.connect(fixture) as db:
 db.executescript('CREATE TABLE stations(_id text primary key,name text not null,url text not null,kbps integer,lv integer); CREATE INDEX nameidx ON stations(name); CREATE TABLE favs(_id integer primary key,station text not null); PRAGMA user_version=3;')
 db.executemany('INSERT INTO stations VALUES(?,?,?,?,?)',rows)
 db.executemany('INSERT INTO favs VALUES(?,?)',favs)
adb('push',str(fixture),'/data/local/tmp/jstream-upgrade-v3.db')
adb('shell','set -e; d=/data/user/0/com.shomer.jstream; u=$(stat -c %u "$d"); g=$(stat -c %g "$d"); test "$u" -ge 10000; mkdir -p "$d/databases"; chown "$u:$g" "$d/databases"; chmod 700 "$d/databases"; cp /data/local/tmp/jstream-upgrade-v3.db "$d/databases/stations.db"; chown "$u:$g" "$d/databases/stations.db"; chmod 600 "$d/databases/stations.db"; restorecon -RF "$d/databases"; rm /data/local/tmp/jstream-upgrade-v3.db')
with snapshot('actual-upgrade-v4') as db:
 check(db)
 assert db.execute('SELECT * FROM stations ORDER BY _id').fetchall()==[r for r in rows if r[0] not in REMOVED]
 assert db.execute('SELECT * FROM favs ORDER BY _id').fetchall()==favs
 print('PASS: actual APK v3-to-v4 upgrade removes five exact IDs even at higher revisions and retains all other rows and Favorites.',flush=True)
adb('shell','pm','clear',PKG)
fence()
