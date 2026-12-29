from pathlib import Path
import xml.etree.ElementTree as ET
root=Path('mod')
A='{http://schemas.android.com/apk/res/android}'
ET.register_namespace('android',A[1:-1])
def edit(p,fn):
 p=root/p; original=p.read_text()
 changed=fn(original)
 assert changed!=original,p
 p.write_text(changed)
def once(s,a,b):
 assert s.count(a)==1,(a,s.count(a))
 return s.replace(a,b)
def xml(p,fn):
 p=root/p
 t=ET.parse(p);fn(t.getroot());t.write(p,encoding='utf-8',xml_declaration=True)
def setattrs(e,**kwargs):
 for k,v in kwargs.items(): e.set(A+k,str(v))
def new(tag,**kwargs):
 e=ET.Element(tag);setattrs(e,**kwargs);return e
def button(id,text, width='0.0dp',height='38.0dp'):
 return new('Button',id='@id/'+id,text=text,layout_width=width,layout_height=height,layout_weight='1.0' if width=='0.0dp' else '0.0',textSize='12sp',minHeight='0dp',minWidth='0dp',padding='2dp',focusable='true',clickable='true',background='@drawable/bg_bots')
def row():
 return new('LinearLayout',orientation='horizontal',layout_width='match_parent',layout_height='wrap_content')
# Separate app ID and app-local custom intent actions; preserve class namespace, original
# publisher links and all actual service-access behavior.
edit('AndroidManifest.xml',lambda s:once(s,'package="com.android.cts.jstream"','package="com.shomer.jstream"'))
# The exact upstream has no billing client, SKU or purchase implementation. Remove only the unused declaration.
edit('AndroidManifest.xml',lambda s:once(s,'    <uses-permission android:name="com.android.vending.BILLING"/>\n',''))
for p in list(root.glob('smali/com/brochos/jstream/**/*.smali'))+[root/'AndroidManifest.xml']:
 s=p.read_text(); t=s
 for x in ('ACTION_PLAY','ACTION_STOP','streamer','ping'):
  # Only exact string operands or manifest action names, never class descriptors.
  t=t.replace('"com.brochos.jstream.'+x+'"','"com.shomer.jstream.'+x+'"')
 if p.name=='Widget1Provider.smali':
  t=once(t,'const-string v1, "com.brochos.jstream"','const-string v1, "com.shomer.jstream"')
 if t!=s:p.write_text(t)
# New permanent resource IDs (original public IDs unchanged).
for name,num in [('flipMenu',0x7f0e008f),('qualityHigh',0x7f0e0090),('qualityRadio',0x7f0e0091)]:
 for file,item in [('res/values/public.xml',f'    <public type="id" name="{name}" id="0x{num:08x}" />\n'),('res/values/ids.xml',f'    <id name="{name}" />\n')]:
  edit(file, lambda s,i=item:once(s,'</resources>',i+'</resources>'))
