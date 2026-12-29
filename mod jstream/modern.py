"""Modern Shomer UI layer for exact JStream after modify.py and finish.py."""
from pathlib import Path
import xml.etree.ElementTree as E
import re
R=Path('mod')
A='{http://schemas.android.com/apk/res/android}'
E.register_namespace('android',A[1:-1])
def write(path,s): (R/path).write_text(s)
def once(s,a,b):
 assert s.count(a)==1,(a,s.count(a))
 return s.replace(a,b)
def edit(path,a,b):write(path,once((R/path).read_text(),a,b))
def attrs(e,**kw):
 for k,v in kw.items():e.set(A+k,str(v))
def node(tag,**kw):
 e=E.Element(tag);attrs(e,**kw);return e
def xml(path,fn):
 t=E.parse(R/path);fn(t.getroot());t.write(R/path,encoding='utf-8',xml_declaration=True)
def add_value(path,s):edit(path,'</resources>',s+'\n</resources>')
def shape(color,stroke=None,radius=8):
 return f'<shape xmlns:android="{A[1:-1]}"><solid android:color="{color}"/><corners android:radius="{radius}dp"/>'+ (f'<stroke android:width="2dp" android:color="{stroke}"/>' if stroke else '')+'</shape>'
# Actual Shomer Settings ui/Look.kt, 2fbed00a072eafc4e598ea48ee7c314b6166f205
pal={
 'light':dict(bg='#E2ECF7',card='#F1F7FD',card2='#D5E3F2',line='#BFD1E6',text='#14202E',dim='#4C5B70',accent='#1B57B0',focus='#A9CBF1',soft='#CFDFF0',focus_text='#0A2540',focus_dim='#0A2540'),
 'dark':dict(bg='#0B0E13',card='#161B22',card2='#1C222B',line='#232A35',text='#F2F4F7',dim='#9AA4B2',accent='#3D8BFF',focus='#1E2A3C',soft='#10141A',focus_text='#FFFFFF',focus_dim='#C9D1DC')
}
names=('Bg','Card','Card2','Line','Text','Dim','Accent','Soft','FocusCard','ListSelector','ButtonText','RowText')
add_value('res/values/attrs.xml','\n'.join(f'    <attr name="shomer{n}" format="color|reference"/>' for n in names))
# Explicit stable style IDs avoid name lookup against renamed APK package.
add_value('res/values/public.xml','    <public type="style" name="ShomerLight" id="0x7f0a0134"/>\n    <public type="style" name="ShomerDark" id="0x7f0a0135"/>')
# Existing theme IDs and all public resources retained; new names allocated by Apktool.
# Explicit activity themes avoid forcing global app system-night preference.
for mode,c in pal.items():
 for name,color,stroke in [('card',c['card'],None),('panel',c['card2'],None),('focused',c['focus'],c['accent']),('pressed',c['focus'],c['accent']),('active',c['card2'],c['line'])]:
  write(f'res/drawable/shomer_{mode}_{name}.xml',shape(color,stroke))
 write(f'res/drawable/shomer_{mode}_control.xml',f'''<selector xmlns:android="{A[1:-1]}">
 <item android:state_focused="true" android:drawable="@drawable/shomer_{mode}_focused"/>
 <item android:state_pressed="true" android:drawable="@drawable/shomer_{mode}_pressed"/>
 <item android:state_selected="true" android:drawable="@drawable/shomer_{mode}_focused"/>
 <item android:state_activated="true" android:drawable="@drawable/shomer_{mode}_active"/>
 <item android:drawable="@drawable/shomer_{mode}_card"/>
 </selector>''')
 write(f'res/drawable/shomer_{mode}_selector.xml',f'''<selector xmlns:android="{A[1:-1]}">
 <item android:state_focused="true" android:drawable="@drawable/shomer_{mode}_focused"/>
 <item android:state_pressed="true" android:drawable="@drawable/shomer_{mode}_pressed"/>
 <item android:state_selected="true" android:drawable="@drawable/shomer_{mode}_focused"/>
 <item android:drawable="@android:color/transparent"/>
 </selector>''')
 (R/'res/color').mkdir(exist_ok=True)
 for name,normal,focused in [('text',c['text'],c['focus_text']),('dim',c['dim'],c['focus_dim'])]:
  write(f'res/color/shomer_{mode}_{name}.xml',f'''<selector xmlns:android="{A[1:-1]}">
 <item android:state_focused="true" android:color="{focused}"/>
 <item android:state_selected="true" android:color="{focused}"/>
 <item android:color="{normal}"/>
 </selector>''')
 parent='Theme.AppCompat.Light' if mode=='light' else 'Theme.AppCompat'
 title='ShomerLight' if mode=='light' else 'ShomerDark'
 pairs=dict(colorPrimary=c['soft'],colorPrimaryDark=c['bg'],colorAccent=c['accent'],
   **{'android:windowBackground':c['bg'],'android:colorBackground':c['bg'],
      'android:textColorPrimary':c['text'],'android:textColorSecondary':c['dim'],
      'android:colorAccent':c['accent'],'android:listSelector':f'@drawable/shomer_{mode}_selector',
      'android:alertDialogTheme':f'@style/{title}Dialog','android:popupMenuStyle':f'@style/{title}Popup',
      'android:buttonStyle':f'@style/{title}Button','android:windowLightStatusBar':'true' if mode=='light' else 'false',
      'android:statusBarColor':c['bg'],'android:navigationBarColor':c['soft']})
 for n,k in [('Bg','bg'),('Line','line'),('Text','text'),('Dim','dim'),('Accent','accent'),('Soft','soft')]:pairs['shomer'+n]=c[k]
 for n,v in [('Card','card'),('Card2','panel'),('FocusCard','control'),('ListSelector','selector')]:pairs['shomer'+n]=f'@drawable/shomer_{mode}_{v}'
 pairs['shomerButtonText']=f'@color/shomer_{mode}_text';pairs['shomerRowText']=f'@color/shomer_{mode}_dim'
 items=lambda d:'\n'.join(f'    <item name="{k}">{v}</item>' for k,v in d.items())
 diag='@android:style/Theme.Material.Light.Dialog.Alert' if mode=='light' else '@android:style/Theme.Material.Dialog.Alert'
 popup='@android:style/Widget.Material.Light.PopupMenu' if mode=='light' else '@android:style/Widget.Material.PopupMenu'
 btn='@android:style/Widget.Material.Light.Button' if mode=='light' else '@android:style/Widget.Material.Button'
 style=f'''<style name="{title}" parent="@style/{parent}">
{items(pairs)}
</style>
<style name="{title}Dialog" parent="{diag}">
{items({'android:colorAccent':c['accent'],'android:colorBackground':c['card'],'android:textColorPrimary':c['text'],'android:textColorSecondary':c['dim'],'android:listSelector':f'@drawable/shomer_{mode}_selector','android:buttonStyle':f'@style/{title}Button'})}
</style>
<style name="{title}Popup" parent="{popup}">
<item name="android:popupBackground">@drawable/shomer_{mode}_card</item>
</style>
<style name="{title}Button" parent="{btn}">
<item name="android:background">@drawable/shomer_{mode}_control</item>
<item name="android:textColor">@color/shomer_{mode}_text</item>
<item name="android:textAllCaps">false</item><item name="android:minHeight">32dp</item>
</style>'''
 add_value('res/values/styles.xml',style)
