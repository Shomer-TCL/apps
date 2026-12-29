.class public Lcom/brochos/jstream/UpdateService;
.super Landroid/app/Service;
.source "SourceFile"


# instance fields
.field private a:Lcom/brochos/jstream/i;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 36
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 70
    return-void
.end method

.method static synthetic a(Lcom/brochos/jstream/UpdateService;Lcom/brochos/jstream/i;)Lcom/brochos/jstream/i;
    .locals 0

    .prologue
    .line 36
    iput-object p1, p0, Lcom/brochos/jstream/UpdateService;->a:Lcom/brochos/jstream/i;

    return-object p1
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .prologue
    .line 67
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 2

    .prologue
    .line 46
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 48
    invoke-virtual {p0}, Lcom/brochos/jstream/UpdateService;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Lcom/brochos/jstream/JStreamApp;

    iget-object v0, v0, Lcom/brochos/jstream/JStreamApp;->a:Lcom/brochos/jstream/b;

    .line 50
    new-instance v1, Lcom/brochos/jstream/i;

    invoke-direct {v1, p0, v0}, Lcom/brochos/jstream/i;-><init>(Lcom/brochos/jstream/UpdateService;Lcom/brochos/jstream/b;)V

    iput-object v1, p0, Lcom/brochos/jstream/UpdateService;->a:Lcom/brochos/jstream/i;

    .line 51
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/UpdateService;->a:Lcom/brochos/jstream/i;

    invoke-static {v0}, Lcom/brochos/jstream/f/l;->a(Landroid/os/AsyncTask;)V

    .line 53
    :goto_0
    return-void

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/UpdateService;->a:Lcom/brochos/jstream/i;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/brochos/jstream/i;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 57
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 59
    iget-object v0, p0, Lcom/brochos/jstream/UpdateService;->a:Lcom/brochos/jstream/i;

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lcom/brochos/jstream/UpdateService;->a:Lcom/brochos/jstream/i;

    iput-object v1, v0, Lcom/brochos/jstream/i;->b:Lcom/brochos/jstream/UpdateService;

    .line 61
    iput-object v1, p0, Lcom/brochos/jstream/UpdateService;->a:Lcom/brochos/jstream/i;

    .line 63
    :cond_0
    return-void
.end method
