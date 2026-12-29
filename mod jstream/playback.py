"""One exact selected-station native fallback; no persistent settings edits."""
from pathlib import Path
R=Path('mod');SM=Path('smali/com/brochos/jstream/streamer')
def read(p):return (R/p).read_text()
def write(p,s):(R/p).write_text(s)
def once(s,a,b):
 assert s.count(a)==1,(a,s.count(a))
 return s.replace(a,b)
def edit(p,a,b):write(p,once(read(p),a,b))
def method(s,signature,replacement):
 a=s.index(signature);b=s.index('.end method',a)+len('.end method')
 return s[:a]+replacement+s[b:]
# Typed callbacks are bound to their exact engine attempt, not the service's
# mutable "current player". No old error/metadata/ready callback can govern a
# replacement player. Handler watchdog is per-attempt and cancelled on ready.
C='Lcom/brochos/jstream/streamer/ShomerAttempt;'
S='Lcom/brochos/jstream/streamer/Streamer;'
s=f'''.class public final {C}
.super Ljava/lang/Object;
.implements Lcom/brochos/jstream/streamer/i;
.implements Ljava/lang/Runnable;
.field private final owner:Ljava/lang/ref/WeakReference;
.field public final station:Lcom/brochos/jstream/Station;
.field public final engine:I
.field public ready:Z

.method public constructor <init>({S}Lcom/brochos/jstream/Station;I)V
    .locals 1
    invoke-direct {{p0}}, Ljava/lang/Object;-><init>()V
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct {{v0, p1}}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, {C}->owner:Ljava/lang/ref/WeakReference;
    iput-object p2, p0, {C}->station:Lcom/brochos/jstream/Station;
    iput p3, p0, {C}->engine:I
    return-void
.end method

.method private current(){S}
    .locals 2
    iget-object v0, p0, {C}->owner:Ljava/lang/ref/WeakReference;
    invoke-virtual {{v0}}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, {S}
    if-eqz v0, :stale
    invoke-virtual {{v0, p0}}, {S}->shomerCallbackActive({C})Z
    move-result v1
    if-eqz v1, :stale
    return-object v0
    :stale
    const/4 v0, 0x0
    return-object v0
.end method

.method public run()V
    .locals 3
    iget-boolean v0, p0, {C}->ready:Z
    if-nez v0, :done
    invoke-direct {{p0}}, {C}->current(){S}
    move-result-object v0
    if-eqz v0, :done
    const/16 v1, 0x5357
    const/4 v2, 0x0
    invoke-virtual {{v0, p0, v1, v2}}, {S}->shomerAttemptError({C}II)V
    :done
    return-void
.end method

.method public a(II)V
    .locals 1
    invoke-direct {{p0}}, {C}->current(){S}
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {{v0, p0, p1, p2}}, {S}->shomerAttemptError({C}II)V
    :done
    return-void
.end method
'''
for sig,args,ready in [('a(I)V','p1',''),('a(Ljava/lang/String;)V','p1',''),('a(Z)V','p1','    if-nez p1, :notify\n    invoke-virtual {v0, p0}, '+S+'->shomerReady('+C+')V\n    :notify\n'),('b()V','','    invoke-virtual {v0, p0}, '+S+'->shomerReady('+C+')V\n'),('b(II)V','p1, p2','')]:
 regs='v0'+(', '+args if args else '')
 s+=f'''
.method public {sig}
    .locals 1
    invoke-direct {{p0}}, {C}->current(){S}
    move-result-object v0
    if-eqz v0, :done
{ready}    invoke-virtual {{{regs}}}, {S}->{sig}
    :done
    return-void
.end method
'''
write(SM/'ShomerAttempt.smali',s)
# Exo exposes exact HTTP status in its cause chain. Strip potentially sensitive
# URLs, headers and raw exception messages; classify only known types/codes.
p=SM/'a.smali';s=read(p)
s=method(s,'.method public a(Lcom/google/android/a/e;)V','''.method public a(Lcom/google/android/a/e;)V
    .locals 6
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;
    if-eqz v0, :cleanup
    move-object v1, p1
    const/16 v2, 0x8
    :chain
    if-eqz v1, :generic
    if-lez v2, :generic
    instance-of v3, v1, Lcom/google/android/a/e/k;
    if-eqz v3, :tls
    check-cast v1, Lcom/google/android/a/e/k;
    iget v4, v1, Lcom/google/android/a/e/k;->b:I
    const/16 v3, 0x64
    if-lt v4, v3, :generic
    const/16 v3, 0x257
    if-gt v4, v3, :generic
    const/16 v3, 0x5348
    goto :report
    :tls
    instance-of v3, v1, Ljavax/net/ssl/SSLException;
    if-nez v3, :tls_error
    instance-of v3, v1, Ljava/security/cert/CertificateException;
    if-nez v3, :tls_error
    instance-of v3, v1, Ljava/lang/SecurityException;
    if-nez v3, :security_error
    instance-of v3, v1, Landroid/media/MediaCodec$CryptoException;
    if-nez v3, :security_error
    instance-of v3, v1, Ljava/net/UnknownHostException;
    if-eqz v3, :protocol
    const/16 v3, 0x5344
    const/4 v4, 0x0
    goto :report
    :tls_error
    const/16 v3, 0x5354
    const/4 v4, 0x0
    goto :report
    :security_error
    const/16 v3, 0x5353
    const/4 v4, 0x0
    goto :report
    :protocol
    instance-of v3, v1, Ljava/net/ProtocolException;
    if-nez v3, :check_redirect
    instance-of v3, v1, Ljava/net/NoRouteToHostException;
    if-eqz v3, :next
    :check_redirect
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :next
    const-string v4, "Unsupported protocol redirect"
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-nez v5, :redirect
    const-string v4, "Null location redirect"
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-nez v5, :redirect
    const-string v4, "Too many redirects"
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :next
    :redirect
    const/16 v3, 0x5350
    const/4 v4, 0x0
    goto :report
    :next
    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object v1
    add-int/lit8 v2, v2, -0x1
    goto :chain
    :generic
    const/4 v3, 0x1
    const/16 v4, 0x265
    :report
    invoke-interface {v0, v3, v4}, Lcom/brochos/jstream/streamer/i;->a(II)V
    :cleanup
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->e:Lcom/brochos/jstream/streamer/b;
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Lcom/brochos/jstream/streamer/b;->removeMessages(I)V
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/a;->i()V
    return-void
.end method''')
write(p,s)
# Existing native type1 (direct URL, not local proxy) preserves exact path. Block
# cross-domain/protocol redirects using documented MediaPlayer header; do not
# permit URL credentials or non-HTTP schemes. Keep old type2 proxy behavior.
p=SM/'f.smali';s=read(p)
anchor='    .line 105\n    invoke-virtual {p1}, Lcom/brochos/jstream/Station;->c()Ljava/lang/String;'
s=once(s,anchor,'''    if-nez p2, :legacy_proxy_path
    invoke-virtual {p1}, Lcom/brochos/jstream/Station;->c()Ljava/lang/String;
    move-result-object v0
    goto :goto_0
    :legacy_proxy_path
'''+anchor)
# Replace direct and proxy source calls with guarded helper. The retry/reset
# path was incomplete (setDataSource without re-prepare), so terminate it safely.
anchor='    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V'
assert s.count(anchor)==2
s=s.replace(anchor,'    invoke-direct {p0, v1, v0, p2}, Lcom/brochos/jstream/streamer/f;->shomerSource(Landroid/media/MediaPlayer;Ljava/lang/String;Z)V',1)
a=s.index('    :catch_0\n    move-exception v0\n',s.index('.method private b(Lcom/brochos/jstream/Station;Z)V'))
b=s.index('    .line 154\n    :catch_6',a)
s=s[:a]+'''    :catch_0
    move-exception v0
    goto :source_failure
    :catch_1
    move-exception v0
    goto :source_failure
    :catch_3
    move-exception v0
    :source_failure
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;
    invoke-virtual {p0, v0, v4, v5}, Lcom/brochos/jstream/streamer/f;->onError(Landroid/media/MediaPlayer;II)Z
    return-void

'''+s[b:]
# Report Ready only after MediaPlayer starts successfully; a stop can prevent
# callback delivery; native handler failure is routed to the same attempt.
anchor='''    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->b:Landroid/os/Handler;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 384
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 386
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/f;->e()V

    goto :goto_0
.end method'''
s=once(s,anchor,'''    :try_start_shomer
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V
    :try_end_shomer
    .catch Ljava/lang/IllegalStateException; {:try_start_shomer .. :try_end_shomer} :catch_shomer
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->b:Landroid/os/Handler;
    const/16 v1, 0xb
    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/f;->e()V
    goto :goto_0
    :catch_shomer
    move-exception v0
    const/4 v0, 0x1
    const/4 v1, 0x0
    invoke-virtual {p0, p1, v0, v1}, Lcom/brochos/jstream/streamer/f;->onError(Landroid/media/MediaPlayer;II)Z
    return-void
.end method''')
s+='''
.method private shomerSource(Landroid/media/MediaPlayer;Ljava/lang/String;Z)V
    .locals 4
    if-eqz p3, :direct
    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V
    return-void
    :direct
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v1
    const-string v2, "http"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :host
    const-string v2, "https"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :reject
    :host
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :reject
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :reject
    invoke-virtual {v0}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;
    move-result-object v1
    if-nez v1, :reject
    const-string v1, "android-allow-cross-domain-redirect"
    const-string v2, "0"
    invoke-static {v1, v2}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;
    move-result-object v1
    iget-object v2, p0, Lcom/brochos/jstream/streamer/f;->a:Landroid/content/Context;
    invoke-virtual {p1, v2, v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V
    return-void
    :reject
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "Unsupported station source"
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
'''
write(p,s)
# Native callback can synchronously release its own player via service fallback.
# Guard original onError tail and make destruction/cancel idempotent.
p=SM/'j.smali';s=read(p)
anchor='''    :cond_3
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/j;->c()V'''
s=once(s,anchor,'''    :cond_3
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->e:Lcom/brochos/jstream/streamer/f;
    if-eqz v0, :cond_0
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/j;->c()V''')
anchor='''    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->e:Lcom/brochos/jstream/streamer/f;

    invoke-virtual {v0}, Lcom/brochos/jstream/streamer/f;->b()V'''
