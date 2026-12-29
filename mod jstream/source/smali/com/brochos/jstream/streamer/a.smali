.class public Lcom/brochos/jstream/streamer/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/brochos/jstream/streamer/h;
.implements Lcom/google/android/a/i;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/os/PowerManager$WakeLock;

.field private c:Lcom/brochos/jstream/Station;

.field private d:Lcom/brochos/jstream/streamer/i;

.field private e:Lcom/brochos/jstream/streamer/b;

.field private f:Landroid/os/Handler;

.field private g:Lcom/google/android/a/f;

.field private h:Lcom/google/android/a/n;

.field private i:I

.field private j:I


# direct methods

.method private static shomerTransport()Lcom/google/android/a/e/f;
    .locals 7
    new-instance v0, Lcom/google/android/a/e/f;
    const-string v1, "JStream"
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/16 v4, 0x1f40
    const/16 v5, 0x1f40
    const/4 v6, 0x1
    invoke-direct/range {v0 .. v6}, Lcom/google/android/a/e/f;-><init>(Ljava/lang/String;Lcom/google/android/a/f/l;Lcom/google/android/a/e/q;IIZ)V
    return-object v0
.end method


.method public constructor <init>(Landroid/content/Context;Lcom/brochos/jstream/streamer/i;)V
    .locals 3

    .prologue
    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/a;->a:Landroid/content/Context;

    .line 57
    const/4 v0, 0x1

    const/16 v1, 0x9c4

    const/16 v2, 0x1388

    invoke-static {v0, v1, v2}, Lcom/google/android/a/h;->a(III)Lcom/google/android/a/f;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    .line 58
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    invoke-interface {v0, p0}, Lcom/google/android/a/f;->a(Lcom/google/android/a/i;)V

    .line 59
    iput-object p2, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    .line 60
    new-instance v0, Lcom/brochos/jstream/streamer/b;

    invoke-direct {v0, p0}, Lcom/brochos/jstream/streamer/b;-><init>(Lcom/brochos/jstream/streamer/a;)V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/a;->e:Lcom/brochos/jstream/streamer/b;

    .line 61
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 235
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->f:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 237
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/a;->i()V

    .line 239
    :cond_0
    new-instance v0, Lcom/brochos/jstream/f;

    const-string v1, "SongThread"

    iget-object v2, p0, Lcom/brochos/jstream/streamer/a;->e:Lcom/brochos/jstream/streamer/b;

    invoke-direct {v0, v1, p1, v2}, Lcom/brochos/jstream/f;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V

    .line 240
    invoke-virtual {v0}, Lcom/brochos/jstream/f;->start()V

    .line 241
    invoke-virtual {v0}, Lcom/brochos/jstream/f;->a()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/a;->f:Landroid/os/Handler;

    .line 243
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->f:Landroid/os/Handler;

    const/4 v1, 0x1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 244
    return-void
.end method

.method private i()V
    .locals 2

    .prologue
    .line 247
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->f:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 248
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->f:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 249
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/a;->f:Landroid/os/Handler;

    .line 251
    :cond_0
    return-void
.end method

.method private j()V
    .locals 3

    .prologue
    .line 317
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->b:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_0

    .line 318
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->a:Landroid/content/Context;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 319
    const/4 v1, 0x1

    const-string v2, "JStream"

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/a;->b:Landroid/os/PowerManager$WakeLock;

    .line 320
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->b:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 325
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->b:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 326
    return-void
.end method

.method private k()V
    .locals 1

    .prologue
    .line 329
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->b:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->b:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 330
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->b:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 332
    :cond_0
    return-void
.end method


# virtual methods
.method public a()Lcom/brochos/jstream/streamer/h;
    .locals 3

    .prologue
    .line 65
    new-instance v0, Lcom/brochos/jstream/streamer/a;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/a;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    invoke-direct {v0, v1, v2}, Lcom/brochos/jstream/streamer/a;-><init>(Landroid/content/Context;Lcom/brochos/jstream/streamer/i;)V

    return-object v0
.end method