# Build compact portrait player keeping the exact original view IDs/types. Song/metadata
# and status are readable with a weighted song area instead of overlapping fixed panels.
portrait=root/'res/layout/main_content2.xml'
portrait.write_text('''<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android" android:orientation="vertical" android:id="@id/mainContent" android:layout_width="match_parent" android:layout_height="match_parent" android:padding="3dp">
    <TextView android:id="@id/thestream" android:layout_width="match_parent" android:layout_height="wrap_content" android:textSize="16sp" android:maxLines="2" android:ellipsize="end" android:gravity="center" android:text="@string/select_station"/>
    <TextView android:id="@id/thesongs" android:layout_width="match_parent" android:layout_height="0dp" android:layout_weight="1" android:textSize="14sp" android:maxLines="3" android:ellipsize="end" android:gravity="center" android:text="@string/ellipsis"/>
    <ImageButton android:id="@id/playButton" android:layout_width="48dp" android:layout_height="42dp" android:layout_gravity="center_horizontal" android:src="@drawable/play" android:scaleType="fitCenter" android:padding="3dp" android:background="@drawable/bg_bots" android:focusable="true" android:clickable="true" android:contentDescription="@string/desc_play" android:nextFocusDown="@id/stationButton"/>
    <TextView android:id="@id/perinf" android:layout_width="match_parent" android:layout_height="wrap_content" android:textSize="13sp" android:maxLines="2" android:ellipsize="end" android:gravity="center" android:text="@string/status_stopped"/>
    <TextView android:id="@id/sleepStatus" android:layout_width="match_parent" android:layout_height="wrap_content" android:visibility="gone" android:textSize="12sp" android:maxLines="1" android:ellipsize="end" android:gravity="center"/>
    <FrameLayout android:id="@id/adContainer" android:layout_width="match_parent" android:layout_height="wrap_content"/>
    <TextView android:id="@id/theads" android:layout_width="match_parent" android:layout_height="wrap_content" android:textSize="12sp" android:maxLines="2" android:ellipsize="end" android:background="@drawable/bg4" android:visibility="gone" android:padding="2dp"/>
    <View android:id="@id/bottomDivider" android:background="@color/accent_color" android:layout_width="match_parent" android:layout_height="2dp"/>
    <LinearLayout android:id="@id/bottomBar" android:orientation="horizontal" android:layout_width="match_parent" android:layout_height="wrap_content">
        <Button android:id="@id/favButton" android:layout_width="0dp" android:layout_height="40dp" android:layout_weight="1" android:text="Favorites" android:textSize="11sp" android:minWidth="0dp" android:minHeight="0dp" android:padding="2dp" android:focusable="true" android:clickable="true" android:background="@drawable/bg_bots" android:nextFocusRight="@id/stationButton" android:nextFocusUp="@id/playButton"/>
        <Button android:id="@id/stationButton" android:layout_width="0dp" android:layout_height="40dp" android:layout_weight="1" android:text="Stations" android:textSize="11sp" android:minWidth="0dp" android:minHeight="0dp" android:padding="2dp" android:focusable="true" android:clickable="true" android:background="@drawable/bg_bots" android:nextFocusLeft="@id/favButton" android:nextFocusRight="@id/flipMenu" android:nextFocusUp="@id/playButton"/>
        <Button android:id="@id/flipMenu" android:layout_width="0dp" android:layout_height="40dp" android:layout_weight="1" android:text="Menu" android:textSize="11sp" android:minWidth="0dp" android:minHeight="0dp" android:padding="2dp" android:focusable="true" android:clickable="true" android:background="@drawable/bg_bots" android:nextFocusLeft="@id/stationButton" android:nextFocusUp="@id/playButton"/>
    </LinearLayout>
</LinearLayout>
''')
# Landscape home preserve its original controls and add the same independent Menu affordance.
def landhome(e):
 for x in e.iter():
  id=x.get(A+'id')
  if id in ('@id/playButton','@id/favButton','@id/stationButton'):
   setattrs(x,focusable='true',clickable='true')
  if id=='@id/playButton':setattrs(x,background='@drawable/bg_bots',contentDescription='@string/desc_play')
  if id=='@id/bottomBar':
   setattrs(x,layout_height='42dp')
   x.append(button('flipMenu','Menu',height='match_parent'))
xml('res/layout-land/main_content2.xml',landhome)
# Stable favorite destinations; grid directional adjacency native, list draws compact rows.
for loc in ['layout','layout-land']:
 for name in ['favorites','favorites2']:
  def favorites(e):
   b=button('flipMenu','Menu',width='match_parent')
   e.append(b)
   # Land list originally has match-parent horizontal container; make it use leftover
   # height and weighted, so footer remains visible.
   if loc=='layout-land' and name=='favorites2':
    for x in e:
     if x.tag=='LinearLayout' and x.get(A+'orientation')=='horizontal':
      setattrs(x,layout_height='0dp',layout_weight='1')
  xml(f'res/{loc}/{name}.xml',favorites)
def favoriteitem(e):
 setattrs(e,focusable='true',clickable='true',descendantFocusability='blocksDescendants',layout_margin='2dp')
 for x in e.iter():
  i=x.get(A+'id')
  if i=='@id/favNum': setattrs(x,textSize='18sp')
  elif i=='@id/favText':setattrs(x,textSize='13sp',maxLines='2',ellipsize='end')
  elif i=='@id/favSong':setattrs(x,textSize='11sp',maxLines='1',ellipsize='end')
