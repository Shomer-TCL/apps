"""Source-only guards for the exact-station fallback transformation."""
import re,sys
from pathlib import Path
r=Path(sys.argv[1])/'mod'/'smali/com/brochos/jstream/streamer'
rd=lambda name:(r/name).read_text()
def meth(content,signature):
    return content.split(signature,1)[1].split('.end method',1)[0]
s=rd('Streamer.smali');a=rd('ShomerAttempt.smali');exo=rd('a.smali');native=rd('f.smali');j=rd('j.smali')
start=meth(s,'.method private shomerStartAttempt(Lcom/brochos/jstream/Station;I)V')
release=meth(s,'.method private shomerReleaseAttempt()Z')
active=meth(s,'.method public shomerCallbackActive(Lcom/brochos/jstream/streamer/ShomerAttempt;)Z')
error=meth(s,'.method public shomerAttemptError(Lcom/brochos/jstream/streamer/ShomerAttempt;II)V')
assert '->shomerReleaseAttempt()Z' in start and 'if-nez v0, :released_before_start' in start
assert start.index('->shomerReleaseAttempt()Z')<start.index('-><init>(Lcom/brochos/jstream/streamer/Streamer;Lcom/brochos/jstream/Station;I)V')
assert '0x61a8' in start and 'postDelayed(Ljava/lang/Runnable;J)' in start
assert release.index('->shomerAttempt:Lcom/brochos/jstream/streamer/ShomerAttempt;')<release.index('->d()V')
assert 'removeCallbacks(Ljava/lang/Runnable;)' in release
assert 'if-ne v1, p1, :done' in active and 'if-ne v1, v2, :done' in active
assert '->station:Lcom/brochos/jstream/Station;' in active and '->e()Z' in active
assert '->e:Z' in active and '->b:Z' in active
for method in ['a(I)V','a(II)V','a(Ljava/lang/String;)V','a(Z)V','b()V','b(II)V','run()V']:
    assert '->current()Lcom/brochos/jstream/streamer/Streamer;' in meth(a,'.method public '+method)
assert '->ready:Z' in a and 'shomerReady' in a
assert 'if-eq v0, v1, :terminal' in error
for x in ('0x5348','0x5354','0x5350','0x5344','0x5353','0x5357','shomerWifiAllowed','getUserInfo','getHost','http','https'):
    assert x in error,x
assert 'const/4 v1, 0x1\n    invoke-direct {p0, v0, v1}' in error
assert 'SharedPreferences$Editor' not in s and 'useNative' not in s
assert 'Lcom/google/android/a/e/k;->b:I' in exo and 'SSLException;' in exo and 'CertificateException;' in exo
assert 'Unsupported protocol redirect' in exo and 'Null location redirect' in exo
blocking=rd('ShomerFailure.smali')
for needle in ('Lcom/google/android/a/e/k;->b:I','SSLException','CertificateException','SecurityException','CryptoException','Unsupported protocol redirect'):
    assert needle in blocking
extractor=Path(sys.argv[1])/'mod/smali/com/google/android/a/c/h.smali'
assert 'ShomerFailure;->blockRetry(Ljava/lang/Throwable;)Z' in extractor.read_text()
assert 'CryptoException;' in exo and 'SecurityException;' in exo

assert 'android-allow-cross-domain-redirect' in native and 'Collections;->singletonMap' in native
assert 'setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V' in native
assert 'if-nez p2, :legacy_proxy_path' in native and 'shomerClosed:Z' in native
assert 'onPrepared(Landroid/media/MediaPlayer;)V' in native
mp=meth(native,'.method public onPrepared(Landroid/media/MediaPlayer;)V')
assert mp.index('->start()V')<mp.index('->sendEmptyMessage(I)Z')
assert 'if-eqz v0, :already_released' in j
# Every native candidate callback is fenced and old engine release remains idempotent.
for m in ('b(Ljava/lang/String;)V','a(ZLjava/lang/String;)V','onDestroy()V'):
    sig=('.method public ' if m.startswith('on') else '.method private ')+m
    assert '->shomerReleaseAttempt()Z' in meth(s,sig)
print('PASS: source exact playback attempt ownership, bounded fallback, safe errors, unchanged preference and strict native source')