.method public a(FF)V
    .locals 4

    .prologue
    .line 139
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    if-nez v0, :cond_1

    .line 151
    :cond_0
    :goto_0
    return-void

    .line 143
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->h:Lcom/google/android/a/n;

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    iget-object v1, p0, Lcom/brochos/jstream/streamer/a;->h:Lcom/google/android/a/n;

    const/4 v2, 0x1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v0, v1, v2, v3}, Lcom/google/android/a/f;->a(Lcom/google/android/a/g;ILjava/lang/Object;)V

    goto :goto_0
.end method

.method public a(Landroid/os/Message;)V
    .locals 4

    .prologue
    .line 272
    iget v0, p1, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_0

    .line 291
    :cond_0
    :goto_0
    return-void

    .line 274
    :sswitch_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    if-eqz v0, :cond_0

    .line 278
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    if-eqz v0, :cond_1

    .line 279
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    invoke-interface {v0}, Lcom/google/android/a/f;->c()J

    move-result-wide v0

    long-to-int v0, v0

    iput v0, p0, Lcom/brochos/jstream/streamer/a;->j:I

    .line 280
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    iget v1, p0, Lcom/brochos/jstream/streamer/a;->j:I

    invoke-interface {v0, v1}, Lcom/brochos/jstream/streamer/i;->a(I)V

    .line 282
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->e:Lcom/brochos/jstream/streamer/b;

    const/4 v1, 0x1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lcom/brochos/jstream/streamer/b;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 286
    :sswitch_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-interface {v1, v0}, Lcom/brochos/jstream/streamer/i;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 272
    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x95a89 -> :sswitch_1
    .end sparse-switch
.end method