for name in ['favorite_item','favorite_item2']: xml(f'res/layout/{name}.xml',favoriteitem)
xml('res/layout/favorite_item2.xml',lambda e:setattrs(e,minHeight='0dp',padding='2dp'))
# List rows retain cursor-adapter view IDs; only row geometry/text constraints changed.
def stationitem(e):
 setattrs(e,layout_height='wrap_content',descendantFocusability='blocksDescendants')
 x=next(e.iter('RelativeLayout'))
 setattrs(x,layout_height='wrap_content',minHeight='44dp')
 for v in x:
  i=v.get(A+'id')
  if i=='@id/stationName':setattrs(v,textSize='14sp',maxLines='2',ellipsize='end',layout_toLeftOf='@id/stationSpeed')
  elif i=='@id/stationSpeed':setattrs(v,textSize='11sp',layout_width='wrap_content',layout_height='wrap_content',layout_alignParentRight='true',paddingTop='3dp',paddingRight='5dp')
  elif i=='@id/stationSong':setattrs(v,textSize='11sp',maxLines='1',ellipsize='end',layout_alignParentRight='true')
  # Selected marker remains separate from native ListView selector.
xml('res/layout/station_item.xml',stationitem)
(root/'res/layout/activity_stations.xml').write_text('''<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android" android:orientation="vertical" android:layout_width="match_parent" android:layout_height="match_parent">
    <LinearLayout android:orientation="horizontal" android:layout_width="match_parent" android:layout_height="38dp">
        <Button android:id="@id/qualityHigh" android:layout_width="0dp" android:layout_height="match_parent" android:layout_weight="1" android:text="High" android:textSize="12sp" android:minWidth="0dp" android:minHeight="0dp" android:padding="2dp" android:background="@drawable/bg_bots" android:focusable="true" android:clickable="true" android:nextFocusRight="@id/qualityRadio"/>
        <Button android:id="@id/qualityRadio" android:layout_width="0dp" android:layout_height="match_parent" android:layout_weight="1" android:text="Radio" android:textSize="12sp" android:minWidth="0dp" android:minHeight="0dp" android:padding="2dp" android:background="@drawable/bg_bots" android:focusable="true" android:clickable="true" android:nextFocusLeft="@id/qualityHigh" android:nextFocusRight="@id/flipMenu"/>
        <Button android:id="@id/flipMenu" android:layout_width="0dp" android:layout_height="match_parent" android:layout_weight="1" android:text="Menu" android:textSize="12sp" android:minWidth="0dp" android:minHeight="0dp" android:padding="2dp" android:background="@drawable/bg_bots" android:focusable="true" android:clickable="true" android:nextFocusLeft="@id/qualityRadio"/>
    </LinearLayout>
    <android.support.v4.view.ViewPager android:id="@id/pager" android:layout_width="match_parent" android:layout_height="0dp" android:layout_weight="1" android:descendantFocusability="afterDescendants"/>
</LinearLayout>
''')
# Menu button uses native PopupMenu routed through the original activity callbacks.
# Android 11 target; original API7 compatibility remains for original UI logic, but new
# PopupMenu requires API11. Declare that accurately.
edit('apktool.yml',lambda s:once(s,'minSdkVersion: 7','minSdkVersion: 11'))
helper=root/'smali/com/brochos/jstream/activity/FlipMenu.smali'
helper.write_text('''.class public final Lcom/brochos/jstream/activity/FlipMenu;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;

.field private final owner:Landroid/app/Activity;

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/brochos/jstream/activity/FlipMenu;->owner:Landroid/app/Activity;
    return-void
.end method

.method public static bind(Landroid/app/Activity;)V
    .locals 3
    const v0, 0x7f0e008f
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    new-instance v1, Lcom/brochos/jstream/activity/FlipMenu;
    invoke-direct {v1, p0}, Lcom/brochos/jstream/activity/FlipMenu;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const v0, 0x7f0e0090
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    const v0, 0x7f0e0091
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :done
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5
    iget-object v0, p0, Lcom/brochos/jstream/activity/FlipMenu;->owner:Landroid/app/Activity;
    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v1
    const v2, 0x7f0e008f
    if-ne v1, v2, :quality
    new-instance v2, Landroid/widget/PopupMenu;
    invoke-direct {v2, v0, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V
    invoke-virtual {v2}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v3
    invoke-virtual {v0, v3}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z
    move-result v4
    if-eqz v4, :done
    invoke-virtual {v0, v3}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z
    move-result v4
    if-eqz v4, :done
    invoke-virtual {v2, p0}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
    invoke-virtual {v2}, Landroid/widget/PopupMenu;->show()V
    return-void
    :quality
    const v2, 0x7f0e0052
    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done
    check-cast v2, Landroid/support/v4/view/ViewPager;
    const v3, 0x7f0e0090
    const/4 v4, 0x0
    if-eq v1, v3, :page
    const/4 v4, 0x1
    :page
    invoke-virtual {v2, v4}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V
    :done
    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1
    iget-object v0, p0, Lcom/brochos/jstream/activity/FlipMenu;->owner:Landroid/app/Activity;
    invoke-virtual {v0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
    move-result v0
    return v0
.end method
''')
for act in ['HomeActivity','FavsActivity','StationActivity']:
 f=f'smali/com/brochos/jstream/activity/{act}.smali'
 anchor=f'invoke-virtual {{p0, v0}}, Lcom/brochos/jstream/activity/{act};->setContentView(I)V'
 edit(f,lambda s,a=anchor:once(s,a,a+'\n\n    invoke-static {p0}, Lcom/brochos/jstream/activity/FlipMenu;->bind(Landroid/app/Activity;)V'))
