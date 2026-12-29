"""TCL Flip2 real softkey navigation, no action bar, after modern.py."""
from pathlib import Path
import xml.etree.ElementTree as E
import re
R=Path('mod')
A='{http://schemas.android.com/apk/res/android}'
E.register_namespace('android',A[1:-1])
SM='smali/com/brochos/jstream/activity/'
def read(p):return (R/p).read_text()
def write(p,s):(R/p).write_text(s)
def once(s,a,b):
 assert s.count(a)==1,(a,s.count(a))
 return s.replace(a,b)
def edit(p,a,b):write(p,once(read(p),a,b))
def attrs(v,**kw):
 for k,x in kw.items():v.set(A+k,str(x))
def node(tag,**kw):
 v=E.Element(tag);attrs(v,**kw);return v
def xml(p,fn):
 t=E.parse(R/p);fn(t.getroot());t.write(R/p,encoding='utf-8',xml_declaration=True)
def add(p,s):edit(p,'</resources>',s+'\n</resources>')
# No action bar on all custom screens, including native PreferenceActivity.
for mode,parent in [('Light','Theme.AppCompat.Light'),('Dark','Theme.AppCompat')]:
 edit('res/values/styles.xml',f'<style name="Shomer{mode}" parent="@style/{parent}">',f'<style name="Shomer{mode}" parent="@style/{parent}.NoActionBar">')
# Explicit public IDs; keep earlier 1046 original/added IDs exact.
add('res/values/ids.xml','    <id name="shomerMenuPanel" />\n    <id name="shomerStationFavorites" />')
add('res/values/public.xml','    <public type="id" name="shomerMenuPanel" id="0x7f0e0092"/>\n    <public type="id" name="shomerStationFavorites" id="0x7f0e0093"/>')
def byid(e,id):return next(v for v in e.iter() if v.get(A+'id')=='@id/'+id)
def hint(id,text):
 k=dict(layout_width='0dp',layout_height='30dp',layout_weight='1',gravity='center',text=text,textSize='12sp',textStyle='bold',textColor='?attr/shomerText',focusable='false',clickable='false',includeFontPadding='false')
 if id:k['id']='@id/'+id
 return node('TextView',**k)
def softbar(three):
 b=node('LinearLayout',id='@id/bottomBar',orientation='horizontal',layout_width='match_parent',layout_height='wrap_content',background='?attr/shomerSoft',padding='2dp')
 for x in three:b.append(x)
 return b
for loc in ('layout','layout-land'):
 def home(e):
  attrs(e,focusable='true',focusableInTouchMode='true',descendantFocusability='beforeDescendants')
  play=byid(e,'playButton')
  parent=next(v for v in e.iter() if play in list(v));parent.remove(play)
  bar=byid(e,'bottomBar');bar.clear();attrs(bar,id='@id/bottomBar',orientation='horizontal',layout_width='match_parent',layout_height='wrap_content',background='?attr/shomerSoft',padding='2dp')
  attrs(play,layout_width='0dp',layout_weight='1',layout_height='30dp',focusable='false',focusableInTouchMode='false',clickable='false',longClickable='false',importantForAccessibility='yes',background='@android:color/transparent',padding='4dp')
  for k in ('nextFocusDown','layout_gravity'):play.attrib.pop(A+k,None)
  # Existing ImageButton remains solely an indicator; no click listener registered.
  bar.extend((hint('flipMenu','Menu'),play,hint('stationButton','Stations')))
 xml(f'res/{loc}/main_content2.xml',home)
