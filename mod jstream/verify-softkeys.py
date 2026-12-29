"""Static check of the TCL physical navigation overlay (pre-build)."""
from pathlib import Path
import sys,xml.etree.ElementTree as E,re
R=Path(sys.argv[1])/'mod';A='{http://schemas.android.com/apk/res/android}'
def root(p):return E.parse(R/p).getroot()
def read(p):return (R/p).read_text()
def byid(t,i):return next(v for v in t.iter() if v.get(A+'id')=='@id/'+i)
for loc in ('layout','layout-land'):
 t=root(f'res/{loc}/main_content2.xml');bar=byid(t,'bottomBar')
 assert [v.get(A+'id') for v in bar]==['@id/flipMenu','@id/playButton','@id/stationButton']
 assert bar[0].get(A+'text')=='Menu' and bar[2].get(A+'text')=='Stations'
 assert all(v.get(A+'focusable')=='false' and v.get(A+'clickable')=='false' for v in bar)
 assert bar[1].tag=='ImageButton'
 assert bar[1].get(A+'longClickable')=='false' and bar[1].get(A+'focusableInTouchMode')=='false'
 assert bar[1].get(A+'importantForAccessibility')=='yes'
 assert t.get(A+'focusable')=='true'
 for n in ('favorites','favorites2'):
  t=root(f'res/{loc}/{n}.xml')
  assert all(byid(t,'fav'+str(i)).tag=='include' for i in range(1,7))
  assert byid(t,'flipMenu').get(A+'focusable')=='false'
t=root('res/layout/activity_stations.xml');panel=byid(t,'shomerMenuPanel');assert panel.tag=='ScrollView'
rows={v.get(A+'id'):v.get(A+'text') for v in panel.iter('Button')}
assert rows=={'@id/itemPrefs':'Settings','@id/shomerStationFavorites':'Favorites','@id/itemShare':'Share','@id/itemContact':'Contact Us','@id/itemRateTheApp':'Rate this App'}
assert all(v.get(A+'focusable')=='true' for v in panel.iter('Button'))
assert byid(t,'itemRefresh').get(A+'text')=='Refresh' and byid(t,'stationButton').get(A+'text')=='Menu'
assert all(v.get(A+'focusable')=='false' for v in byid(t,'bottomBar'))
st={v.get('name'):v for v in root('res/values/styles.xml').findall('style')}
assert st['ShomerLight'].get('parent')=='@style/Theme.AppCompat.Light.NoActionBar' and st['ShomerDark'].get('parent')=='@style/Theme.AppCompat.NoActionBar'
sm='smali/com/brochos/jstream/activity/'
for cls in ['HomeActivity','StationActivity','FavsActivity','PrefActivity']:
 s=read(sm+cls+'.smali')
 assert '->h()Landroid/support/v7/a/a;' not in s and 'Landroid/support/v7/a/a;->a(Z)V' not in s
 assert 'ShomerSoftKeys;->track(Landroid/view/KeyEvent;I)I' in s
 assert s.count('ShomerSoftKeys;->clear()V')==2
 assert '->dispatchKeyEvent(Landroid/view/KeyEvent;)Z' in s
k=read(sm+'ShomerSoftKeys.smali')
for v in ('getRepeatCount','getDownTime','getDeviceId','getKeyCode','isCanceled','0x52','0x17','0x42','0xa0','cmp-long'):
 assert v in k
h=read(sm+'HomeActivity.smali')
# Runtime constructor overrides are guarded separately from XML expectations.
indicator=h.split('iput-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->q:Landroid/widget/ImageButton;',1)[1].split('.line 88',1)[0]
assert 'const/4 v1, 0x0' in indicator
for method in ('setOnClickListener(Landroid/view/View$OnClickListener;)V','setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V','setClickable(Z)V','setLongClickable(Z)V','setFocusableInTouchMode(Z)V','setFocusable(Z)V'):
 assert 'invoke-virtual {v0, v1}, Landroid/view/View;->'+method in indicator
assert 'const/4 v1, 0x1\n    invoke-virtual {v0, v1}, Landroid/view/View;->setImportantForAccessibility(I)V' in indicator
assert 'Landroid/widget/ImageButton;->setImageResource(I)V' in h

assert '->shomerOpenStations(Z)V' in h and '->shomerChooseMenu(I)Z' in h
assert 'shomerMenuAction' in h and '->p()V' in h and '->q()V' in h
assert '->bind(Landroid/app/Activity;)V' not in h
assert 'android.intent.action.VIEW' in h and h.count('android.intent.action.VIEW')==1 and 'market://details?id=com.brochos.jstream' in h
s=read(sm+'StationActivity.smali')
assert 'invoke-direct {p0}, Lcom/brochos/jstream/activity/StationActivity;->bindShomerMenu()V' in s
for v in ('showShomerMenu(Z)V','shomerMenuOrigin','shomerMenuOpen','shomerMenuAction','Lcom/brochos/jstream/activity/PrefActivity;','Lcom/brochos/jstream/activity/FavsActivity;','->m()V','->setCurrentItem(I)V'):
 assert v in s
assert 'shomerMarkQuality(I)V' in read(sm+'l.smali')
print('PASS: hint-only bars, no action bars, all visible Menu rows, native exact key ownership and original dispatch/favorite/refresh paths')