# Modern platform Material native widgets/dialogs and vector drawables require API 21.
edit('apktool.yml','minSdkVersion: 11','minSdkVersion: 21')
# Existing public resources remain stable, including theme ID; default startup follows system
# after the activity resolves effective persisted appearance.
edit('AndroidManifest.xml','android:theme="@style/JStreamTheme1"','android:theme="@style/ShomerLight"')
# Home is a compact title, station/metadata card, one explicit play button and soft bar.
# IDs and runtime types (especially ImageButton play and ad FrameLayout) are unchanged.
def home(land):
 root=node('LinearLayout',id='@id/mainContent',orientation='vertical',layout_width='match_parent',layout_height='match_parent',padding='4dp',background='?attr/shomerBg')
 top=node('LinearLayout',orientation='horizontal' if land else 'vertical',layout_width='match_parent',layout_height='0dp',layout_weight='1')
 root.append(top)
 card=node('LinearLayout',orientation='vertical',layout_width='0dp' if land else 'match_parent',layout_height='match_parent' if land else '0dp',layout_weight='1',background='?attr/shomerCard',padding='6dp',gravity='center',layout_margin='2dp')
 top.append(card)
 card.append(node('TextView',text='NOW PLAYING',layout_width='match_parent',layout_height='wrap_content',textColor='?attr/shomerDim',textSize='10sp',textStyle='bold',gravity='center',includeFontPadding='false'))
 card.append(node('TextView',id='@id/thestream',layout_width='match_parent',layout_height='wrap_content',textSize='16sp',maxLines='2',ellipsize='end',gravity='center',textColor='?attr/shomerText',textStyle='bold',text='@string/select_station',drawablePadding='4dp'))
 card.append(node('TextView',id='@id/thesongs',layout_width='match_parent',layout_height='0dp',layout_weight='1',textSize='13sp',maxLines='3',ellipsize='end',gravity='center',textColor='?attr/shomerDim',text='@string/ellipsis'))
 controls=node('LinearLayout',orientation='vertical',layout_width='0dp' if land else 'match_parent',layout_height='match_parent' if land else 'wrap_content',gravity='center',layout_margin='2dp',padding='2dp')
 if land:attrs(controls,layout_weight='1')
 top.append(controls)
 play=node('ImageButton',id='@id/playButton',layout_width='49dp',layout_height='40dp',layout_gravity='center_horizontal',src='@drawable/play',tint='?attr/shomerAccent',scaleType='centerInside',padding='6dp',background='?attr/shomerFocusCard',focusable='true',clickable='true',contentDescription='@string/desc_play',nextFocusDown='@id/stationButton')
 controls.append(play)
 controls.append(node('TextView',id='@id/perinf',layout_width='match_parent',layout_height='wrap_content',textSize='12sp',textStyle='bold',maxLines='1',ellipsize='end',gravity='center',textColor='?attr/shomerText',text='@string/status_stopped'))
 controls.append(node('TextView',id='@id/sleepStatus',layout_width='match_parent',layout_height='wrap_content',visibility='gone',textSize='11sp',maxLines='1',ellipsize='end',gravity='center',textColor='?attr/shomerDim'))
 root.append(node('FrameLayout',id='@id/adContainer',layout_width='match_parent',layout_height='wrap_content'))
 root.append(node('TextView',id='@id/theads',layout_width='match_parent',layout_height='wrap_content',textSize='11sp',maxLines='2',ellipsize='end',background='?attr/shomerCard2',textColor='?attr/shomerText',visibility='gone',padding='3dp'))
 root.append(node('View',id='@id/bottomDivider',background='?attr/shomerLine',layout_width='match_parent',layout_height='1dp'))
 bar=node('LinearLayout',id='@id/bottomBar',orientation='horizontal',background='?attr/shomerSoft',layout_width='match_parent',layout_height='wrap_content',padding='2dp')
 root.append(bar)
 for i,(key,label) in enumerate([('favButton','Favorites'),('stationButton','Stations'),('flipMenu','Menu')]):
  b=node('Button',id='@id/'+key,text=label,layout_width='0dp',layout_weight='1',layout_height='34dp',layout_margin='1dp',textSize='11sp',textStyle='bold',minWidth='0dp',minHeight='0dp',padding='2dp',textAllCaps='false',focusable='true',clickable='true',background='?attr/shomerFocusCard',textColor='?attr/shomerButtonText',nextFocusUp='@id/playButton')
  ids=['favButton','stationButton','flipMenu']
  if i:attrs(b,nextFocusLeft='@id/'+ids[i-1])
  if i<2:attrs(b,nextFocusRight='@id/'+ids[i+1])
  bar.append(b)
 return root
