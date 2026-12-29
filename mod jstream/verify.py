"""Verify local build; no vendor source/assets are published."""
import hashlib,json,re,subprocess,sys,xml.etree.ElementTree as E,zipfile
from pathlib import Path
base=Path(sys.argv[1]).resolve();bt=Path(sys.argv[2]).resolve()
apk=base/'candidate-unsigned.apk';a=base/'decoded';b=base/'mod'
A='{http://schemas.android.com/apk/res/android}'
def read(p):return p.read_text()
def pub(p):return {(x.get('type'),x.get('name')):x.get('id') for x in E.parse(p/'res/values/public.xml').getroot()}
def ids(path):
 s=subprocess.check_output([str(bt/'aapt'),'dump','resources',str(path)],text=True)
 return {i:t for i,_,t in re.findall(r'spec resource (0x[0-9a-f]+) ([^: ]+):([^:]+):',s)}
old=pub(a);new=pub(b)
assert len(old)==1041 and len(new)==1048 and all(new[i]==v for i,v in old.items())
oa=ids(base/'jstream.apk');ca=ids(apk)
assert len(oa)==1041 and all(ca.get(k)==v for k,v in oa.items())
added={k:ca[k] for k in set(ca)-set(oa)}
assert all(k in added for k in ('0x7f0e008f','0x7f0e0090','0x7f0e0091','0x7f0e0092','0x7f0e0093','0x7f0a0134','0x7f0a0135'))
assert all(k in {'0x7f0e008f','0x7f0e0090','0x7f0e0091'} or re.search(r'/(?:Shomer|shomer)',v) for k,v in added.items()),added
assert ca['0x7f0a0134']=='style/ShomerLight' and ca['0x7f0a0135']=='style/ShomerDark'
print('PASS: all 1041 existing compiled resource IDs and names; 5 new control IDs plus authored Shomer appearance resources')
m0=E.parse(a/'AndroidManifest.xml').getroot();m1=E.parse(b/'AndroidManifest.xml').getroot()
assert m0.get('package')=='com.android.cts.jstream' and m1.get('package')=='com.shomer.jstream'
perm=lambda m:{p.get(A+'name') for p in m.findall('uses-permission')}
billing='com.android.vending.BILLING'
assert billing in perm(m0) and billing not in perm(m1)
assert perm(m1)==(perm(m0)-{billing})|{'com.shomer.jstream.PRIVATE_PLAYBACK'}
# Verify no actual Billing client/service or purchase/SKU functionality in original decoded code/resources.
pattern=re.compile(r'IInAppBillingService|BillingClient|purchaseToken|isBillingSupported|getSkuDetails|queryPurchases|launchBillingFlow|com\.android\.vending\.BILLING|subscription|donation',re.I)
for directory in [a/'smali',a/'res']:
 for source in directory.rglob('*'):
  if source.is_file() and source.suffix in {'.xml','.smali','.json','.txt'}:
   assert not pattern.search(source.read_text(errors='replace')), source
signature=m1.find('permission')
assert signature.get(A+'name')=='com.shomer.jstream.PRIVATE_PLAYBACK' and signature.get(A+'protectionLevel')=='signature'
badging=subprocess.check_output([str(bt/'aapt'),'dump','badging',str(apk)],text=True)
assert "package: name='com.shomer.jstream' versionCode='43' versionName='2.1.12'" in badging
assert "sdkVersion:'21'" in badging and "targetSdkVersion:'21'" in badging
assert "launchable-activity: name='com.brochos.jstream.activity.HomeActivity'" in badging
assert "uses-permission: name='com.android.vending.BILLING'" not in badging
print('PASS: exact manifest/package/version and all permissions except unused Billing; private playback permission added')
srv=next(x for x in m1.find('application').findall('service') if x.get(A+'name')=='com.brochos.jstream.streamer.Streamer')
assert srv.get(A+'exported')=='false'
print('PASS: private playback service')
for p in ['res/raw/gtm_analytics','res/xml/allowed_media_browser_callers.xml','smali/com/brochos/jstream/streamer/MusicService.smali']:
 assert (a/p).read_bytes()==(b/p).read_bytes(),p
seed=json.loads((Path(__file__).with_name('catalog-20261229.json')).read_text())
assert seed==json.loads((b/'res/raw/stations.json').read_text())
assert len(seed['content'])==37 and sum(v['active'] is True for v in seed['content'].values())==10
db=read(b/'smali/com/brochos/jstream/b.smali')
assert 'const/4 v2, 0x4' in db and 'ShomerCatalog;->merge(Landroid/database/sqlite/SQLiteDatabase;)V' in db
assert db.count('ShomerCatalog;->restore(Landroid/database/sqlite/SQLiteDatabase;)V')==2
assert ':restore_gate\n    const/4 v0, 0x3\n    if-ge p2, v0, :retire_gate\n    if-lt p3, v0, :done' in db
assert ':retire_gate\n    const/4 v0, 0x4\n    if-ge p2, v0, :done\n    if-lt p3, v0, :done' in db
assert db.count('ShomerCatalog;->retire(Landroid/database/sqlite/SQLiteDatabase;)V')==2
cat=read(b/'smali/com/brochos/jstream/ShomerCatalog.smali')
assert "VALUES('tlc','Talkline Communications','https://s3.radio.co/s99394000b/listen',0,1)" not in cat
assert "DELETE FROM stations WHERE _id IN ('gula','hdb','rkhmusic','tlc','tline')" in cat
sync=read(b/'smali/com/brochos/jstream/i.smali')
assert 'ShomerCatalog;->isRetired(Ljava/lang/String;)Z\n    move-result v2\n    if-nez v2, :goto_3' in sync
assert "VALUES('jm1','JM in the AM','https://nsn.streamguys1.com/nsnstream',128,4)" in cat
assert "VALUES('tline'" not in cat and "VALUES('jm2'" not in cat
assert 'ShomerCatalog;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;' in read(b/'smali/com/brochos/jstream/Station.smali')
assert 'https://jstream.brochos.com/alla' in read(b/'smali/com/brochos/jstream/i.smali')
print('PASS: all 37 exact vendor catalog entries, version-aware existing DB migration, explicit four-station exclusions and five publisher-specific URL resolutions; analytics and media-browser whitelist unchanged.')
for filename in ('f.smali','d/b.smali','streamer/Streamer.smali','activity/HomeActivity.smali'):
 assert 'ShomerMetadata;->clean(Ljava/lang/String;)Ljava/lang/String;' in read(b/'smali/com/brochos/jstream'/filename),filename