# Native High/Radio/Menu tabs inside content; a distinct menu list replaces legacy popup.
def stations(e):
 tabs=e[0];pager=byid(e,'pager')
 panel=node('ScrollView',id='@id/shomerMenuPanel',layout_width='match_parent',layout_height='0dp',layout_weight='1',visibility='gone',fillViewport='true',focusable='false',descendantFocusability='afterDescendants')
 rows=node('LinearLayout',orientation='vertical',layout_width='match_parent',layout_height='wrap_content',padding='2dp')
 for id,label in [('itemPrefs','Settings'),('shomerStationFavorites','Favorites'),('itemShare','Share'),('itemContact','Contact Us'),('itemRateTheApp','Rate this App')]:
  rows.append(node('Button',id='@id/'+id,text=label,layout_width='match_parent',layout_height='38dp',layout_margin='2dp',gravity='center_vertical|start',paddingLeft='10dp',textSize='14sp',textAllCaps='false',textStyle='bold',focusable='true',clickable='true',background='?attr/shomerFocusCard',textColor='?attr/shomerButtonText',minWidth='0dp',minHeight='0dp'))
 panel.append(rows);e.append(panel)
 e.append(node('View',layout_width='match_parent',layout_height='1dp',background='?attr/shomerLine'))
 e.append(softbar((hint('itemRefresh','Refresh'),hint(None,'Select'),hint('stationButton','Menu'))))
xml('res/layout/activity_stations.xml',stations)
# Favorites menu still uses original Edit/Done/layout PopupMenu callbacks, but footer is
# a native-key hint, not a focusable/clickable UI control.
for loc in ('layout','layout-land'):
 for n in ('favorites','favorites2'):
  def fav(e):
   b=byid(e,'flipMenu');e.remove(b)
   e.append(softbar((hint('flipMenu','Menu'),hint(None,'Select'),hint(None,'Back'))))
  xml(f'res/{loc}/{n}.xml',fav)