for loc in ('layout','layout-land'):
 E.ElementTree(home(loc=='layout-land')).write(R/f'res/{loc}/main_content2.xml',encoding='utf-8',xml_declaration=True)
# Vector art replacing legacy player icon resources on supported API; widgets untouched.
for name,path in {'play':'M 7,4 L 21,12 L 7,20 Z','stop':'M 6,6 L 18,6 L 18,18 L 6,18 Z'}.items():
 write(f'res/drawable/{name}.xml',f'<vector xmlns:android="{A[1:-1]}" android:width="26dp" android:height="26dp" android:viewportWidth="24" android:viewportHeight="24"><path android:fillColor="#FFFFFFFF" android:pathData="{path}"/></vector>')
 for p in R.glob(f'res/drawable-*/*{name}.png'):
  if p.stem==name:p.unlink()
# Home's own drawables for quality labels are existing app artwork. Replace with neutral
# two-toned geometric indicators, one/three bars; meaningful stream name remains text.
for name,path in {'hq_d':'M 1,10 L 4,10 L 4,15 L 1,15 Z M 6,6 L 9,6 L 9,15 L 6,15 Z M 11,2 L 14,2 L 14,15 L 11,15 Z','lq_d':'M 1,10 L 4,10 L 4,15 L 1,15 Z'}.items():
 write(f'res/drawable/{name}.xml',f'<vector xmlns:android="{A[1:-1]}" android:width="16dp" android:height="16dp" android:viewportWidth="16" android:viewportHeight="16"><path android:fillColor="#FF3D8BFF" android:pathData="{path}"/></vector>')
 for p in R.glob(f'res/drawable-*/*{name}.png'):
  if p.stem==name:p.unlink()