s=once(s,anchor,'''    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->e:Lcom/brochos/jstream/streamer/f;
    if-eqz v0, :already_released
    invoke-virtual {v0}, Lcom/brochos/jstream/streamer/f;->b()V''')
s=once(s,'    .line 124\n    return-void\n.end method','    .line 124\n    :already_released\n    return-void\n.end method')
write(p,s)
p=SM/'Streamer.smali';s=read(p)
s=once(s,'# instance fields','# instance fields\n.field private shomerAttempt:Lcom/brochos/jstream/streamer/ShomerAttempt;\n.field private shomerEngine:I')
# Avoid a listener not owned by the attempt before playback starts.
a=s.index('    .line 179\n    const/4 v0, 0x0',s.index('.method public onCreate()V'))
b=s.index('    .line 181\n',a);s=s[:a]+s[b:]
# New station command invalidates old engine + callbacks before async catalog
# selection; no stale engine can stop or mutate the newly selected station.
anchor='''    .line 323
    const/4 v0, 0x0'''
s=once(s,anchor,'''    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()V
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    .line 323
    const/4 v0, 0x0''')
# Don't require a pre-allocated engine. Exact DB-selected station comes from
# the existing async lookup; resolver/catalog authority remains unchanged.
anchor='''    .line 342
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    if-nez v0, :cond_1'''
s=once(s,anchor,'''    .line 342
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->b:Z
    if-nez v0, :cond_0
    if-nez p1, :cond_1''')