# The socket is already loopback-only, but legacy code accepted any base64 URL.
# Bind requests to the exact encoded URL of the app-selected station. The worker checks
# the current owner instance (volatile field), exact path, before URI decoding/network.
ep='smali/com/brochos/jstream/e/'
edit(ep+'h.smali',lambda s:once(once(s,'.field private e:Landroid/os/Handler;','.field private e:Landroid/os/Handler;\n.field public volatile f:Ljava/lang/String;'), 'invoke-virtual {v1, v0, v2, v3}, Lcom/brochos/jstream/e/b;->a(Ljava/net/Socket;ILandroid/os/Handler;)V', 'invoke-virtual {v1, v0, v2, v3, p0}, Lcom/brochos/jstream/e/b;->a(Ljava/net/Socket;ILandroid/os/Handler;Lcom/brochos/jstream/e/h;)V'))
def proxy(s):
 s=once(s,'.field private f:Landroid/os/Handler;','.field private f:Landroid/os/Handler;\n.field private g:Lcom/brochos/jstream/e/h;')
 s=once(s,'.method public a(Ljava/net/Socket;ILandroid/os/Handler;)V','.method public a(Ljava/net/Socket;ILandroid/os/Handler;Lcom/brochos/jstream/e/h;)V')
 s=once(s,'iput-object p3, p0, Lcom/brochos/jstream/e/b;->f:Landroid/os/Handler;','iput-object p3, p0, Lcom/brochos/jstream/e/b;->f:Landroid/os/Handler;\n    iput-object p4, p0, Lcom/brochos/jstream/e/b;->g:Lcom/brochos/jstream/e/h;')
 a='invoke-virtual {p1}, Lcom/brochos/jstream/e/a;->a()Ljava/lang/String;\n\n    move-result-object v0'
 b=a+'''
    iget-object v1, p0, Lcom/brochos/jstream/e/b;->g:Lcom/brochos/jstream/e/h;
    if-eqz v1, :reject_flip
    iget-object v6, v1, Lcom/brochos/jstream/e/h;->f:Ljava/lang/String;
    if-eqz v6, :reject_flip
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "/"
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, "/1.mp3"
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :allow_flip
    :reject_flip
    const/4 v0, 0x1
    return v0
    :allow_flip
'''
 return once(s,a,b)
edit(ep+'b.smali',proxy)
def stream(s):
 a='invoke-static {v0, v3}, Lcom/brochos/jstream/f/b;->b([BI)Ljava/lang/String;\n\n    move-result-object v0'
 assert s.count(a)==2
 s=s.replace(a,a+'''
    iget-object v2, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;
    iput-object v0, v2, Lcom/brochos/jstream/e/h;->f:Ljava/lang/String;
''')
 a=':goto_0\n    if-eqz p2, :cond_0'
 s=once(s,a,''':goto_0
    if-nez p2, :flip_low_level
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;
    if-eqz v1, :cond_0
    const/4 v2, 0x0
    iput-object v2, v1, Lcom/brochos/jstream/e/h;->f:Ljava/lang/String;
    goto :cond_0
    :flip_low_level''')
 return s
edit('smali/com/brochos/jstream/streamer/f.smali',stream)