# Favorites and stations keep original layout semantics and slot IDs, all visible rows/cards
# use the same Shomer focus state rather than legacy bright-orange background.
def reface(e):
 attrs(e,background='?attr/shomerBg',padding='3dp')
 for v in e.iter():
  i=v.get(A+'id')
  if i=='@id/editingView':attrs(v,background='?attr/shomerCard2',paddingTop='3dp',paddingBottom='3dp')
  if v.tag=='TextView':attrs(v,textColor='?attr/shomerText')
  if v.tag=='Button':attrs(v,background='?attr/shomerFocusCard',textColor='?attr/shomerButtonText',textAllCaps='false',textStyle='bold',layout_height='33dp',layout_margin='2dp')
for loc in ('layout','layout-land'):
 for name in ('favorites','favorites2'):xml(f'res/{loc}/{name}.xml',reface)
def favorite_item(e):
 attrs(e,background='?attr/shomerFocusCard',padding='3dp')
 for v in e.iter():
  i=v.get(A+'id')
  if i=='@id/favNum':attrs(v,textColor='?attr/shomerButtonText',textSize='13sp',textStyle='bold',duplicateParentState='true',background='@android:color/transparent')
  if i=='@id/favText':attrs(v,textColor='?attr/shomerButtonText',textSize='12sp',textStyle='bold',maxLines='2',singleLine='false',duplicateParentState='true')
  if i=='@id/favSong':attrs(v,textColor='?attr/shomerRowText',textSize='10sp',duplicateParentState='true')
for n in ('favorite_item','favorite_item2'):xml(f'res/layout/{n}.xml',favorite_item)
def station(e):
 attrs(e,background='?attr/shomerBg',padding='4dp')
 for v in e.iter('Button'):attrs(v,background='?attr/shomerFocusCard',textColor='?attr/shomerButtonText',textAllCaps='false',textStyle='bold',layout_margin='1dp',textSize='12sp')
xml('res/layout/activity_stations.xml',station)
def station_row(e):
 attrs(e,background='?attr/shomerFocusCard',padding='3dp')
 for v in e.iter():
  if v.tag=='TextView':attrs(v,textColor='?attr/shomerButtonText' if v.get(A+'id')=='@id/stationName' else '?attr/shomerRowText',duplicateParentState='true')
  if v.get(A+'id')=='@id/stationName':attrs(v,textStyle='bold')
  if v.get(A+'id')=='@id/stationContainer':attrs(v,duplicateParentState='true')
xml('res/layout/station_item.xml',station_row)
for n in ('loading','home'):xml(f'res/layout/{n}.xml',lambda e:attrs(e,background='?attr/shomerBg'))
# Native list preference for persisted auto/light/dark, all resource variants.
add_value('res/values/arrays.xml','''<string-array name="shomer_theme_labels"><item>Follow system</item><item>Light</item><item>Dark</item></string-array>
<string-array name="shomer_theme_values"><item>system</item><item>light</item><item>dark</item></string-array>''')
for p in R.glob('res/xml-*/prefs.xml'):
 def preferences(e):
  c=node('PreferenceCategory',title='Appearance')
  c.append(node('ListPreference',key='shomerTheme',title='Theme',summary='%s',entries='@array/shomer_theme_labels',entryValues='@array/shomer_theme_values',defaultValue='system',dialogTitle='Appearance'))
  e.insert(0,c)
 xml(str(p.relative_to(R)),preferences)
