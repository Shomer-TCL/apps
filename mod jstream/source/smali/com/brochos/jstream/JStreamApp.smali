.class public Lcom/brochos/jstream/JStreamApp;
.super Landroid/app/Application;
.source "SourceFile"


# instance fields
.field public a:Lcom/brochos/jstream/b;

.field public b:Lcom/brochos/jstream/e;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 2

    .prologue
    .line 18
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 21
    :try_start_0
    new-instance v0, Lcom/brochos/jstream/c;

    invoke-direct {v0, p0}, Lcom/brochos/jstream/c;-><init>(Lcom/brochos/jstream/JStreamApp;)V

    invoke-static {v0}, Ljava/net/URL;->setURLStreamHandlerFactory(Ljava/net/URLStreamHandlerFactory;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    :goto_0
    new-instance v0, Lcom/brochos/jstream/b;

    invoke-virtual {p0}, Lcom/brochos/jstream/JStreamApp;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/brochos/jstream/b;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/brochos/jstream/JStreamApp;->a:Lcom/brochos/jstream/b;

    .line 39
    new-instance v0, Lcom/brochos/jstream/e;

    invoke-direct {v0}, Lcom/brochos/jstream/e;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/JStreamApp;->b:Lcom/brochos/jstream/e;

    .line 40
    return-void

    .line 33
    :catch_0
    move-exception v0

    .line 35
    const-string v0, "Failed to set URLStreamHandler"

    invoke-static {p0, v0}, Lcom/brochos/jstream/f/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0
.end method
