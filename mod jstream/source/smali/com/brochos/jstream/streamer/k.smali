.class Lcom/brochos/jstream/streamer/k;
.super Landroid/os/Handler;
.source "SourceFile"


# instance fields
.field private final a:Ljava/lang/ref/WeakReference;


# direct methods
.method constructor <init>(Lcom/brochos/jstream/streamer/j;)V
    .locals 1

    .prologue
    .line 227
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 228
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/k;->a:Ljava/lang/ref/WeakReference;

    .line 229
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .prologue
    .line 233
    iget-object v0, p0, Lcom/brochos/jstream/streamer/k;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/streamer/j;

    .line 234
    if-eqz v0, :cond_0

    .line 235
    invoke-static {v0, p1}, Lcom/brochos/jstream/streamer/j;->a(Lcom/brochos/jstream/streamer/j;Landroid/os/Message;)V

    .line 240
    :cond_0
    return-void
.end method
