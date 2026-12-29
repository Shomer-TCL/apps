from pathlib import Path
import xml.etree.ElementTree as E
r=Path('mod')
A='{http://schemas.android.com/apk/res/android}'
E.register_namespace('android',A[1:-1])
def edit(path,a,b):
 p=r/path;s=p.read_text()
 assert s.count(a)==1,(path,s.count(a),a)
 p.write_text(s.replace(a,b))
# Protect app-local dynamic custom receiver while leaving Android system broadcasts
# in their original independent filter; explicit foreground playback service is private.
p='AndroidManifest.xml'
edit(p,'    <uses-permission android:name="android.permission.INTERNET"/>','    <permission android:name="com.shomer.jstream.PRIVATE_PLAYBACK" android:protectionLevel="signature"/>\n    <uses-permission android:name="com.shomer.jstream.PRIVATE_PLAYBACK"/>\n    <uses-permission android:name="android.permission.INTERNET"/>')
edit(p,'<service android:name="com.brochos.jstream.streamer.Streamer"/>','<service android:exported="false" android:name="com.brochos.jstream.streamer.Streamer"/>')
p='smali/com/brochos/jstream/streamer/Streamer.smali'
edit(p,'''    .line 184
    const-string v1, "android.media.AUDIO_BECOMING_NOISY"''','''    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->w:Landroid/content/BroadcastReceiver;
    const-string v2, "com.shomer.jstream.PRIVATE_PLAYBACK"
    const/4 v3, 0x0
    invoke-virtual {p0, v1, v0, v2, v3}, Lcom/brochos/jstream/streamer/Streamer;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V
    .line 184
    const-string v1, "android.media.AUDIO_BECOMING_NOISY"''')
p='smali/com/brochos/jstream/streamer/l.smali'
edit(p,'''    .line 129
    iget-object v0, p0, Lcom/brochos/jstream/streamer/l;->a:Lcom/brochos/jstream/streamer/Streamer;''','''    # Station selection is accepted only by explicit non-exported service;
    # custom broadcasts can toggle/stop the current selection, never replace it.
    const-string v0, "station"
    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_0
    const-string v0, "stationId"
    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_0
    .line 129
    iget-object v0, p0, Lcom/brochos/jstream/streamer/l;->a:Lcom/brochos/jstream/streamer/Streamer;''')
# Remote advertisement text remains visible, but the supplied arbitrary link is
# not sent to a browser in this keypad-only edition. Rating market URI unchanged.
p='smali/com/brochos/jstream/activity/HomeActivity.smali'
edit(p,'''    .line 409
    iget-object v0, p0, Lcom/brochos/jstream/activity/HomeActivity;->z:Lcom/brochos/jstream/activity/h;

    iget-object v0, v0, Lcom/brochos/jstream/activity/h;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 410
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/activity/HomeActivity;->startActivity(Landroid/content/Intent;)V''','''    const-string v0, "External link unavailable in this keypad edition."
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V''')
# Initial focus only when owner doesn't already have a real focused view. No focus stolen
# on ordinary refreshes; if layout rebind removed prior focus, default first row.
edit(p,'''    .line 165
    return-void
.end method

.method private n()V''','''    invoke-virtual {p0}, Lcom/brochos/jstream/activity/HomeActivity;->getCurrentFocus()Landroid/view/View;
    move-result-object v0
    if-nez v0, :flip_focus_done
    const v0, 0x7f0e006e
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/HomeActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :flip_focus_done
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    :flip_focus_done
    .line 165
    return-void
.end method

.method private n()V''')
edit('smali/com/brochos/jstream/activity/FavsActivity.smali','''    .line 196
    return-void
.end method

.method protected onActivityResult''','''    invoke-virtual {p0}, Lcom/brochos/jstream/activity/FavsActivity;->getCurrentFocus()Landroid/view/View;
    move-result-object v0
    if-nez v0, :flip_focus_done
    const v0, 0x7f0e005b
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/activity/FavsActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :flip_focus_done
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    :flip_focus_done
    .line 196
    return-void
.end method

.method protected onActivityResult''')
# Fix favorite grid child measuring full parent height even when header is present.
p=r/'res/layout/favorite_item.xml'
t=E.parse(p);e=t.getroot()
inner=next(x for x in e if x.tag=='LinearLayout')
inner.set(A+'layout_height','0dp');inner.set(A+'layout_weight','1')
t.write(p,encoding='utf-8',xml_declaration=True)
# Original first-run disclaimer, original billing and original station catalog preserved.