# Theme selection uses Android's actual uiMode (no global setting overrides).
sm='smali/com/brochos/jstream/activity/'
write(sm+'ShomerTheme.smali','''.class public final Lcom/brochos/jstream/activity/ShomerTheme;
.super Ljava/lang/Object;

.method public static resolve(Landroid/app/Activity;)I
    .locals 4
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "shomerTheme"
    const-string v2, "system"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "dark"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :dark
    const-string v1, "light"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :light
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I
    and-int/lit8 v0, v0, 0x30
    const/16 v1, 0x20
    if-eq v0, v1, :dark
    :light
    const v0, 0x7f0a0134
    return v0
    :dark
    const v0, 0x7f0a0135
    return v0
.end method

.method public static apply(Landroid/app/Activity;)I
    .locals 1
    invoke-static {p0}, Lcom/brochos/jstream/activity/ShomerTheme;->resolve(Landroid/app/Activity;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTheme(I)V
    return v0
.end method

.method public static refresh(Landroid/app/Activity;I)V
    .locals 1
    invoke-static {p0}, Lcom/brochos/jstream/activity/ShomerTheme;->resolve(Landroid/app/Activity;)I
    move-result v0
    if-eq v0, p1, :done
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V
    :done
    return-void
.end method
''')
for cls in ('a','PrefActivity'):
 path=sm+cls+'.smali'
 s=(R/path).read_text()
 desc='Lcom/brochos/jstream/activity/'+cls+';'
 field='.field private shomerTheme:I'
 s=once(s,'# instance fields','# instance fields\n'+field)
 anchor='    invoke-super {p0, p1}, Landroid/support/v7/a/v;->onCreate(Landroid/os/Bundle;)V' if cls=='a' else '    .line 79\n    invoke-direct {p0}, Lcom/brochos/jstream/activity/PrefActivity;->b()Landroid/support/v7/a/x;'
 s=once(s,anchor,'''    invoke-static {p0}, Lcom/brochos/jstream/activity/ShomerTheme;->apply(Landroid/app/Activity;)I
    move-result v0
    iput v0, p0, '''+desc+'''->shomerTheme:I

'''+anchor)
 anchor='    invoke-super {p0}, Landroid/support/v7/a/v;->onResume()V' if cls=='a' else '    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V'
 s=once(s,anchor,anchor+'''

    iget v0, p0, '''+desc+'''->shomerTheme:I
    invoke-static {p0, v0}, Lcom/brochos/jstream/activity/ShomerTheme;->refresh(Landroid/app/Activity;I)V
''')
 if cls=='PrefActivity':
  # Original framework preference persists the value and saves native ListView focus
  # on recreate. Theme callback is separate from old orientation preference handler.
  anchor='    :cond_1\n    const-string v0, "lastUpdate"\n    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z'
  # Exact source includes a debug line but no blank between :cond_1 and const-string.
  if anchor not in s:
   anchor='    :cond_1\n    const-string v0, "lastUpdate"\n\n    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z'
  s=once(s,anchor,'''    :cond_1
    const-string v0, "shomerTheme"
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :shomer_not_theme
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V
    return-void
    :shomer_not_theme
'''+anchor.replace('    :cond_1\n',''))
 write(path,s)
# Save only a real, ID-addressable focused view across Activity recreation; restore once.
p=R/(sm+'a.smali');t=p.read_text()
t=once(t,'.field private shomerTheme:I','.field private shomerTheme:I\n.field private shomerSavedFocus:I')
anchor='    invoke-super {p0, p1}, Landroid/support/v7/a/v;->onCreate(Landroid/os/Bundle;)V'
t=once(t,anchor,anchor+'''
    if-eqz p1, :shomer_no_focus
    const-string v0, "shomerSavedFocus"
    const/4 v1, -0x1
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/brochos/jstream/activity/a;->shomerSavedFocus:I
    :shomer_no_focus
''')
p.write_text(t+'''
.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 3
    invoke-super {p0, p1}, Landroid/support/v7/a/v;->onSaveInstanceState(Landroid/os/Bundle;)V
    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/View;->getId()I
    move-result v1
    if-lez v1, :done
    const-string v2, "shomerSavedFocus"
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :done
    return-void
.end method

.method protected onPostResume()V
    .locals 0
    invoke-super {p0}, Landroid/support/v7/a/v;->onPostResume()V
    invoke-virtual {p0}, Lcom/brochos/jstream/activity/a;->restoreShomerFocus()V
    return-void
.end method

.method protected restoreShomerFocus()V
    .locals 2
    iget v0, p0, Lcom/brochos/jstream/activity/a;->shomerSavedFocus:I
    if-lez v0, :done
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/View;->isShown()Z
    move-result v1
    if-eqz v1, :done
    invoke-virtual {v0}, Landroid/view/View;->isFocusable()Z
    move-result v1
    if-eqz v1, :done
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    move-result v1
    if-eqz v1, :done
    const/4 v1, -0x1
    iput v1, p0, Lcom/brochos/jstream/activity/a;->shomerSavedFocus:I
    :done
    return-void
.end method
''')
for cls in ('HomeActivity','FavsActivity'):
 anchor=f'    invoke-virtual {{p0}}, Lcom/brochos/jstream/activity/{cls};->getCurrentFocus()Landroid/view/View;\n    move-result-object v0\n    if-nez v0, :flip_focus_done'
 edit(sm+cls+'.smali',anchor,'    invoke-virtual {p0}, Lcom/brochos/jstream/activity/a;->restoreShomerFocus()V\n'+anchor)
