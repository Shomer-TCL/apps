"""Keep station selection bounded independently of network metadata refresh."""
from pathlib import Path
R=Path('mod/smali/com/brochos/jstream')
S='Lcom/brochos/jstream/streamer/Streamer;'
L='Lcom/brochos/jstream/streamer/ShomerLookup;'
T='Lcom/brochos/jstream/Station;'
def once(s,a,b):
    assert s.count(a)==1,(a,s.count(a))
    return s.replace(a,b)
def method(s,sig,body):
    a=s.index(sig);b=s.index('.end method',a)+len('.end method')
    return s[:a]+body+s[b:]
p=R/'streamer/Streamer.smali'
s=p.read_text()
s=once(s,'.field private shomerAttempt:',f'.field private shomerLookup:{L}\n.field private shomerAttempt:')
s=method(s,'.method private c(Ljava/lang/String;)V',f'''.method private c(Ljava/lang/String;)V
    .locals 5
    invoke-direct {{p0}}, {S}->j()V
    new-instance v0, {L}
    invoke-direct {{v0,p0}}, {L}-><init>({S})V
    iput-object v0,p0,{S}->shomerLookup:{L}
    if-eqz p1, :missing
    new-instance v1, Lcom/brochos/jstream/a/b;
    iget-object v2,p0,{S}->q:Lcom/brochos/jstream/b;
    invoke-direct {{v1,v0,v2}},Lcom/brochos/jstream/a/b;-><init>(Lcom/brochos/jstream/a/c;Lcom/brochos/jstream/b;)V
    iput-object v1,p0,{S}->a:Lcom/brochos/jstream/a/b;
    iget-object v2,p0,{S}->c:Lcom/brochos/jstream/streamer/n;
    const-wide/16 v3,0x2710
    invoke-virtual {{v2,v0,v3,v4}},Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    const/4 v2,0x1
    new-array v2,v2,[Ljava/lang/String;
    const/4 v3,0x0
    aput-object p1,v2,v3
    # The default serial executor can sit behind catalog/song HTTP tasks.
    sget-object v3,Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;
    :try_start
    invoke-virtual {{v1,v3,v2}},Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end
    .catch Ljava/lang/RuntimeException; {{:try_start .. :try_end}} :rejected
    return-void
    :rejected
    move-exception v1
    :missing
    const/4 v1,0x0
    invoke-virtual {{p0,v0,v1}},{S}->shomerLookupResult({L}{T})V
    return-void
.end method''')
# Remove lookup deadline before cancel and detach callback, including Stop,
# destroy and any replacement. Existing async task cancellation is retained.
s=once(s,'''    .line 656
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->a:Lcom/brochos/jstream/a/b;''',f'''    iget-object v0,p0,{S}->shomerLookup:{L}
    iput-object v2,p0,{S}->shomerLookup:{L}
    if-eqz v0,:lookup_done
    iget-object v1,p0,{S}->c:Lcom/brochos/jstream/streamer/n;
    invoke-virtual {{v1,v0}},Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :lookup_done
    .line 656
    iget-object v0, p0, Lcom/brochos/jstream/streamer/Streamer;->a:Lcom/brochos/jstream/a/b;''')
# Distinct visible error, no raw URLs or sensitive values.
s=once(s,'''    :timeout
    const/16 v0, 0x5357''','''    :timeout
    const/16 v0, 0x534c
    if-ne p1,v0,:lookup_timeout
    const-string v0,"Station unavailable in the current catalog"
    goto :notify
    :lookup_timeout
    const/16 v0,0x5356
    if-ne p1,v0,:engine_timeout
    const-string v0,"Station selection timed out"
    goto :notify
    :engine_timeout
    const/16 v0, 0x5357''')
s+=f'''
.method private shomerLookupActive({L})Z
    .locals 2
    const/4 v0,0x0
    if-eqz p1,:done
    iget-object v1,p0,{S}->shomerLookup:{L}
    if-ne p1,v1,:done
    iget-boolean v1,p0,{S}->b:Z
    if-nez v1,:done
    invoke-direct {{p0}},{S}->e()Z
    move-result v0
    :done
    return v0
.end method

.method public shomerLookupResult({L}{T})V
    .locals 2
    invoke-direct {{p0,p1}},{S}->shomerLookupActive({L})Z
    move-result v0
    if-eqz v0,:done
    invoke-direct {{p0}},{S}->j()V
    if-eqz p2,:missing
    invoke-direct {{p0,p2}},{S}->c({T})V
    return-void
    :missing
    const/16 v0,0x534c
    const/4 v1,0x0
    invoke-virtual {{p0,v0,v1}},{S}->a(II)V
    :done
    return-void
.end method

.method public shomerLookupTimedOut({L})V
    .locals 2
    invoke-direct {{p0,p1}},{S}->shomerLookupActive({L})Z
    move-result v0
    if-eqz v0,:done
    invoke-direct {{p0}},{S}->j()V
    const/16 v0,0x5356
    const/4 v1,0x0
    invoke-virtual {{p0,v0,v1}},{S}->a(II)V
    :done
    return-void
.end method
'''
p.write_text(s)
(R/'streamer/ShomerLookup.smali').write_text(f'''.class public final {L}
.super Ljava/lang/Object;
.implements Lcom/brochos/jstream/a/c;
.implements Ljava/lang/Runnable;
.field private final owner:Ljava/lang/ref/WeakReference;

.method public constructor <init>({S})V
    .locals 1
    invoke-direct {{p0}},Ljava/lang/Object;-><init>()V
    new-instance v0,Ljava/lang/ref/WeakReference;
    invoke-direct {{v0,p1}},Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0,p0,{L}->owner:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method private owner(){S}
    .locals 1
    iget-object v0,p0,{L}->owner:Ljava/lang/ref/WeakReference;
    invoke-virtual {{v0}},Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0,{S}
    return-object v0
.end method

.method public a(Ljava/lang/Object;)V
    .locals 1
    invoke-direct {{p0}},{L}->owner(){S}
    move-result-object v0
    if-eqz v0,:done
    check-cast p1,{T}
    invoke-virtual {{v0,p0,p1}},{S}->shomerLookupResult({L}{T})V
    :done
    return-void
.end method

.method public run()V
    .locals 1
    invoke-direct {{p0}},{L}->owner(){S}
    move-result-object v0
    if-eqz v0,:done
    invoke-virtual {{v0,p0}},{S}->shomerLookupTimedOut({L})V
    :done
    return-void
.end method
''')
p=R/'a/b.smali';s=p.read_text()
s=once(s,'''    if-eqz p1, :cond_0

    .line 53''','''    # Null means no matching current station; ownership handles delivery.
    .line 53''')
s=once(s,'''    invoke-virtual {p0, p1}, Lcom/brochos/jstream/a/b;->a([Ljava/lang/String;)Lcom/brochos/jstream/Station;

    move-result-object v0

    return-object v0''','''    :try_lookup
    invoke-virtual {p0,p1},Lcom/brochos/jstream/a/b;->a([Ljava/lang/String;)Lcom/brochos/jstream/Station;
    move-result-object v0
    :try_lookup_end
    .catch Landroid/database/SQLException; {:try_lookup .. :try_lookup_end} :db_failure
    return-object v0
    :db_failure
    move-exception v0
    const/4 v0,0x0
    return-object v0''')
p.write_text(s)
