.class public Lcom/brochos/jstream/streamer/f;
.super Landroid/os/Handler;
.source "SourceFile"

# interfaces
.implements Landroid/media/MediaPlayer$OnBufferingUpdateListener;
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.implements Landroid/media/MediaPlayer$OnInfoListener;
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field private volatile shomerClosed:Z
.field private a:Landroid/content/Context;

.field private b:Landroid/os/Handler;

.field private c:Landroid/media/MediaPlayer;

.field private d:Landroid/os/Handler;

.field private e:Lcom/brochos/jstream/e/h;

.field private f:I


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;)V
    .locals 1

    .prologue
    .line 51
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 52
    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/f;->a:Landroid/content/Context;

    .line 53
    iput-object p3, p0, Lcom/brochos/jstream/streamer/f;->b:Landroid/os/Handler;

    .line 54
    return-void
.end method

.method private b(FF)V
    .locals 1

    .prologue
    .line 234
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 235
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 237
    :cond_0
    return-void
.end method

.method private b(Lcom/brochos/jstream/Station;Z)V
    .locals 7

    .prologue
    const/16 v6, 0x2f

    const/16 v3, 0xa

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 102
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/f;->shomerClosed:Z
    if-eqz v0, :shomer_open
    return-void
    :shomer_open
    if-nez p2, :legacy_proxy_path
    invoke-virtual {p1}, Lcom/brochos/jstream/Station;->c()Ljava/lang/String;
    move-result-object v0
    goto :goto_0
    :legacy_proxy_path
    .line 105
    invoke-virtual {p1}, Lcom/brochos/jstream/Station;->c()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/brochos/jstream/Station;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 111
    :goto_0
    if-nez p2, :flip_low_level
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;
    if-eqz v1, :cond_0
    const/4 v2, 0x0
    iput-object v2, v1, Lcom/brochos/jstream/e/h;->f:Ljava/lang/String;
    goto :cond_0
    :flip_low_level

    .line 114
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;

    if-nez v1, :cond_6

    .line 115
    new-instance v1, Lcom/brochos/jstream/e/h;

    invoke-direct {v1}, Lcom/brochos/jstream/e/h;-><init>()V

    iput-object v1, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;

    .line 116
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;

    iget-object v2, p0, Lcom/brochos/jstream/streamer/f;->b:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Lcom/brochos/jstream/e/h;->a(Landroid/os/Handler;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 117
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0, v3}, Lcom/brochos/jstream/f/b;->b([BI)Ljava/lang/String;

    move-result-object v0
    iget-object v2, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;
    iput-object v0, v2, Lcom/brochos/jstream/e/h;->f:Ljava/lang/String;


    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "http://127.0.0.1:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 119
    iget-object v2, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;

    iget v2, v2, Lcom/brochos/jstream/e/h;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 120
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    const-string v0, "/1.mp3"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 146
    :cond_0
    :goto_1
    :try_start_0
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3

    if-eqz v1, :cond_2

    .line 149
    :try_start_1
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 151
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->stop()V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    .line 159
    :cond_1
    :goto_2
    :try_start_2
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V

    .line 160
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    .line 165
    :cond_2
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    .line 167
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lcom/brochos/jstream/streamer/f;->a:Landroid/content/Context;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 169
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p0}, Landroid/media/MediaPlayer;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    .line 170
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 171
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 172
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 173
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p0}, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V

    .line 176
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-direct {p0, v1, v0, p2}, Lcom/brochos/jstream/streamer/f;->shomerSource(Landroid/media/MediaPlayer;Ljava/lang/String;Z)V

    .line 179
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 180
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 182
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 184
    const/4 v1, 0x1

    iput v1, p0, Lcom/brochos/jstream/streamer/f;->f:I
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_shomer_security

    .line 217
    :goto_3
    if-nez p2, :cond_4

    .line 218
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->d:Landroid/os/Handler;

    if-eqz v0, :cond_3

    .line 220
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->d:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 221
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/f;->d:Landroid/os/Handler;

    .line 224
    :cond_3
    new-instance v0, Lcom/brochos/jstream/f;

    const-string v1, "SongThread"

    invoke-virtual {p1}, Lcom/brochos/jstream/Station;->b()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/brochos/jstream/streamer/f;->b:Landroid/os/Handler;

    invoke-direct {v0, v1, v2, v3}, Lcom/brochos/jstream/f;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V

    .line 225
    invoke-virtual {v0}, Lcom/brochos/jstream/f;->start()V

    .line 226
    invoke-virtual {v0}, Lcom/brochos/jstream/f;->a()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/f;->d:Landroid/os/Handler;

    .line 228
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->d:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 231
    :cond_4
    return-void

    .line 108
    :cond_5
    invoke-virtual {p1}, Lcom/brochos/jstream/Station;->c()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 129
    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0, v3}, Lcom/brochos/jstream/f/b;->b([BI)Ljava/lang/String;

    move-result-object v0
    iget-object v2, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;
    iput-object v0, v2, Lcom/brochos/jstream/e/h;->f:Ljava/lang/String;


    .line 130
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "http://127.0.0.1:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 131
    iget-object v2, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;

    iget v2, v2, Lcom/brochos/jstream/e/h;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 132
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    const-string v0, "/1.mp3"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    .line 188
    :catch_0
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
    :catch_shomer_security
    move-exception v0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;
    const/16 v4, 0x5353
    invoke-virtual {p0, v0, v4, v5}, Lcom/brochos/jstream/streamer/f;->onError(Landroid/media/MediaPlayer;II)Z
    return-void

    .line 154
    :catch_6
    move-exception v1

    goto/16 :goto_2
.end method

.method private c()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 240
    const/4 v0, 0x0

    iput v0, p0, Lcom/brochos/jstream/streamer/f;->f:I

    .line 242
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 244
    :try_start_0
    iget v0, p0, Lcom/brochos/jstream/streamer/f;->f:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 246
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 252
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 253
    iput-object v2, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    .line 256
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;

    if-eqz v0, :cond_2

    .line 257
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;

    invoke-virtual {v0}, Lcom/brochos/jstream/e/h;->a()V

    .line 258
    iput-object v2, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;

    .line 261
    :cond_2
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->d:Landroid/os/Handler;

    if-eqz v0, :cond_3

    .line 262
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->d:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 263
    iput-object v2, p0, Lcom/brochos/jstream/streamer/f;->d:Landroid/os/Handler;

    .line 266
    :cond_3
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/f;->removeMessages(I)V

    .line 268
    return-void

    .line 248
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private d()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 271
    const/4 v0, 0x0

    iput v0, p0, Lcom/brochos/jstream/streamer/f;->f:I

    .line 273
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 274
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 275
    iput-object v2, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    .line 278
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;

    if-eqz v0, :cond_1

    .line 279
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;

    invoke-virtual {v0}, Lcom/brochos/jstream/e/h;->a()V

    .line 280
    iput-object v2, p0, Lcom/brochos/jstream/streamer/f;->e:Lcom/brochos/jstream/e/h;

    .line 283
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->d:Landroid/os/Handler;

    if-eqz v0, :cond_2

    .line 284
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->d:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 285
    iput-object v2, p0, Lcom/brochos/jstream/streamer/f;->d:Landroid/os/Handler;

    .line 288
    :cond_2
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/f;->removeMessages(I)V

    .line 290
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/f;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 291
    return-void
.end method

.method private e()V
    .locals 5

    .prologue
    .line 294
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 295
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    .line 296
    iget-object v1, p0, Lcom/brochos/jstream/streamer/f;->b:Landroid/os/Handler;

    const/16 v2, 0xe

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 297
    const/4 v0, 0x5

    const-wide/16 v2, 0x3e8

    invoke-virtual {p0, v0, v2, v3}, Lcom/brochos/jstream/streamer/f;->sendEmptyMessageDelayed(IJ)Z

    .line 299
    :cond_0
    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .prologue
    .line 88
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/f;->sendEmptyMessage(I)Z

    .line 89
    return-void
.end method

.method public a(FF)V
    .locals 4

    .prologue
    const/4 v3, 0x2

    const/4 v2, 0x0

    .line 84
    new-array v0, v3, [F

    aput p1, v0, v2

    const/4 v1, 0x1

    aput p2, v0, v1

    .line 85
    invoke-virtual {p0, v3, v2, v2, v0}, Lcom/brochos/jstream/streamer/f;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    .line 86
    return-void
.end method

.method public a(Lcom/brochos/jstream/Station;Z)V
    .locals 3

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 81
    if-eqz p2, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p0, v1, v0, v2, p1}, Lcom/brochos/jstream/streamer/f;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 82
    return-void

    :cond_0
    move v0, v2

    .line 81
    goto :goto_0
.end method

.method public b()V
    .locals 1

    .prologue
    .line 92
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/f;->shomerClosed:Z
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/f;->sendEmptyMessage(I)Z

    .line 93
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 58
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 60
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 78
    :goto_0
    return-void

    .line 62
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/brochos/jstream/Station;

    iget v3, p1, Landroid/os/Message;->arg1:I

    if-ne v3, v1, :cond_0

    :goto_1
    invoke-direct {p0, v0, v1}, Lcom/brochos/jstream/streamer/f;->b(Lcom/brochos/jstream/Station;Z)V

    goto :goto_0

    :cond_0
    move v1, v2

    goto :goto_1

    .line 65
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [F

    check-cast v0, [F

    .line 66
    aget v2, v0, v2

    aget v0, v0, v1

    invoke-direct {p0, v2, v0}, Lcom/brochos/jstream/streamer/f;->b(FF)V

    goto :goto_0

    .line 69
    :pswitch_2
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/f;->c()V

    goto :goto_0

    .line 72
    :pswitch_3
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/f;->d()V

    goto :goto_0

    .line 75
    :pswitch_4
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/f;->e()V

    goto :goto_0

    .line 60
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public onBufferingUpdate(Landroid/media/MediaPlayer;I)V
    .locals 0

    .prologue
    .line 396
    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 345
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    if-eq v0, p1, :cond_0

    .line 367
    :goto_0
    return-void

    .line 353
    :cond_0
    invoke-virtual {p0, p1, v1, v1}, Lcom/brochos/jstream/streamer/f;->onError(Landroid/media/MediaPlayer;II)Z

    goto :goto_0
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 306
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    if-eq v0, p1, :cond_0

    .line 330
    :goto_0
    return v2

    .line 326
    :cond_0
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/f;->c()V

    .line 328
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->b:Landroid/os/Handler;

    const/16 v1, 0xc

    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0
.end method

.method public onInfo(Landroid/media/MediaPlayer;II)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 334
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    if-eq p1, v0, :cond_0

    .line 341
    :goto_0
    return v2

    .line 340
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->b:Landroid/os/Handler;

    const/16 v1, 0xd

    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 2

    .prologue
    .line 371
    iget-object v0, p0, Lcom/brochos/jstream/streamer/f;->c:Landroid/media/MediaPlayer;

    if-eq p1, v0, :cond_1

    .line 390
    :cond_0
    :goto_0
    return-void

    .line 379
    :cond_1
    iget v0, p0, Lcom/brochos/jstream/streamer/f;->f:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 380
    const/4 v0, 0x3

    iput v0, p0, Lcom/brochos/jstream/streamer/f;->f:I

    .line 382
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/f;->shomerClosed:Z
    if-nez v0, :goto_0
    :try_start_shomer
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
.end method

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