# Native PreferenceActivity already saves its ListView state. Explicitly select the
# appearance row before recreation, so a ListPreference dialog cannot leave focus stale.
path=sm+'PrefActivity.smali'
anchor='    if-eqz v0, :shomer_not_theme\n    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V'
edit(path,anchor,'''    if-eqz v0, :shomer_not_theme
    invoke-virtual {p0}, Landroid/preference/PreferenceActivity;->getListView()Landroid/widget/ListView;
    move-result-object v0
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V
    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocus()Z
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V''')
# Eliminate duplicate action-bar tab strip. Preserve two category pages and existing
# pager callback, making the native buttons' activated state exact (distinct from focus).
p=R/(sm+'StationActivity.smali')
t=p.read_text()
t=once(t,'''    .line 62
    const/4 v0, 0x2

    invoke-virtual {v2, v0}, Landroid/support/v7/a/a;->b(I)V

''','')
start=t.index('    .line 77\n',t.index('setOnPageChangeListener'))
end=t.index('    .line 85\n',start)
t=t[:start]+'''    iget-object v0, p0, Lcom/brochos/jstream/activity/StationActivity;->m:Landroid/support/v4/view/ViewPager;
    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I
    move-result v0
    invoke-static {p0, v0}, Lcom/brochos/jstream/activity/FlipMenu;->markQuality(Landroid/app/Activity;I)V

'''+t[end:]
p.write_text(t)
edit(sm+'l.smali','''    iget-object v0, p0, Lcom/brochos/jstream/activity/l;->a:Landroid/support/v7/a/a;

    invoke-virtual {v0, p1}, Landroid/support/v7/a/a;->a(I)V''','''    iget-object v0, p0, Lcom/brochos/jstream/activity/l;->b:Lcom/brochos/jstream/activity/StationActivity;
    invoke-static {v0, p1}, Lcom/brochos/jstream/activity/FlipMenu;->markQuality(Landroid/app/Activity;I)V''')
p=R/(sm+'FlipMenu.smali')
p.write_text(p.read_text()+'''
.method public static markQuality(Landroid/app/Activity;I)V
    .locals 3
    const v0, 0x7f0e0090
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    const v1, 0x7f0e0091
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v0, :done
    if-eqz v1, :done
    const/4 v2, 0x0
    if-nez p1, :radio
    const/4 v2, 0x1
    :radio
    invoke-virtual {v0, v2}, Landroid/view/View;->setActivated(Z)V
    xor-int/lit8 v2, v2, 0x1
    invoke-virtual {v1, v2}, Landroid/view/View;->setActivated(Z)V
    :done
    return-void
.end method
''')
# The cursor row layout now uses activity-local theme attributes. The old adapter
# was constructed using getApplicationContext(), which cannot apply user-selected
# Light/Dark themes and can fail resolving our custom ?attr values on inflation.
# Use the attached StationActivity for UI inflation/row binder only; the DB loader
# keeps its original application context and lifecycle.
path='smali/com/brochos/jstream/c/b.smali'
anchor='''    .line 61
    invoke-virtual {p0}, Lcom/brochos/jstream/c/b;->c()Landroid/support/v4/app/q;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/q;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 63
    new-instance v0, Lcom/brochos/jstream/f/k;'''
edit(path,anchor,'''    .line 61
    invoke-virtual {p0}, Lcom/brochos/jstream/c/b;->c()Landroid/support/v4/app/q;

    move-result-object v1

    .line 63
    new-instance v0, Lcom/brochos/jstream/f/k;''')
# Explicit content label for changing ImageButton state.
for code,label in [('0x7f02005d','Stop'),('0x7f020058','Play')]:
 anchor=f'    const v1, {code}\n\n    invoke-virtual {{v0, v1}}, Landroid/widget/ImageButton;->setImageResource(I)V'
 edit(sm+'HomeActivity.smali',anchor,anchor+f'\n    const-string v1, "{label}"\n    invoke-virtual {{v0, v1}}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V')
print('PASS: modern Shomer appearance source transformation; explicit Light, Dark, Follow system')
