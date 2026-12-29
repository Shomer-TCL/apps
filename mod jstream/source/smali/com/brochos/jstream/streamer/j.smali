.class public Lcom/brochos/jstream/streamer/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/brochos/jstream/streamer/h;


# instance fields
.field private a:I

.field private b:Landroid/content/Context;

.field private c:Lcom/brochos/jstream/streamer/i;

.field private d:Landroid/os/HandlerThread;

.field private e:Lcom/brochos/jstream/streamer/f;

.field private f:Lcom/brochos/jstream/streamer/k;

.field private g:I

.field private h:Lcom/brochos/jstream/Station;

.field private i:Lcom/brochos/jstream/Station;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/brochos/jstream/streamer/i;I)V
    .locals 4

    .prologue
    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    const/4 v0, 0x1

    iput v0, p0, Lcom/brochos/jstream/streamer/j;->a:I

    .line 57
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/j;->b:Landroid/content/Context;

    .line 58
    iput-object p2, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    .line 59
    iput p3, p0, Lcom/brochos/jstream/streamer/j;->g:I

    .line 64
    new-instance v0, Lcom/brochos/jstream/streamer/k;

    invoke-direct {v0, p0}, Lcom/brochos/jstream/streamer/k;-><init>(Lcom/brochos/jstream/streamer/j;)V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/j;->f:Lcom/brochos/jstream/streamer/k;

    .line 66
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "MPlayer"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/j;->d:Landroid/os/HandlerThread;

    .line 67
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->d:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 68
    new-instance v0, Lcom/brochos/jstream/streamer/f;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/j;->d:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/brochos/jstream/streamer/j;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/brochos/jstream/streamer/j;->f:Lcom/brochos/jstream/streamer/k;

    invoke-direct {v0, v1, v2, v3}, Lcom/brochos/jstream/streamer/f;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/j;->e:Lcom/brochos/jstream/streamer/f;

    .line 69
    return-void
.end method

.method private a(Landroid/os/Message;)V
    .locals 5

    .prologue
    const/4 v4, 0x4

    const/4 v3, 0x2

    .line 165
    iget v0, p1, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_0

    .line 199
    :cond_0
    :goto_0
    return-void

    .line 167
    :sswitch_0
    iget v0, p0, Lcom/brochos/jstream/streamer/j;->a:I

    if-ne v0, v3, :cond_1

    iput v4, p0, Lcom/brochos/jstream/streamer/j;->a:I

    .line 171
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    invoke-interface {v0}, Lcom/brochos/jstream/streamer/i;->b()V

    goto :goto_0

    .line 176
    :sswitch_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-interface {v0, v1, v2}, Lcom/brochos/jstream/streamer/i;->a(II)V

    .line 177
    :cond_2
    iget v0, p0, Lcom/brochos/jstream/streamer/j;->a:I

    if-eq v0, v3, :cond_3

    iget v0, p0, Lcom/brochos/jstream/streamer/j;->a:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    iget v0, p0, Lcom/brochos/jstream/streamer/j;->a:I

    if-ne v0, v4, :cond_0

    .line 179
    :cond_3
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->e:Lcom/brochos/jstream/streamer/f;
    if-eqz v0, :cond_0
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/j;->c()V

    goto :goto_0

    .line 186
    :sswitch_2
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-interface {v0, v1, v2}, Lcom/brochos/jstream/streamer/i;->b(II)V

    goto :goto_0

    .line 190
    :sswitch_3
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-interface {v0, v1}, Lcom/brochos/jstream/streamer/i;->a(I)V

    goto :goto_0

    .line 194
    :sswitch_4
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-interface {v1, v0}, Lcom/brochos/jstream/streamer/i;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 165
    :sswitch_data_0
    .sparse-switch
        0xb -> :sswitch_0
        0xc -> :sswitch_1
        0xd -> :sswitch_2
        0xe -> :sswitch_3
        0x95a89 -> :sswitch_4
    .end sparse-switch
.end method

.method static synthetic a(Lcom/brochos/jstream/streamer/j;Landroid/os/Message;)V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0, p1}, Lcom/brochos/jstream/streamer/j;->a(Landroid/os/Message;)V

    return-void
.end method