.method public a(Lcom/brochos/jstream/Station;)V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 77
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    if-nez v0, :cond_0

    .line 102
    :goto_0
    return-void

    .line 82
    :cond_0
    iput-object p1, p0, Lcom/brochos/jstream/streamer/a;->c:Lcom/brochos/jstream/Station;

    .line 84
    invoke-virtual {p1}, Lcom/brochos/jstream/Station;->c()Ljava/lang/String;

    move-result-object v0

    .line 85
    const-string v1, "http://"

    const-string v2, "icy://"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 87
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 88
    new-instance v3, Lcom/google/android/a/e/e;

    const/high16 v0, 0x10000

    invoke-direct {v3, v0}, Lcom/google/android/a/e/e;-><init>(I)V

    .line 89
    invoke-static {}, Lcom/brochos/jstream/streamer/a;->shomerTransport()Lcom/google/android/a/e/f;
    move-result-object v2

    .line 90
    new-instance v0, Lcom/google/android/a/c/h;

    const/high16 v4, 0xa00000

    new-array v5, v7, [Lcom/google/android/a/c/e;

    invoke-direct/range {v0 .. v5}, Lcom/google/android/a/c/h;-><init>(Landroid/net/Uri;Lcom/google/android/a/e/c;Lcom/google/android/a/e/b;I[Lcom/google/android/a/c/e;)V

    .line 92
    new-instance v1, Lcom/google/android/a/n;

    sget-object v2, Lcom/google/android/a/s;->a:Lcom/google/android/a/s;

    invoke-direct {v1, v0, v2}, Lcom/google/android/a/n;-><init>(Lcom/google/android/a/al;Lcom/google/android/a/s;)V

    iput-object v1, p0, Lcom/brochos/jstream/streamer/a;->h:Lcom/google/android/a/n;

    .line 93
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    new-array v1, v6, [Lcom/google/android/a/ap;

    iget-object v2, p0, Lcom/brochos/jstream/streamer/a;->h:Lcom/google/android/a/n;

    aput-object v2, v1, v7

    invoke-interface {v0, v1}, Lcom/google/android/a/f;->a([Lcom/google/android/a/ap;)V

    .line 94
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    invoke-interface {v0, v6}, Lcom/google/android/a/f;->a(Z)V

    .line 96
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->e:Lcom/brochos/jstream/streamer/b;

    invoke-virtual {v0, v6}, Lcom/brochos/jstream/streamer/b;->sendEmptyMessage(I)Z

    .line 97
    invoke-virtual {p1}, Lcom/brochos/jstream/Station;->b()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/brochos/jstream/streamer/a;->a(Ljava/lang/String;)V

    .line 99
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/a;->j()V

    .line 101
    const/4 v0, 0x2

    iput v0, p0, Lcom/brochos/jstream/streamer/a;->i:I

    goto :goto_0
.end method

.method public a(Lcom/google/android/a/e;)V
    .locals 6
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;
    if-eqz v0, :cleanup
    move-object v1, p1
    const/16 v2, 0x8
    :chain
    if-eqz v1, :generic
    if-lez v2, :generic
    instance-of v3, v1, Lcom/google/android/a/e/j;
    if-eqz v3, :shomer_http
    const/16 v3, 0x534d
    const/4 v4, 0x0
    goto :report
    :shomer_http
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
.end method

.method public a(ZI)V
    .locals 2

    .prologue
    const/4 v1, 0x2

    .line 202
    packed-switch p2, :pswitch_data_0

    .line 232
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 211
    :pswitch_1
    const/4 v0, 0x3

    iput v0, p0, Lcom/brochos/jstream/streamer/a;->i:I

    .line 214
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    if-eqz v0, :cond_0

    .line 215
    iget v0, p0, Lcom/brochos/jstream/streamer/a;->i:I

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    invoke-interface {v0}, Lcom/brochos/jstream/streamer/i;->b()V

    goto :goto_0

    .line 216
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/brochos/jstream/streamer/i;->a(Z)V

    goto :goto_0

    .line 221
    :pswitch_2
    const/4 v0, 0x4

    iput v0, p0, Lcom/brochos/jstream/streamer/a;->i:I

    .line 222
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    if-eqz v0, :cond_0

    .line 223
    iget v0, p0, Lcom/brochos/jstream/streamer/a;->i:I

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    invoke-interface {v0}, Lcom/brochos/jstream/streamer/i;->b()V

    goto :goto_0

    .line 224
    :cond_2
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->d:Lcom/brochos/jstream/streamer/i;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/brochos/jstream/streamer/i;->a(Z)V

    goto :goto_0

    .line 202
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public b()V
    .locals 1

    .prologue
    .line 70
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->c:Lcom/brochos/jstream/Station;

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->c:Lcom/brochos/jstream/Station;

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/a;->a(Lcom/brochos/jstream/Station;)V

    .line 73
    :cond_0
    return-void
.end method

.method public c()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 106
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    if-nez v0, :cond_0

    .line 119
    :goto_0
    return-void

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    invoke-interface {v0}, Lcom/google/android/a/f;->a()V

    .line 112
    iput v1, p0, Lcom/brochos/jstream/streamer/a;->i:I

    .line 113
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/a;->h:Lcom/google/android/a/n;

    .line 115
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/a;->k()V

    .line 117
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/a;->i()V

    .line 118
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->e:Lcom/brochos/jstream/streamer/b;

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/streamer/b;->removeMessages(I)V

    goto :goto_0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 33
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/a;->a()Lcom/brochos/jstream/streamer/h;

    move-result-object v0

    return-object v0
.end method

.method public d()V
    .locals 2

    .prologue
    .line 123
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    if-nez v0, :cond_0

    .line 135
    :goto_0
    return-void

    .line 128
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    invoke-interface {v0}, Lcom/google/android/a/f;->b()V

    .line 129
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/a;->g:Lcom/google/android/a/f;

    .line 131
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/a;->k()V

    .line 133
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/a;->i()V

    .line 134
    iget-object v0, p0, Lcom/brochos/jstream/streamer/a;->e:Lcom/brochos/jstream/streamer/b;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/streamer/b;->removeMessages(I)V

    goto :goto_0
.end method

.method public e()I
    .locals 2

    .prologue
    const/4 v0, 0x6

    .line 161
    iget v1, p0, Lcom/brochos/jstream/streamer/a;->i:I

    packed-switch v1, :pswitch_data_0

    .line 166
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Bad PCS"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 162
    :pswitch_0
    const/4 v0, 0x2

    .line 165
    :goto_0
    :pswitch_1
    return v0

    :pswitch_2
    const/4 v0, 0x3

    goto :goto_0

    .line 161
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
    .line 187
    const/4 v0, 0x0

    return v0
.end method

.method public g()I
    .locals 1

    .prologue
    .line 192
    const/4 v0, 0x3

    return v0
.end method

.method public h()V
    .locals 0

    .prologue
    .line 256
    return-void
.end method