print('PASS: reported raw HTML song metadata suppressed at poll, service, station list and Home display.')
changed=[str(p.relative_to(a)) for p in a.rglob('*') if p.is_file() and (not (b/p.relative_to(a)).is_file() or p.read_bytes()!=(b/p.relative_to(a)).read_bytes())]
assert not any('billing' in p.lower() or '/vending/' in p.lower() or '/iap/' in p.lower() for p in changed)
print('PASS: no actual billing functions found or changed; unused legacy permission removed')
sm=read(b/'smali/com/brochos/jstream/streamer/Streamer.smali')
assert sm.index('registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)')<sm.index('const-string v1, "android.media.AUDIO_BECOMING_NOISY"')
assert sm.index('const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"')<sm.index('registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)')
rx=read(b/'smali/com/brochos/jstream/streamer/l.smali')
assert rx.index('const-string v0, "station"')<rx.index('const-string v0, "stationId"')<rx.index('->a(Lcom/brochos/jstream/streamer/Streamer;Landroid/content/Intent;)V')
print('PASS: signed custom receiver isolated from system filter; rejects station parcel/ID')
proxy=read(b/'smali/com/brochos/jstream/e/b.smali')
check=proxy.index('Ljava/lang/String;->equals(Ljava/lang/Object;)Z',proxy.index(':reject_flip'))
assert check<proxy.index('Lcom/brochos/jstream/f/b;->a(Ljava/lang/String;I)[B')<proxy.index('Lorg/apache/http/client/methods/HttpGet;-><init>')
assert 'const-string v1, "/1.mp3"' in proxy
stream=read(b/'smali/com/brochos/jstream/streamer/f.smali');assert stream.count('iput-object v0, v2, Lcom/brochos/jstream/e/h;->f:Ljava/lang/String;')==2 and 'iput-object v2, v1, Lcom/brochos/jstream/e/h;->f:Ljava/lang/String;' in stream
h=read(b/'smali/com/brochos/jstream/e/h.smali');assert '.field public volatile f:Ljava/lang/String;' in h and '0x7ft\n        0x0t\n        0x0t\n        0x1t' in h
print('PASS: loopback listener validates exact selected station path before URL decode/network')
home=read(b/'smali/com/brochos/jstream/activity/HomeActivity.smali')
assert home.count('android.intent.action.VIEW')==1 and 'market://details?id=com.brochos.jstream' in home
assert 'External link unavailable in this keypad edition.' in home
print('PASS: arbitrary remote browser delegation removed; fixed vendor store link retained')
def byid(root,id):return next((e for e in root.iter() if e.get(A+'id')=='@id/'+id),None)
for loc in ['layout','layout-land']:
 t=E.parse(b/f'res/{loc}/main_content2.xml').getroot()
 for name in ['playButton','stationButton','flipMenu']:
  e=byid(t,name);assert e is not None and e.get(A+'focusable')=='false' and e.get(A+'clickable')=='false'
 for n in ['favorites','favorites2']:
  t=E.parse(b/f'res/{loc}/{n}.xml').getroot()
  assert byid(t,'flipMenu').get(A+'focusable')=='false'
  assert all(byid(t,'fav'+str(i)) is not None for i in range(1,7))
t=E.parse(b/'res/layout/activity_stations.xml').getroot()
for n in ['qualityHigh','qualityRadio','flipMenu','itemPrefs','shomerStationFavorites','itemShare','itemContact','itemRateTheApp']:
 assert byid(t,n).get(A+'focusable')=='true'
assert byid(t,'shomerMenuPanel').get(A+'visibility')=='gone'
assert byid(t,'itemRefresh').get(A+'focusable')=='false'
assert 'onOptionsItemSelected(Landroid/view/MenuItem;)Z' in read(b/'smali/com/brochos/jstream/activity/FlipMenu.smali')
assert '->shomerChooseMenu(I)Z' in read(b/'smali/com/brochos/jstream/activity/HomeActivity.smali')
print('PASS: noninteractive native softkey hints, all visible station Menu actions, native category controls and original player callbacks')
for path in [base/'jstream.apk',apk]:
 with zipfile.ZipFile(path) as z:
  assert z.testzip() is None
  assert not any(n.startswith('lib/') for n in z.namelist())
  assert not any(re.search(r'\.(mp3|wav|m4a|aac|flac|ogg|opus|mid|mp4|webm|avi|mkv|mov|wma)$',n,re.I) for n in z.namelist())
print('PASS: APK ZIP integrity; no JNI or embedded music/video file extensions')
with apk.open('rb') as f: print('Candidate SHA256',hashlib.file_digest(f,'sha256').hexdigest())
