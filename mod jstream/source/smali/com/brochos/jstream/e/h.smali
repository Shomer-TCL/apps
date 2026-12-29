.class public Lcom/brochos/jstream/e/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:I

.field private b:Ljava/util/List;

.field private c:Ljava/net/ServerSocket;

.field private d:Ljava/lang/Thread;

.field private e:Landroid/os/Handler;
.field public volatile f:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .prologue
    .line 65
    iget-object v0, p0, Lcom/brochos/jstream/e/h;->c:Ljava/net/ServerSocket;

    if-nez v0, :cond_0

    .line 72
    :goto_0
    return-void

    .line 68
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/brochos/jstream/e/h;->c:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 69
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public a(Landroid/os/Handler;)Z
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 43
    :try_start_0
    new-instance v1, Ljava/net/ServerSocket;

    iget v2, p0, Lcom/brochos/jstream/e/h;->a:I

    const/4 v3, 0x0

    const/4 v4, 0x4

    new-array v4, v4, [B

    fill-array-data v4, :array_0

    invoke-static {v4}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    iput-object v1, p0, Lcom/brochos/jstream/e/h;->c:Ljava/net/ServerSocket;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    iget-object v0, p0, Lcom/brochos/jstream/e/h;->c:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v0

    iput v0, p0, Lcom/brochos/jstream/e/h;->a:I

    .line 54
    iput-object p1, p0, Lcom/brochos/jstream/e/h;->e:Landroid/os/Handler;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/e/h;->b:Ljava/util/List;

    .line 58
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/brochos/jstream/e/h;->d:Ljava/lang/Thread;

    .line 59
    iget-object v0, p0, Lcom/brochos/jstream/e/h;->d:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 61
    const/4 v0, 0x1

    :goto_0
    return v0

    .line 47
    :catch_0
    move-exception v1

    goto :goto_0

    .line 44
    :catch_1
    move-exception v1

    goto :goto_0

    .line 43
    :array_0
    .array-data 1
        0x7ft
        0x0t
        0x0t
        0x1t
    .end array-data
.end method

.method public run()V
    .locals 4

    .prologue
    .line 79
    :cond_0
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/brochos/jstream/e/h;->c:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 84
    if-eqz v0, :cond_0

    .line 87
    new-instance v1, Lcom/brochos/jstream/e/b;

    invoke-direct {v1}, Lcom/brochos/jstream/e/b;-><init>()V

    iget v2, p0, Lcom/brochos/jstream/e/h;->a:I

    iget-object v3, p0, Lcom/brochos/jstream/e/h;->e:Landroid/os/Handler;

    invoke-virtual {v1, v0, v2, v3, p0}, Lcom/brochos/jstream/e/b;->a(Ljava/net/Socket;ILandroid/os/Handler;Lcom/brochos/jstream/e/h;)V

    .line 88
    iget-object v1, p0, Lcom/brochos/jstream/e/h;->b:Ljava/util/List;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 80
    :catch_0
    move-exception v0

    .line 92
    iget-object v0, p0, Lcom/brochos/jstream/e/h;->b:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 93
    iget-object v0, p0, Lcom/brochos/jstream/e/h;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 94
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/Socket;

    .line 95
    if-eqz v0, :cond_1

    .line 97
    :try_start_1
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 98
    :catch_1
    move-exception v0

    goto :goto_1

    .line 104
    :cond_2
    return-void
.end method