# Paired soft-key tracker shared by the Activity classes, including preferences.
# -1 pass through; 0 consumed/no action; 1 left, 2 right, 3 OK upon exact physical
# uncancelled matching lift. Unrelated key down and window focus loss cancel ownership.
write(SM+'ShomerSoftKeys.smali','''.class public final Lcom/brochos/jstream/activity/ShomerSoftKeys;
.super Ljava/lang/Object;
.field private armed:I
.field private code:I
.field private device:I
.field private down:J

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public clear()V
    .locals 1
    const/4 v0, 0x0
    iput v0, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->armed:I
    return-void
.end method

.method public static kind(IZ)I
    .locals 1
    const/4 v0, 0x1
    if-eq p0, v0, :left
    const/16 v0, 0x52
    if-eq p0, v0, :left
    const/4 v0, 0x2
    if-eq p0, v0, :right
    if-eqz p1, :none
    const/16 v0, 0x17
    if-eq p0, v0, :ok
    const/16 v0, 0x42
    if-eq p0, v0, :ok
    const/16 v0, 0xa0
    if-eq p0, v0, :ok
    :none
    const/4 v0, 0x0
    return v0
    :left
    const/4 v0, 0x1
    return v0
    :right
    const/4 v0, 0x2
    return v0
    :ok
    const/4 v0, 0x3
    return v0
.end method

.method public track(Landroid/view/KeyEvent;I)I
    .locals 6
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I
    move-result v0
    if-nez p2, :handled
    if-nez v0, :pass
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :pass
    const/4 v0, -0x1
    return v0
    :handled
    if-nez v0, :up
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I
    move-result v1
    if-nez v1, :consume
    iput p2, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->armed:I
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    iput v1, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->code:I
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I
    move-result v1
    iput v1, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->device:I
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDownTime()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->down:J
    goto :consume
    :up
    const/4 v1, 0x1
    if-ne v0, v1, :cancel
    iget v1, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->armed:I
    if-ne v1, p2, :cancel
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z
    move-result v0
    if-nez v0, :cancel
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v0
    iget v1, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->code:I
    if-ne v0, v1, :cancel
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I
    move-result v0
    iget v1, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->device:I
    if-ne v0, v1, :cancel
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDownTime()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/brochos/jstream/activity/ShomerSoftKeys;->down:J
    cmp-long v0, v2, v4
    if-nez v0, :cancel
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    return p2
    :cancel
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :consume
    const/4 v0, 0x0
    return v0
.end method
''')
# Activity-wide key routing: Home handles center, Station/Favorites leave ordinary
# D-pad selection to Android's View hierarchy; Settings maps right soft key to Back.
for cls,supercls in [('HomeActivity','Lcom/brochos/jstream/activity/a;'),('StationActivity','Lcom/brochos/jstream/activity/a;'),('FavsActivity','Lcom/brochos/jstream/activity/a;'),('PrefActivity','Landroid/preference/PreferenceActivity;')]:
 p=SM+cls+'.smali';s=read(p);C='Lcom/brochos/jstream/activity/'+cls+';'
 s=once(s,'# instance fields','# instance fields\n.field private shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;')
 assert '.method public dispatchKeyEvent' not in s and '.method public onWindowFocusChanged' not in s
 only_right='''    const/4 v2, 0x2
    if-eq v1, v2, :class_done
    const/4 v1, 0x0
    :class_done
''' if cls=='PrefActivity' else ''
 # During loading/disclaimer Home native window receives no player action. Require
 # real content shown; on dialog window Activity dispatch is not involved.
 visible='''    const v2, 0x7f0e0062
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :consume
    invoke-virtual {v2}, Landroid/view/View;->isShown()Z
    move-result v2
    if-eqz v2, :consume
''' if cls=='HomeActivity' else ''
 action={
 'HomeActivity':'''    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->shomerSoftAction(I)V''',
 'StationActivity':'''    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/StationActivity;->shomerSoftAction(I)V''',
 'FavsActivity':'''    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/FavsActivity;->shomerSoftAction(I)V''',
 'PrefActivity':'''    invoke-virtual {p0}, Landroid/app/Activity;->onBackPressed()V'''
 }[cls]
 s+=f'''
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3
    iget-object v0, p0, {C}->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-nez v0, :ready
    new-instance v0, Lcom/brochos/jstream/activity/ShomerSoftKeys;
    invoke-direct {{v0}}, Lcom/brochos/jstream/activity/ShomerSoftKeys;-><init>()V
    iput-object v0, p0, {C}->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    :ready
    invoke-virtual {{p1}}, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    const/4 v2, {1 if cls=='HomeActivity' else 0}
    invoke-static {{v1, v2}}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->kind(IZ)I
    move-result v1
{only_right}    invoke-virtual {{v0, p1, v1}}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->track(Landroid/view/KeyEvent;I)I
    move-result v1
    if-ltz v1, :pass
    if-eqz v1, :consume
{visible}{action}
    :consume
    const/4 v0, 0x1
    return v0
    :pass
    invoke-super {{p0, p1}}, {supercls}->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    return v0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1
    invoke-super {{p0, p1}}, {supercls}->onWindowFocusChanged(Z)V
    if-nez p1, :done
    iget-object v0, p0, {C}->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-eqz v0, :done
    invoke-virtual {{v0}}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :done
    return-void
.end method
'''
 if '.method public onPause()V' in s:
  anchor=f'    invoke-super {{p0}}, {supercls}->onPause()V'
  s=once(s,anchor,anchor+f'''
    iget-object v0, p0, {C}->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-eqz v0, :shomer_no_pending_key
    invoke-virtual {{v0}}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :shomer_no_pending_key
''')
 else:
  s+=f'''
.method protected onPause()V
    .locals 1
    invoke-super {{p0}}, {supercls}->onPause()V
    iget-object v0, p0, {C}->shomerSoftKeys:Lcom/brochos/jstream/activity/ShomerSoftKeys;
    if-eqz v0, :done
    invoke-virtual {{v0}}, Lcom/brochos/jstream/activity/ShomerSoftKeys;->clear()V
    :done
    return-void
.end method
'''
 write(p,s)
