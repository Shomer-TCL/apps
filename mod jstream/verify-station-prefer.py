"""Static guards for exact-ID first engine and pre-body document rejection."""
from pathlib import Path
import sys
r=Path(sys.argv[1])/'mod'/'smali'
sm=r/'com/brochos/jstream/streamer'
def method(p,sig):return p.read_text().split(sig,1)[1].split('.end method',1)[0]
sel=method(sm/'ShomerFailure.smali','.method public static initialEngine(Lcom/brochos/jstream/Station;I)I')
assert 'const/4 v0, 0x3' in sel and 'if-ne p1, v0, :unchanged' in sel
assert sel.count('Ljava/lang/String;->equals(Ljava/lang/Object;)Z')==2
assert 'const-string v1, "hdb"' in sel and 'const-string v1, "rkhmusic"' in sel
assert 'const/4 v0, 0x1' in sel and 'return p1' in sel
mime=method(sm/'ShomerFailure.smali','.method public static isDocumentMime(Ljava/lang/String;)Z')
for x in ['text/html','application/xhtml+xml','application/xml','text/xml','application/json','text/json','+xml','+json','Locale;->US','indexOf(I)I']:
    assert x in mime,x
assert 'audio/' not in mime and 'mpegurl' not in mime
guard=method(sm/'ShomerFailure.smali','.method public static blockRetry(Ljava/lang/Throwable;)Z')
assert 'Lcom/google/android/a/e/j;' in guard
err=method(sm/'Streamer.smali','.method public shomerAttemptError(Lcom/brochos/jstream/streamer/ShomerAttempt;II)V')
assert '0x534d' in err and 'if-eq p2, v0, :terminal' in err
start=method(sm/'Streamer.smali','.method private c(Lcom/brochos/jstream/Station;)V')
assert start.index('->a(Landroid/content/SharedPreferences;)I')<start.index('->initialEngine')<start.index('->shomerStartAttempt')
exo=(r/'com/google/android/a/e/f.smali').read_text()
assert exo.index('->isDocumentMime')<exo.index('if-nez v6, :shomer_document')<exo.index(':shomer_document\n')
assert 'Lcom/google/android/a/e/j;-><init>(Ljava/lang/String;Lcom/google/android/a/e/d;)V' in exo
native=(r/'com/brochos/jstream/e/b.smali').read_text()
assert native.index('->isDocumentMime')<native.index('\n    :shomer_abort\n')<native.index('\n    :shomer_audio\n')
assert '0x534d' in native and '0x5348' in native and 'HttpGet;->abort()V' in native
assert 'Handler;->obtainMessage(III)Landroid/os/Message;' in native
assert 'Lcom/google/android/a/e/j;' in (sm/'a.smali').read_text()
print('PASS: exact two preferred default station IDs, native direct terminal, typed document MIME guard on both legacy transports')
