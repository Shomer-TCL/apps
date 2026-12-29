.class public final Lcom/brochos/jstream/streamer/ShomerAttempt;
.super Ljava/lang/Object;
.implements Lcom/brochos/jstream/streamer/i;
.implements Ljava/lang/Runnable;
.field private final owner:Ljava/lang/ref/WeakReference;
.field public final station:Lcom/brochos/jstream/Station;
.field public final engine:I
.field public ready:Z

.method public constructor <init>(Lcom/brochos/jstream/streamer/Streamer;Lcom/brochos/jstream/Station;I)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/brochos/jstream/streamer/ShomerAttempt;->owner:Ljava/lang/ref/WeakReference;
    iput-object p2, p0, Lcom/brochos/jstream/streamer/ShomerAttempt;->station:Lcom/brochos/jstream/Station;
    iput p3, p0, Lcom/brochos/jstream/streamer/ShomerAttempt;->engine:I
    return-void
.end method

.method private current()Lcom/brochos/jstream/streamer/Streamer;
    .locals 2
    iget-object v0, p0, Lcom/brochos/jstream/streamer/ShomerAttempt;->owner:Ljava/lang/ref/WeakReference;
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/brochos/jstream/streamer/Streamer;
    if-eqz v0, :stale
    invoke-virtual {v0, p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerCallbackActive(Lcom/brochos/jstream/streamer/ShomerAttempt;)Z
    move-result v1
    if-eqz v1, :stale
    return-object v0
    :stale
    const/4 v0, 0x0
    return-object v0
.end method

.method public run()V
    .locals 3
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/ShomerAttempt;->ready:Z
    if-nez v0, :done
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/ShomerAttempt;->current()Lcom/brochos/jstream/streamer/Streamer;
    move-result-object v0
    if-eqz v0, :done
    const/16 v1, 0x5357
    const/4 v2, 0x0
    invoke-virtual {v0, p0, v1, v2}, Lcom/brochos/jstream/streamer/Streamer;->shomerAttemptError(Lcom/brochos/jstream/streamer/ShomerAttempt;II)V
    :done
    return-void
.end method

.method public a(II)V
    .locals 1
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/ShomerAttempt;->current()Lcom/brochos/jstream/streamer/Streamer;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0, p0, p1, p2}, Lcom/brochos/jstream/streamer/Streamer;->shomerAttemptError(Lcom/brochos/jstream/streamer/ShomerAttempt;II)V
    :done
    return-void
.end method

.method public a(I)V
    .locals 1
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/ShomerAttempt;->current()Lcom/brochos/jstream/streamer/Streamer;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0, p1}, Lcom/brochos/jstream/streamer/Streamer;->a(I)V
    :done
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 1
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/ShomerAttempt;->current()Lcom/brochos/jstream/streamer/Streamer;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0, p1}, Lcom/brochos/jstream/streamer/Streamer;->a(Ljava/lang/String;)V
    :done
    return-void
.end method

.method public a(Z)V
    .locals 1
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/ShomerAttempt;->current()Lcom/brochos/jstream/streamer/Streamer;
    move-result-object v0
    if-eqz v0, :done
    if-nez p1, :notify
    invoke-virtual {v0, p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReady(Lcom/brochos/jstream/streamer/ShomerAttempt;)V
    :notify
    invoke-virtual {v0, p1}, Lcom/brochos/jstream/streamer/Streamer;->a(Z)V
    :done
    return-void
.end method

.method public b()V
    .locals 1
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/ShomerAttempt;->current()Lcom/brochos/jstream/streamer/Streamer;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0, p0}, Lcom/brochos/jstream/streamer/Streamer;->shomerReady(Lcom/brochos/jstream/streamer/ShomerAttempt;)V
    invoke-virtual {v0}, Lcom/brochos/jstream/streamer/Streamer;->b()V
    :done
    return-void
.end method

.method public b(II)V
    .locals 1
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/ShomerAttempt;->current()Lcom/brochos/jstream/streamer/Streamer;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0, p1, p2}, Lcom/brochos/jstream/streamer/Streamer;->b(II)V
    :done
    return-void
.end method
