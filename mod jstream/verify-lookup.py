"""Source guard exact attempt-owned lookup deadline and missing row delivery."""
from pathlib import Path
import sys
r=Path(sys.argv[1])/'smali/com/brochos/jstream'
s=(r/'streamer/Streamer.smali').read_text()
l=(r/'streamer/ShomerLookup.smali').read_text()
a=(r/'a/b.smali').read_text()
def section(t,sig):
    i=t.index(sig)
    return t[i:t.index('.end method',i)]
start=section(s,'.method private c(Ljava/lang/String;)V')
assert 'ShomerLookup;-><init>' in start and '0x2710' in start
assert 'postDelayed(Ljava/lang/Runnable;J)' in start
assert 'THREAD_POOL_EXECUTOR' in start and 'executeOnExecutor' in start
assert '->execute([Ljava/lang/Object;)' not in start
cancel=section(s,'.method private j()V')
assert cancel.index('->shomerLookup:Lcom/brochos/jstream/streamer/ShomerLookup;')<cancel.index('->removeCallbacks(')<cancel.index('->cancel(Z)')
active=section(s,'.method private shomerLookupActive(')
assert 'if-ne p1,v1' in active and '->b:Z' in active and '->e()Z' in active
result=section(s,'.method public shomerLookupResult(')
assert result.index('->shomerLookupActive')<result.index('->j()V')<result.index('->c(Lcom/brochos/jstream/Station;)')
assert '0x534c' in result and '->a(II)V' in result
timed=section(s,'.method public shomerLookupTimedOut(')
assert timed.index('->shomerLookupActive')<timed.index('->j()V')<timed.index('->a(II)V')
assert '0x5356' in timed
callback=section(a,'.method protected a(Lcom/brochos/jstream/Station;)V')
assert 'if-eqz p1' not in callback and '->a(Ljava/lang/Object;)V' in callback
assert '.catch Landroid/database/SQLException;' in a
assert '->shomerLookupResult(' in l and '->shomerLookupTimedOut(' in l
assert 'WeakReference' in l and '"Station unavailable in the current catalog"' in s and '"Station selection timed out"' in s
print('PASS: station selection uses bounded generation-owned lookup, missing row/DB errors terminal, no global serial network wait.')