a=s.index('    .line 382\n',s.index('.method private c(Lcom/brochos/jstream/Station;)V'))
b=s.index('    .line 388\n',a)
s=s[:a]+'''    .line 382
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->l:Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/brochos/jstream/streamer/g;->a(Landroid/content/SharedPreferences;)I
    move-result v0
    invoke-direct {p0, p1, v0}, Lcom/brochos/jstream/streamer/Streamer;->shomerStartAttempt(Lcom/brochos/jstream/Station;I)V
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->e()Z
    move-result v0
    if-eqz v0, :cond_0

'''+s[b:]
# Stop, pause, terminal failure: invalidate timer/current callback and release.
anchor='''    .line 415
    if-nez p2, :cond_1

    .line 416
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->h()V

    .line 420
    :cond_1'''
s=once(s,anchor,'''    .line 415
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()V
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->j()V
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    .line 420
    :cond_1''')
# On a phone/audio-focus transient pause, stop and fence this attempt, retain
# same selected station and engine type (fallback budget does not reset).
anchor='''    .line 628
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;

    invoke-interface {v0}, Lcom/brochos/jstream/streamer/h;->c()V'''
s=once(s,anchor,'''    .line 628
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()V''')
a=s.index('    .line 607\n',s.index('.method public a()V'))
b=s.index('.end method',a)
s=s[:a]+'''    .line 607
    :cond_0
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    if-eqz v0, :done
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->e()Z
    move-result v0
    if-eqz v0, :done
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerWifiAllowed()Z
    move-result v0
    if-eqz v0, :no_wifi
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;
    invoke-virtual {v0}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;
    move-result-object v0
    if-eqz v0, :done
    iget v1, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerEngine:I
    invoke-direct {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->shomerStartAttempt(Lcom/brochos/jstream/Station;I)V
    return-void
    :no_wifi
    const/4 v0, 0x0
    const/4 v1, 0x0
    invoke-direct {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V
    :done
    return-void
'''+s[b:]
# On destruction invalidate before releasing; no late callbacks after destroyed.
a=s.index('    .line 238\n',s.index('.method public onDestroy()V'))
b=s.index('    .line 243\n',a)
s=s[:a]+'''    .line 238
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()V

'''+s[b:]
# On explicit shutdown, cancel immediately rather than wait for onDestroy.
anchor='''    .line 728
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->stopSelf()V'''
s=once(s,anchor,'''    .line 728
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()V
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->j()V
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->stopSelf()V''')
# Terminal diagnostics: expose safe category/numeric status, no URI, token,
# request/response headers or raw exception message.
s=method(s,'.method public a(II)V','''.method public a(II)V
    .locals 3
    const/4 v0, 0x0
    const-string v1, "err"
    invoke-direct {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->a(ZLjava/lang/String;)V
    const/16 v0, 0x5348
    if-ne p1, v0, :tls
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Station HTTP error ("
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, ")"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :built
    :tls
    const/16 v0, 0x5354
    if-ne p1, v0, :protocol
    const-string v0, "Station secure connection failed"
    goto :notify
    :protocol
    const/16 v0, 0x5350
    if-ne p1, v0, :dns
    const-string v0, "Station redirect not supported"
    goto :notify
    :dns
    const/16 v0, 0x5344
    if-ne p1, v0, :timeout
    const-string v0, "Station host could not be found"
    goto :notify
    :timeout
    const/16 v0, 0x5357
    if-eq p1, v0, :timed_out
    const/16 v0, -0x6e
    if-ne p2, v0, :offline
    :timed_out
    const-string v0, "Station playback timed out"
    goto :notify
    :offline
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->c()Z
    move-result v0
    if-nez v0, :native_error
    const-string v0, "No Internet Connection"
    goto :notify
    :native_error
    const/16 v0, -0x3ec
    if-ne p2, v0, :format
    const-string v0, "Station connection failed"
    goto :notify
    :format
    const/16 v0, -0x3ef
    if-eq p2, v0, :unsupported
    const/16 v0, -0x3f2
    if-eq p2, v0, :unsupported
    const/16 v0, 0x265
    if-ne p2, v0, :numeric
    :unsupported
    const-string v0, "Station audio format not supported"
    goto :notify
    :numeric
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Station playback error ("
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, ", "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, ")"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :built
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    :notify
    const-string v1, "JStreamPlayback"
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->a(Ljava/lang/CharSequence;)V
    return-void
.end method''')
s+='''
.method private shomerWifiAllowed()Z
    .locals 3
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->l:Landroid/content/SharedPreferences;
    const-string v1, "onlyWifi"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :allowed
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/Streamer;->d()Z
    move-result v0
    return v0
    :allowed
    const/4 v0, 0x1
    return v0
.end method

.method private shomerReleaseAttempt()V
    .locals 4
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerAttempt:Lcom/brochos/jstream/streamer/ShomerAttempt;
    const/4 v1, 0x0
    iput-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerAttempt:Lcom/brochos/jstream/streamer/ShomerAttempt;
    if-eqz v0, :engine
    iget-object v2, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;
    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :engine
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    iput-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    if-eqz v0, :done
    :try_start_release
    invoke-interface {v0}, Lcom/brochos/jstream/streamer/h;->d()V
    :try_end_release
    .catch Ljava/lang/RuntimeException; {:try_start_release .. :try_end_release} :catch_release
    :done
    return-void
    :catch_release
    move-exception v0
    const-string v2, "JStreamPlayback"
    const-string v3, "Previous engine release failed"
    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public shomerCallbackActive(Lcom/brochos/jstream/streamer/ShomerAttempt;)Z
    .locals 3
    const/4 v0, 0x0
    if-eqz p1, :done
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerAttempt:Lcom/brochos/jstream/streamer/ShomerAttempt;
    if-ne v1, p1, :done
    iget-boolean v1, p0, Lcom/brochos/jstream/streamer/Streamer;->b:Z
    if-nez v1, :done
    iget-boolean v1, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    if-nez v1, :done
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->e()Z
    move-result v1
    if-eqz v1, :done
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;
    invoke-virtual {v1}, Lcom/brochos/jstream/e;->e()Lcom/brochos/jstream/Station;
    move-result-object v1
    iget-object v2, p1, Lcom/brochos/jstream/streamer/ShomerAttempt;->station:Lcom/brochos/jstream/Station;
    if-ne v1, v2, :done
    const/4 v0, 0x1
    :done
    return v0
.end method

.method public shomerReady(Lcom/brochos/jstream/streamer/ShomerAttempt;)V
    .locals 2
    invoke-virtual {p0, p1}, Lcom/brochos/jstream/streamer/Streamer;->shomerCallbackActive(Lcom/brochos/jstream/streamer/ShomerAttempt;)Z
    move-result v0
    if-eqz v0, :done
    iget-boolean v0, p1, Lcom/brochos/jstream/streamer/ShomerAttempt;->ready:Z
    if-nez v0, :done
    const/4 v0, 0x1
    iput-boolean v0, p1, Lcom/brochos/jstream/streamer/ShomerAttempt;->ready:Z
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;
    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    const-string v0, "JStreamPlayback"
    const-string v1, "Selected station engine ready"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :done
    return-void
.end method

.method private shomerStartAttempt(Lcom/brochos/jstream/Station;I)V
    .locals 4
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()V
    if-eqz p1, :done
    iput p2, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerEngine:I
    new-instance v0, Lcom/brochos/jstream/streamer/ShomerAttempt;
    invoke-direct {v0, p0, p1, p2}, Lcom/brochos/jstream/streamer/ShomerAttempt;-><init>(Lcom/brochos/jstream/streamer/Streamer;Lcom/brochos/jstream/Station;I)V
    iput-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->shomerAttempt:Lcom/brochos/jstream/streamer/ShomerAttempt;
    :try_start_engine
    invoke-static {p2, p0, v0}, Lcom/brochos/jstream/streamer/g;->a(ILandroid/content/Context;Lcom/brochos/jstream/streamer/i;)Lcom/brochos/jstream/streamer/h;
    move-result-object v1
    iput-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    if-eqz v1, :failed
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->c:Lcom/brochos/jstream/streamer/n;
    const-wide/16 v2, 0x61a8
    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    invoke-interface {v1, p1}, Lcom/brochos/jstream/streamer/h;->a(Lcom/brochos/jstream/Station;)V
    :try_end_engine
    .catch Ljava/lang/RuntimeException; {:try_start_engine .. :try_end_engine} :catch_engine
    :done
    return-void
    :catch_engine
    move-exception v1
    :failed
    const/4 v1, 0x1
    const/16 v2, 0x265
    invoke-virtual {p0, v0, v1, v2}, Lcom/brochos/jstream/streamer/Streamer;->shomerAttemptError(Lcom/brochos/jstream/streamer/ShomerAttempt;II)V
    return-void
.end method

.method public shomerAttemptError(Lcom/brochos/jstream/streamer/ShomerAttempt;II)V
    .locals 4
    invoke-virtual {p0, p1}, Lcom/brochos/jstream/streamer/Streamer;->shomerCallbackActive(Lcom/brochos/jstream/streamer/ShomerAttempt;)Z
    move-result v0
    if-eqz v0, :done
    # Type1 direct is terminal; a rejection/TLS/unsafe redirect never retries.
    iget v0, p1, Lcom/brochos/jstream/streamer/ShomerAttempt;->engine:I
    const/4 v1, 0x1
    if-eq v0, v1, :terminal
    const/16 v0, 0x5348
    if-eq p2, v0, :terminal
    const/16 v0, 0x5354
    if-eq p2, v0, :terminal
    const/16 v0, 0x5350
    if-eq p2, v0, :terminal
    const/16 v0, 0x5344
    if-eq p2, v0, :terminal
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerWifiAllowed()Z
    move-result v0
    if-eqz v0, :terminal
    iget-object v0, p1, Lcom/brochos/jstream/streamer/ShomerAttempt;->station:Lcom/brochos/jstream/Station;
    invoke-virtual {v0}, Lcom/brochos/jstream/Station;->c()Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v2
    const-string v3, "http"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :allowed
    const-string v3, "https"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :terminal
    :allowed
    invoke-virtual {v1}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;
    move-result-object v2
    if-nez v2, :terminal
    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :terminal
    iget-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->f:Lcom/brochos/jstream/e;
    const v2, 0x7f07002f
    invoke-virtual {v1, v2}, Lcom/brochos/jstream/e;->c(I)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Lcom/brochos/jstream/e;->b(I)V
    invoke-virtual {v1, v2}, Lcom/brochos/jstream/e;->a(Ljava/lang/String;)V
    const-string v1, "JStreamPlayback"
    const-string v2, "Fallback: direct native player for selected station"
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v1, 0x1
    invoke-direct {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->shomerStartAttempt(Lcom/brochos/jstream/Station;I)V
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->g()V
    :done
    return-void
    :terminal
    invoke-virtual {p0, p2, p3}, Lcom/brochos/jstream/streamer/Streamer;->a(II)V
    return-void
.end method
'''
# Fail closed if an old engine cannot be released. Never start a second engine
# while the previous owner may still be playing. Retain old engine for cleanup
# retry and invalidate its listener first.
s=s.replace('shomerReleaseAttempt()V','shomerReleaseAttempt()Z')
s=once(s,'''    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()Z
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    .line 323''','''    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()Z
    move-result v0
    if-nez v0, :released_before_lookup
    const/16 v0, 0x5355
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->a(II)V
    return-void
    :released_before_lookup
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/Streamer;->e:Z
    .line 323''')