# Player: remove listeners from hint-only labels. Actual play/stop behavior reused
# from existing media button handling; keys never invoke a visual button click.
p=SM+'HomeActivity.smali';s=read(p)
s=once(s,'    invoke-static {p0}, Lcom/brochos/jstream/activity/FlipMenu;->bind(Landroid/app/Activity;)V','    # Player footer is hint-only; physical keys are dispatched above.')
a=s.index('    .line 93\n    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->q:')
b=s.index('    .line 97\n',a);s=s[:a]+s[b:]
s=once(s,'    const v0, 0x7f0e006e\n    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;\n    move-result-object v0\n    if-eqz v0, :flip_focus_done','    const v0, 0x7f0e0062\n    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;\n    move-result-object v0\n    if-eqz v0, :flip_focus_done')
# ImageButton's widget constructor can reinitialize clickable after XML parsing.
# It remains the original ImageButton type for dynamic icon and description updates,
# but explicitly clear the listeners and enforce inert view state after inflation.
anchor='    iput-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->q:Landroid/widget/ImageButton;'
s=once(s,anchor,anchor+'''
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setLongClickable(Z)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setImportantForAccessibility(I)V
''')
# Extract old options dispatch into a named ID method. Native legacy options wrapper
# remains valid (including fixed store/contact/share intents and original timer handler).
old=s[s.index('.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z'):s.index('.method public onPause()V')]
body=once(old,'.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z','.method public shomerChooseMenu(I)Z')
body=once(body,'    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I\n\n    move-result v1','    move v1, p1')
body=once(body,'    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onOptionsItemSelected(Landroid/view/MenuItem;)Z\n\n    move-result v0','    const/4 v0, 0x0')
wrapper='''.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->shomerChooseMenu(I)Z
    move-result v0
    if-nez v0, :done
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
    move-result v0
    :done
    return v0
.end method

'''
s=once(s,old,wrapper+body)
# Reuse existing station launch n() exactly with an explicit menu-origin boolean.
a=s.index('.method private n()V');b=s.index('.method private o()V',a);old=s[a:b]
body=once(old,'.method private n()V','.method private shomerOpenStations(Z)V')
body=once(body,'    :cond_0\n    const/4 v1, 0x1','    :cond_0\n    const-string v1, "shomerOpenMenu"\n    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;\n    const/4 v1, 0x1')
s=once(s,old,'''.method private n()V
    .locals 1
    const/4 v0, 0x0
    invoke-direct {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->shomerOpenStations(Z)V
    return-void
.end method

'''+body)
# Explicit, private result code for old player menu actions that need Home's exact
# current station/metadata. Do not reinterpret a result from Favorite selection.
anchor='    invoke-super {p0, p1, p2, p3}, Lcom/brochos/jstream/activity/a;->onActivityResult(IILandroid/content/Intent;)V\n'
s=once(s,anchor,anchor+'''
    const/4 v0, 0x1
    if-ne p1, v0, :station_result
    if-ne p2, v0, :station_result
    if-eqz p3, :station_result
    const-string v0, "shomerMenuAction"
    const/4 v1, 0x0
    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    const v1, 0x7f0e0089
    if-eq v0, v1, :old_action
    const v1, 0x7f0e008b
    if-eq v0, v1, :old_action
    const v1, 0x7f0e008c
    if-ne v0, v1, :station_result
    :old_action
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->shomerChooseMenu(I)Z
    return-void
    :station_result
''')
s+='''
.method public shomerSoftAction(I)V
    .locals 2
    const/4 v0, 0x1
    if-ne p1, v0, :not_left
    invoke-direct {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->shomerOpenStations(Z)V
    return-void
    :not_left
    const/4 v1, 0x2
    if-ne p1, v1, :center
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->n()V
    return-void
    :center
    iget v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->n:I
    const/4 v1, 0x1
    if-ne v0, v1, :not_play
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->p()V
    return-void
    :not_play
    const/4 v1, 0x2
    if-ne v0, v1, :done
    invoke-direct {p0}, Lcom/brochos/jstream/activity/HomeActivity;->q()V
    :done
    return-void
.end method
'''
write(p,s)
# Favorites now uses physical Menu/Back. Popup anchor remains nonclickable after
# registering original listener, and only programmatic soft-key performClick invokes it.
p=SM+'FavsActivity.smali';s=read(p)
s=once(s,'    invoke-static {p0}, Lcom/brochos/jstream/activity/FlipMenu;->bind(Landroid/app/Activity;)V','''    invoke-static {p0}, Lcom/brochos/jstream/activity/FlipMenu;->bind(Landroid/app/Activity;)V
    const v0, 0x7f0e008f
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V''')
s=once(s,'''    .line 68
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->h()Landroid/support/v7/a/a;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/support/v7/a/a;->a(Z)V

''','')
s+='''
.method public shomerSoftAction(I)V
    .locals 2
    const/4 v0, 0x1
    if-ne p1, v0, :back
    const v0, 0x7f0e008f
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/View;->performClick()Z
    return-void
    :back
    invoke-virtual {p0}, Landroid/app/Activity;->onBackPressed()V
    :done
    return-void
.end method
'''
write(p,s)
p=SM+'PrefActivity.smali';s=read(p)
s=once(s,'''    .line 105
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/PrefActivity;->a()Landroid/support/v7/a/a;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v7/a/a;->a(Z)V

''','');write(p,s)
# Station: no action bar. Native content tabs and menu, preserving both cursor pages.
p=SM+'StationActivity.smali';s=read(p)
s=once(s,'.implements Landroid/support/v7/a/e;','.implements Landroid/support/v7/a/e;\n.implements Landroid/view/View$OnClickListener;')
s=once(s,'# instance fields','# instance fields\n.field private shomerMenuOpen:Z\n.field private shomerMenuOrigin:Z')
s=once(s,'    invoke-static {p0}, Lcom/brochos/jstream/activity/FlipMenu;->bind(Landroid/app/Activity;)V','    invoke-direct {p0}, Lcom/brochos/jstream/activity/StationActivity;->bindShomerMenu()V')
s=once(s,'''    invoke-virtual {p0}, Lcom/brochos/jstream/activity/StationActivity;->h()Landroid/support/v7/a/a;

    move-result-object v2

    .line 63
    invoke-virtual {v2, v6}, Landroid/support/v7/a/a;->a(Z)V
''','    const/4 v2, 0x0\n')
s=once(s,'''    .line 85
    :cond_2
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/StationActivity;->h()Landroid/support/v7/a/a;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/support/v7/a/a;->a(Z)V
''','    .line 85\n    :cond_2\n')
s=once(s,'    .line 90\n    return-void\n.end method','''    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "shomerOpenMenu"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOrigin:Z
    if-eqz p1, :initial_menu
    const-string v1, "shomerMenuOpen"
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    :initial_menu
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->showShomerMenu(Z)V
    .line 90
    return-void
.end method''')
s+='''
.method private bindShomerMenu()V
    .locals 4
    const/16 v0, 0x8
    new-array v0, v0, [I
    fill-array-data v0, :keys
    const/4 v1, 0x0
    :loop
    array-length v2, v0
    if-ge v1, v2, :done
    aget v2, v0, v1
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :next
    invoke-virtual {v3, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :next
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :done
    return-void
    :keys
    .array-data 4
        0x7f0e0090
        0x7f0e0091
        0x7f0e008f
        0x7f0e008d
        0x7f0e0093
        0x7f0e0089
        0x7f0e008b
        0x7f0e008c
    .end array-data
.end method

.method public showShomerMenu(Z)V
    .locals 5
    iput-boolean p1, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOpen:Z
    const v0, 0x7f0e0092
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    const v1, 0x7f0e008f
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    const v2, 0x7f0e006e
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
    iget-object v3, p0, Lcom/brochos/jstream/activity/StationActivity;->m:Landroid/support/v4/view/ViewPager;
    const/4 v4, 0x0
    if-eqz p1, :list
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V
    const/16 v0, 0x8
    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V
    invoke-virtual {v1, p1}, Landroid/view/View;->setActivated(Z)V
    const-string v0, "Stations"
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v0, 0x7f0e0090
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual {v0, v4}, Landroid/view/View;->setActivated(Z)V
    const v0, 0x7f0e0091
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual {v0, v4}, Landroid/view/View;->setActivated(Z)V
    const v0, 0x7f0e008d
    goto :focus
    :list
    const/16 v4, 0x8
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V
    invoke-virtual {v1, v4}, Landroid/view/View;->setActivated(Z)V
    const-string v0, "Menu"
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v3}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I
    move-result v0
    invoke-static {p0, v0}, Lcom/brochos/jstream/activity/FlipMenu;->markQuality(Landroid/app/Activity;I)V
    if-nez v0, :radio
    const v0, 0x7f0e0090
    goto :focus
    :radio
    const v0, 0x7f0e0091
    :focus
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    return-void
.end method

.method public shomerMarkQuality(I)V
    .locals 1
    iget-boolean v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOpen:Z
    if-nez v0, :done
    invoke-static {p0, p1}, Lcom/brochos/jstream/activity/FlipMenu;->markQuality(Landroid/app/Activity;I)V
    :done
    return-void
.end method

.method public shomerSoftAction(I)V
    .locals 1
    const/4 v0, 0x1
    if-ne p1, v0, :menu
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/StationActivity;->m()V
    return-void
    :menu
    iget-boolean v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOpen:Z
    xor-int/lit8 v0, v0, 0x1
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->showShomerMenu(Z)V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v0
    const v1, 0x7f0e008f
    if-ne v0, v1, :not_menu
    const/4 v0, 0x1
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->showShomerMenu(Z)V
    return-void
    :not_menu
    const v1, 0x7f0e0090
    if-eq v0, v1, :high
    const v1, 0x7f0e0091
    if-eq v0, v1, :radio
    const v1, 0x7f0e008d
    if-ne v0, v1, :not_settings
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/brochos/jstream/activity/PrefActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    return-void
    :not_settings
    const v1, 0x7f0e0093
    if-ne v0, v1, :old_action
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/brochos/jstream/activity/FavsActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "NowP"
    iget-object v2, p0, Lcom/brochos/jstream/activity/StationActivity;->k:Ljava/lang/String;
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const/16 v1, 0x63
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
    :old_action
    const v1, 0x7f0e0089
    if-eq v0, v1, :send
    const v1, 0x7f0e008b
    if-eq v0, v1, :send
    const v1, 0x7f0e008c
    if-ne v0, v1, :done
    :send
    new-instance v1, Landroid/content/Intent;
    invoke-direct {v1}, Landroid/content/Intent;-><init>()V
    const-string v2, "shomerMenuAction"
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    const/4 v0, 0x1
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    return-void
    :high
    const/4 v0, 0x0
    goto :page
    :radio
    const/4 v0, 0x1
    :page
    iget-object v1, p0, Lcom/brochos/jstream/activity/StationActivity;->m:Landroid/support/v4/view/ViewPager;
    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->showShomerMenu(Z)V
    :done
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2
    invoke-super {p0, p1, p2, p3}, Lcom/brochos/jstream/activity/a;->onActivityResult(IILandroid/content/Intent;)V
    const/16 v0, 0x63
    if-ne p1, v0, :done
    const/4 v0, -0x1
    if-ne p2, v0, :done
    if-eqz p3, :done
    const-string v0, "station"
    invoke-virtual {p3, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :done
    invoke-virtual {p0, p2, p3}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :done
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2
    invoke-super {p0, p1}, Lcom/brochos/jstream/activity/a;->onSaveInstanceState(Landroid/os/Bundle;)V
    const-string v0, "shomerMenuOpen"
    iget-boolean v1, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOpen:Z
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    return-void
.end method

.method public onBackPressed()V
    .locals 1
    iget-boolean v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOpen:Z
    if-eqz v0, :back
    iget-boolean v0, p0, Lcom/brochos/jstream/activity/StationActivity;->shomerMenuOrigin:Z
    if-nez v0, :back
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/StationActivity;->showShomerMenu(Z)V
    return-void
    :back
    invoke-super {p0}, Lcom/brochos/jstream/activity/a;->onBackPressed()V
    return-void
.end method
'''
write(p,s)
edit(SM+'l.smali','invoke-static {v0, p1}, Lcom/brochos/jstream/activity/FlipMenu;->markQuality(Landroid/app/Activity;I)V','invoke-virtual {v0, p1}, Lcom/brochos/jstream/activity/StationActivity;->shomerMarkQuality(I)V')
print('PASS: native TCL softkeys, hint-only footers, no action bar, Settings/Favorites and original player actions in Stations Menu')
