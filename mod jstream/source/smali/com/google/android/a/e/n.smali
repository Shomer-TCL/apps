.class final Lcom/google/android/a/e/n;
.super Landroid/os/Handler;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "HandlerLeak"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/google/android/a/e/l;

.field private final b:Lcom/google/android/a/e/o;

.field private final c:Lcom/google/android/a/e/m;

.field private volatile d:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lcom/google/android/a/e/l;Landroid/os/Looper;Lcom/google/android/a/e/o;Lcom/google/android/a/e/m;)V
    .locals 0

    .prologue
    .line 190
    iput-object p1, p0, Lcom/google/android/a/e/n;->a:Lcom/google/android/a/e/l;

    .line 191
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 192
    iput-object p3, p0, Lcom/google/android/a/e/n;->b:Lcom/google/android/a/e/o;

    .line 193
    iput-object p4, p0, Lcom/google/android/a/e/n;->c:Lcom/google/android/a/e/m;

    .line 194
    return-void
.end method

.method private b()V
    .locals 2

    .prologue
    .line 254
    iget-object v0, p0, Lcom/google/android/a/e/n;->a:Lcom/google/android/a/e/l;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/android/a/e/l;->a(Lcom/google/android/a/e/l;Z)Z

    .line 255
    iget-object v0, p0, Lcom/google/android/a/e/n;->a:Lcom/google/android/a/e/l;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/android/a/e/l;->a(Lcom/google/android/a/e/l;Lcom/google/android/a/e/n;)Lcom/google/android/a/e/n;

    .line 256
    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .prologue
    .line 197
    iget-object v0, p0, Lcom/google/android/a/e/n;->b:Lcom/google/android/a/e/o;

    invoke-interface {v0}, Lcom/google/android/a/e/o;->a()V

    .line 198
    iget-object v0, p0, Lcom/google/android/a/e/n;->d:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lcom/google/android/a/e/n;->d:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 201
    :cond_0
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .prologue
    .line 235
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 236
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Error;

    throw v0

    .line 238
    :cond_0
    invoke-direct {p0}, Lcom/google/android/a/e/n;->b()V

    .line 239
    iget-object v0, p0, Lcom/google/android/a/e/n;->b:Lcom/google/android/a/e/o;

    invoke-interface {v0}, Lcom/google/android/a/e/o;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 240
    iget-object v0, p0, Lcom/google/android/a/e/n;->c:Lcom/google/android/a/e/m;

    iget-object v1, p0, Lcom/google/android/a/e/n;->b:Lcom/google/android/a/e/o;

    invoke-interface {v0, v1}, Lcom/google/android/a/e/m;->b(Lcom/google/android/a/e/o;)V

    .line 251
    :goto_0
    return-void

    .line 243
    :cond_1
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 245
    :pswitch_0
    iget-object v0, p0, Lcom/google/android/a/e/n;->c:Lcom/google/android/a/e/m;

    iget-object v1, p0, Lcom/google/android/a/e/n;->b:Lcom/google/android/a/e/o;

    invoke-interface {v0, v1}, Lcom/google/android/a/e/m;->a(Lcom/google/android/a/e/o;)V

    goto :goto_0

    .line 248
    :pswitch_1
    iget-object v1, p0, Lcom/google/android/a/e/n;->c:Lcom/google/android/a/e/m;

    iget-object v2, p0, Lcom/google/android/a/e/n;->b:Lcom/google/android/a/e/o;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/io/IOException;

    invoke-interface {v1, v2, v0}, Lcom/google/android/a/e/m;->a(Lcom/google/android/a/e/o;Ljava/io/IOException;)V

    goto :goto_0

    .line 243
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public run()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 206
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/a/e/n;->d:Ljava/lang/Thread;

    .line 207
    iget-object v0, p0, Lcom/google/android/a/e/n;->b:Lcom/google/android/a/e/o;

    invoke-interface {v0}, Lcom/google/android/a/e/o;->b()Z

    move-result v0

    if-nez v0, :cond_0

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/google/android/a/e/n;->b:Lcom/google/android/a/e/o;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".load()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/a/f/n;->a(Ljava/lang/String;)V

    .line 209
    iget-object v0, p0, Lcom/google/android/a/e/n;->b:Lcom/google/android/a/e/o;

    invoke-interface {v0}, Lcom/google/android/a/e/o;->c()V

    .line 210
    invoke-static {}, Lcom/google/android/a/f/n;->a()V

    .line 212
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/google/android/a/e/n;->sendEmptyMessage(I)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_3

    .line 231
    :goto_0
    return-void

    .line 213
    :catch_0
    move-exception v0

    .line 214
    invoke-virtual {p0, v3, v0}, Lcom/google/android/a/e/n;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 215
    :catch_1
    move-exception v0

    .line 217
    iget-object v0, p0, Lcom/google/android/a/e/n;->b:Lcom/google/android/a/e/o;

    invoke-interface {v0}, Lcom/google/android/a/e/o;->b()Z

    move-result v0

    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 218
    invoke-virtual {p0, v2}, Lcom/google/android/a/e/n;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 219
    :catch_2
    move-exception v0

    .line 221
    const-string v1, "LoadTask"

    const-string v2, "Unexpected exception loading stream"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 222
    new-instance v1, Lcom/google/android/a/e/p;

    invoke-direct {v1, v0}, Lcom/google/android/a/e/p;-><init>(Ljava/lang/Exception;)V

    invoke-virtual {p0, v3, v1}, Lcom/google/android/a/e/n;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 223
    :catch_3
    move-exception v0

    .line 227
    const-string v1, "LoadTask"

    const-string v2, "Unexpected error loading stream"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 228
    const/4 v1, 0x2

    invoke-virtual {p0, v1, v0}, Lcom/google/android/a/e/n;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 229
    throw v0
.end method
