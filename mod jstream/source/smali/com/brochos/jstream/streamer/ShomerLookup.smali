.class public final Lcom/brochos/jstream/streamer/ShomerLookup;
.super Ljava/lang/Object;
.implements Lcom/brochos/jstream/a/c;
.implements Ljava/lang/Runnable;
.field private final owner:Ljava/lang/ref/WeakReference;

.method public constructor <init>(Lcom/brochos/jstream/streamer/Streamer;)V
    .locals 1
    invoke-direct {p0},Ljava/lang/Object;-><init>()V
    new-instance v0,Ljava/lang/ref/WeakReference;
    invoke-direct {v0,p1},Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0,p0,Lcom/brochos/jstream/streamer/ShomerLookup;->owner:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method private owner()Lcom/brochos/jstream/streamer/Streamer;
    .locals 1
    iget-object v0,p0,Lcom/brochos/jstream/streamer/ShomerLookup;->owner:Ljava/lang/ref/WeakReference;
    invoke-virtual {v0},Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0,Lcom/brochos/jstream/streamer/Streamer;
    return-object v0
.end method

.method public a(Ljava/lang/Object;)V
    .locals 1
    invoke-direct {p0},Lcom/brochos/jstream/streamer/ShomerLookup;->owner()Lcom/brochos/jstream/streamer/Streamer;
    move-result-object v0
    if-eqz v0,:done
    check-cast p1,Lcom/brochos/jstream/Station;
    invoke-virtual {v0,p0,p1},Lcom/brochos/jstream/streamer/Streamer;->shomerLookupResult(Lcom/brochos/jstream/streamer/ShomerLookup;Lcom/brochos/jstream/Station;)V
    :done
    return-void
.end method

.method public run()V
    .locals 1
    invoke-direct {p0},Lcom/brochos/jstream/streamer/ShomerLookup;->owner()Lcom/brochos/jstream/streamer/Streamer;
    move-result-object v0
    if-eqz v0,:done
    invoke-virtual {v0,p0},Lcom/brochos/jstream/streamer/Streamer;->shomerLookupTimedOut(Lcom/brochos/jstream/streamer/ShomerLookup;)V
    :done
    return-void
.end method