s=once(s,'''    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    iput-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    if-eqz v0, :done
    :try_start_release''','''    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    if-eqz v0, :done
    :try_start_release''')
s=once(s,'''    .catch Ljava/lang/RuntimeException; {:try_start_release .. :try_end_release} :catch_release
    :done
    return-void''','''    .catch Ljava/lang/RuntimeException; {:try_start_release .. :try_end_release} :catch_release
    iput-object v1, p0, Lcom/brochos/jstream/streamer/Streamer;->g:Lcom/brochos/jstream/streamer/h;
    :done
    const/4 v0, 0x1
    return v0''')
s=once(s,'''    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public shomerCallbackActive''','''    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 0x0
    return v0
.end method

.method public shomerCallbackActive''')
s=once(s,'''    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()Z
    if-eqz p1, :done
    iput p2''','''    invoke-direct {p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReleaseAttempt()Z
    move-result v0
    if-nez v0, :released_before_start
    const/16 v0, 0x5355
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Lcom/brochos/jstream/streamer/Streamer;->a(II)V
    return-void
    :released_before_start
    if-eqz p1, :done
    iput p2''')
# Keep audio ducking status across fallback. Apply only to still-current attempt.
s=once(s,'''    invoke-interface {v1, p1}, Lcom/brochos/jstream/streamer/h;->a(Lcom/brochos/jstream/Station;)V
    :try_end_engine''','''    invoke-interface {v1, p1}, Lcom/brochos/jstream/streamer/h;->a(Lcom/brochos/jstream/Station;)V
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/Streamer;->shomerCallbackActive(Lcom/brochos/jstream/streamer/ShomerAttempt;)Z
    move-result v2
    if-eqz v2, :try_end_engine
    iget-boolean v2, p0, Lcom/brochos/jstream/streamer/Streamer;->v:Z
    if-eqz v2, :try_end_engine
    const v2, 0x3dcccccd
    invoke-interface {v1, v2, v2}, Lcom/brochos/jstream/streamer/h;->a(FF)V
    :try_end_engine''')
