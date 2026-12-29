"""Source-only checks: exact styling, no unrelated app behavior changes."""
from pathlib import Path
import sys,xml.etree.ElementTree as E
w=Path(sys.argv[1]);a=w/'decoded';b=w/'mod'
A='{http://schemas.android.com/apk/res/android}'
def read(p):return (b/p).read_text()
def xml(p):return E.parse(b/p).getroot()
def byid(e,id):return next(x for x in e.iter() if x.get(A+'id')=='@id/'+id)
for loc in ['layout','layout-land']:
 t=xml(f'res/{loc}/main_content2.xml')
 assert t.get(A+'background')=='?attr/shomerBg'
 for id,typ in [('playButton','ImageButton'),('stationButton','Button'),('favButton','Button'),('flipMenu','Button')]:
  v=byid(t,id);assert v.tag==typ and v.get(A+'focusable')=='true' and v.get(A+'background')=='?attr/shomerFocusCard'
 for id,typ in [('thestream','TextView'),('thesongs','TextView'),('perinf','TextView'),('sleepStatus','TextView'),('theads','TextView'),('adContainer','FrameLayout')]:assert byid(t,id).tag==typ
 assert byid(t,'thesongs').get(A+'layout_height')=='0dp'
 for name in ['favorites','favorites2']:
  t=xml(f'res/{loc}/{name}.xml')
  for i in range(1,7):assert byid(t,f'fav{i}').tag=='include'
  assert byid(t,'editingView').get(A+'background')=='?attr/shomerCard2'
  assert byid(t,'flipMenu').get(A+'background')=='?attr/shomerFocusCard'
for name in ['favorite_item','favorite_item2','station_item']:
 assert xml(f'res/layout/{name}.xml').get(A+'background')=='?attr/shomerFocusCard'
for n in ['play','stop','hq_d','lq_d']:assert xml(f'res/drawable/{n}.xml').tag=='vector'
styles={x.get('name'):x for x in xml('res/values/styles.xml').findall('style')}
for mode,values in [('Light',('#E2ECF7','#14202E','#1B57B0')),('Dark',('#0B0E13','#F2F4F7','#3D8BFF'))]:
 t={x.get('name'):x.text for x in styles['Shomer'+mode]}
 for k,v in zip(('shomerBg','shomerText','shomerAccent'),values):assert t[k]==v
 assert t['android:alertDialogTheme']=='@style/Shomer'+mode+'Dialog'
 assert t['android:popupMenuStyle']=='@style/Shomer'+mode+'Popup'
 assert t['shomerFocusCard']==f'@drawable/shomer_{mode.lower()}_control'
 d=xml(f'res/drawable/shomer_{mode.lower()}_control.xml')
 assert d[0].get(A+'state_focused')=='true'
 assert any(x.get(A+'state_activated')=='true' for x in d)
 assert xml(f'res/drawable/shomer_{mode.lower()}_focused.xml').find('stroke').get(A+'width')=='2dp'
for p in a.glob('res/xml-*/prefs.xml'):
 q=xml(str(p.relative_to(a)));orig=E.parse(p).getroot()
 assert q[0].get(A+'title')=='Appearance' and q[0][0].tag=='ListPreference' and q[0][0].get(A+'key')=='shomerTheme'
 assert all(E.tostring(x)==E.tostring(y) for x,y in zip(orig,q[1:])) and len(q)==len(orig)+1
sm='smali/com/brochos/jstream/activity/'
t=read(sm+'ShomerTheme.smali')
for needle in ['getDefaultSharedPreferences','"shomerTheme"','"system"','"dark"','"light"','->uiMode:I','0x30','0x20','0x7f0a0134','0x7f0a0135','->recreate()V']:assert needle in t
for name in ['a','PrefActivity']:
 t=read(sm+name+'.smali')
 assert t.index('ShomerTheme;->apply')<t.index('->onCreate(Landroid/os/Bundle;)V',t.index('ShomerTheme;->apply'))
 assert 'ShomerTheme;->refresh' in t
t=read(sm+'StationActivity.smali');assert '->markQuality' in t and 'setOnPageChangeListener' in t
assert '->markQuality' in read(sm+'l.smali')
assert '->setActivated(Z)V' in read(sm+'FlipMenu.smali')
# All original vendor UI preference values and application source outside exact UI
# changes retained by the baseline patch; specifically pin streaming, analytics and catalog.
for p in ('res/raw/stations.json','res/raw/gtm_analytics','res/xml/allowed_media_browser_callers.xml','smali/com/brochos/jstream/streamer/MusicService.smali'):
 assert (a/p).read_bytes()==(b/p).read_bytes()
print('PASS: whole modern source checks; exact Shomer theme palette, all controlled native view IDs, original settings, active tab and theme recreation')