# virtual methods
.method public a()Lcom/brochos/jstream/streamer/h;
    .locals 4

    .prologue
    .line 73
    new-instance v0, Lcom/brochos/jstream/streamer/j;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/j;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/brochos/jstream/streamer/j;->c:Lcom/brochos/jstream/streamer/i;

    iget v3, p0, Lcom/brochos/jstream/streamer/j;->g:I

    invoke-direct {v0, v1, v2, v3}, Lcom/brochos/jstream/streamer/j;-><init>(Landroid/content/Context;Lcom/brochos/jstream/streamer/i;I)V

    return-object v0
.end method

.method public a(FF)V
    .locals 1

    .prologue
    .line 131
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->e:Lcom/brochos/jstream/streamer/f;

    invoke-virtual {v0, p1, p2}, Lcom/brochos/jstream/streamer/f;->a(FF)V

    .line 132
    return-void
.end method

.method public a(Lcom/brochos/jstream/Station;)V
    .locals 3

    .prologue
    const/4 v2, 0x2

    .line 90
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->e:Lcom/brochos/jstream/streamer/f;

    if-nez v0, :cond_1

    .line 104
    :cond_0
    :goto_0
    return-void

    .line 92
    :cond_1
    iput-object p1, p0, Lcom/brochos/jstream/streamer/j;->i:Lcom/brochos/jstream/Station;

    .line 94
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->h:Lcom/brochos/jstream/Station;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->h:Lcom/brochos/jstream/Station;

    invoke-virtual {v0, p1}, Lcom/brochos/jstream/Station;->a(Lcom/brochos/jstream/Station;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 98
    :cond_2
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->h:Lcom/brochos/jstream/Station;

    if-eqz v0, :cond_3

    .line 101
    :cond_3
    iput-object p1, p0, Lcom/brochos/jstream/streamer/j;->h:Lcom/brochos/jstream/Station;

    .line 102
    iget-object v1, p0, Lcom/brochos/jstream/streamer/j;->e:Lcom/brochos/jstream/streamer/f;

    iget v0, p0, Lcom/brochos/jstream/streamer/j;->g:I

    if-ne v0, v2, :cond_4

    const/4 v0, 0x1

    :goto_1
    invoke-virtual {v1, p1, v0}, Lcom/brochos/jstream/streamer/f;->a(Lcom/brochos/jstream/Station;Z)V

    .line 103
    iput v2, p0, Lcom/brochos/jstream/streamer/j;->a:I

    goto :goto_0

    .line 102
    :cond_4
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public b()V
    .locals 1

    .prologue
    .line 78
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->i:Lcom/brochos/jstream/Station;

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->i:Lcom/brochos/jstream/Station;

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/j;->a(Lcom/brochos/jstream/Station;)V

    .line 81
    :cond_0
    return-void
.end method

.method public c()V
    .locals 1

    .prologue
    .line 112
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/j;->h:Lcom/brochos/jstream/Station;

    .line 113
    const/4 v0, 0x1

    iput v0, p0, Lcom/brochos/jstream/streamer/j;->a:I

    .line 114
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->e:Lcom/brochos/jstream/streamer/f;

    invoke-virtual {v0}, Lcom/brochos/jstream/streamer/f;->a()V

    .line 115
    return-void
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 27
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/j;->a()Lcom/brochos/jstream/streamer/h;

    move-result-object v0

    return-object v0
.end method

.method public d()V
    .locals 1

    .prologue
    .line 122
    iget-object v0, p0, Lcom/brochos/jstream/streamer/j;->e:Lcom/brochos/jstream/streamer/f;
    if-eqz v0, :already_released
    invoke-virtual {v0}, Lcom/brochos/jstream/streamer/f;->b()V

    .line 123
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/j;->e:Lcom/brochos/jstream/streamer/f;

    .line 124
    :already_released
    return-void
.end method

.method public e()I
    .locals 2

    .prologue
    const/4 v0, 0x6

    .line 141
    iget v1, p0, Lcom/brochos/jstream/streamer/j;->a:I

    packed-switch v1, :pswitch_data_0

    .line 146
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Bad PCS"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 142
    :pswitch_0
    const/4 v0, 0x2

    .line 145
    :goto_0
    :pswitch_1
    return v0

    :pswitch_2
    const/4 v0, 0x3

    goto :goto_0

    .line 141
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public f()Z
    .locals 1

    .prologue
    .line 215
    const/4 v0, 0x0

    return v0
.end method

.method public g()I
    .locals 1

    .prologue
    .line 219
    iget v0, p0, Lcom/brochos/jstream/streamer/j;->g:I

    return v0
.end method