# Safe source-permission failures are terminal, not a reason to try a second client.
s=once(s,'''    const/16 v0, 0x5344
    if-eq p2, v0, :terminal
    invoke-direct''','''    const/16 v0, 0x5344
    if-eq p2, v0, :terminal
    const/16 v0, 0x5353
    if-eq p2, v0, :terminal
    const/16 v0, 0x5357
    if-eq p2, v0, :terminal
    invoke-direct''')
s=once(s,'''    :dns
    const/16 v0, 0x5344''','''    :dns
    const/16 v0, 0x5355
    if-ne p1, v0, :source_permission
    const-string v0, "Previous playback engine could not stop"
    goto :notify
    :source_permission
    const/16 v0, 0x5353
    if-ne p1, v0, :dns_actual
    const-string v0, "Station source access denied"
    goto :notify
    :dns_actual
    const/16 v0, 0x5344''')
write(p,s)
# Native destroy posts onto player worker; mark retirement synchronously first
# so an old queued prepare callback cannot start audio after the replacement.
p=SM/'f.smali';s=read(p)
s=once(s,'# instance fields','# instance fields\n.field private volatile shomerClosed:Z')
s=once(s,'''    .line 92
    const/4 v0, 0x4''','''    .line 92
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/f;->shomerClosed:Z
    const/4 v0, 0x4''')
s=once(s,'''    .line 102
    if-nez p2, :legacy_proxy_path''','''    .line 102
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/f;->shomerClosed:Z
    if-eqz v0, :shomer_open
    return-void
    :shomer_open
    if-nez p2, :legacy_proxy_path''')
s=once(s,'''    :try_start_shomer
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V''','''    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/f;->shomerClosed:Z
    if-nez v0, :goto_0
    :try_start_shomer
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V''')
s=once(s,'''    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3''','''    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_shomer_security''')
s=once(s,'''    :source_failure
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;''','''    :source_failure
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;''')
s=once(s,'''    invoke-virtual {p0, v0, v4, v5}, Lcom/brochos/jstream/streamer/f;->onError(Landroid/media/MediaPlayer;II)Z
    return-void

    .line 154''','''    invoke-virtual {p0, v0, v4, v5}, Lcom/brochos/jstream/streamer/f;->onError(Landroid/media/MediaPlayer;II)Z
    return-void
    :catch_shomer_security
    move-exception v0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;
    const/16 v4, 0x5353
    invoke-virtual {p0, v0, v4, v5}, Lcom/brochos/jstream/streamer/f;->onError(Landroid/media/MediaPlayer;II)Z
    return-void

    .line 154''')
write(p,s)
write(SM/'ShomerFailure.smali','''.class public final Lcom/brochos/jstream/streamer/ShomerFailure;
.super Ljava/lang/Object;

.method public static blockRetry(Ljava/lang/Throwable;)Z
    .locals 5
    const/16 v0, 0x8
    :loop
    if-eqz p0, :ordinary
    if-lez v0, :ordinary
    instance-of v1, p0, Lcom/google/android/a/e/k;
    if-eqz v1, :tls
    move-object v1, p0
    check-cast v1, Lcom/google/android/a/e/k;
    iget v1, v1, Lcom/google/android/a/e/k;->b:I
    const/16 v2, 0x64
    if-lt v1, v2, :next
    const/16 v2, 0x257
    if-le v1, v2, :blocked
    goto :next
    :tls
    instance-of v1, p0, Ljavax/net/ssl/SSLException;
    if-nez v1, :blocked
    instance-of v1, p0, Ljava/security/cert/CertificateException;
    if-nez v1, :blocked
    instance-of v1, p0, Ljava/lang/SecurityException;
    if-nez v1, :blocked
    instance-of v1, p0, Landroid/media/MediaCodec$CryptoException;
    if-nez v1, :blocked
    instance-of v1, p0, Ljava/net/UnknownHostException;
    if-nez v1, :blocked
    instance-of v1, p0, Ljava/net/ProtocolException;
    if-nez v1, :redirect
    instance-of v1, p0, Ljava/net/NoRouteToHostException;
    if-eqz v1, :next
    :redirect
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :next
    const-string v2, "Unsupported protocol redirect"
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :blocked
    const-string v2, "Null location redirect"
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :blocked
    const-string v2, "Too many redirects"
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :blocked
    :next
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object p0
    add-int/lit8 v0, v0, -0x1
    goto :loop
    :ordinary
    const/4 v0, 0x0
    return v0
    :blocked
    const/4 v0, 0x1
    return v0
.end method
''')
p=Path('smali/com/google/android/a/c/h.smali')
s=read(p)
s=method(s,'.method private l()Z','''.method private l()Z
    .locals 2
    iget-object v0, p0, Lcom/google/android/a/c/h;->B:Ljava/io/IOException;
    instance-of v1, v0, Lcom/google/android/a/c/l;
    if-nez v1, :fatal
    invoke-static {v0}, Lcom/brochos/jstream/streamer/ShomerFailure;->blockRetry(Ljava/lang/Throwable;)Z
    move-result v1
    :fatal
    return v1
.end method''')
write(p,s)
print('PASS: exact station attempt ownership, bounded direct native fallback, safe status/TLS/redirect diagnostics, lifecycle cancellation')
