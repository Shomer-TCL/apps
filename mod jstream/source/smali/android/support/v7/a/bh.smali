.class final Landroid/support/v7/a/bh;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/support/v7/view/menu/y;


# instance fields
.field final synthetic a:Landroid/support/v7/a/bf;

.field private b:Z


# direct methods
.method private constructor <init>(Landroid/support/v7/a/bf;)V
    .locals 0

    .prologue
    .line 581
    iput-object p1, p0, Landroid/support/v7/a/bh;->a:Landroid/support/v7/a/bf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/support/v7/a/bf;Landroid/support/v7/a/bg;)V
    .locals 0

    .prologue
    .line 581
    invoke-direct {p0, p1}, Landroid/support/v7/a/bh;-><init>(Landroid/support/v7/a/bf;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/support/v7/view/menu/i;Z)V
    .locals 2

    .prologue
    .line 595
    iget-boolean v0, p0, Landroid/support/v7/a/bh;->b:Z

    if-eqz v0, :cond_0

    .line 605
    :goto_0
    return-void

    .line 599
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/support/v7/a/bh;->b:Z

    .line 600
    iget-object v0, p0, Landroid/support/v7/a/bh;->a:Landroid/support/v7/a/bf;

    invoke-static {v0}, Landroid/support/v7/a/bf;->b(Landroid/support/v7/a/bf;)Landroid/support/v7/widget/bm;

    move-result-object v0

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->n()V

    .line 601
    iget-object v0, p0, Landroid/support/v7/a/bh;->a:Landroid/support/v7/a/bf;

    invoke-static {v0}, Landroid/support/v7/a/bf;->a(Landroid/support/v7/a/bf;)Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 602
    iget-object v0, p0, Landroid/support/v7/a/bh;->a:Landroid/support/v7/a/bf;

    invoke-static {v0}, Landroid/support/v7/a/bf;->a(Landroid/support/v7/a/bf;)Landroid/view/Window$Callback;

    move-result-object v0

    const/16 v1, 0x6c

    invoke-interface {v0, v1, p1}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    .line 604
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/support/v7/a/bh;->b:Z

    goto :goto_0
.end method

.method public a(Landroid/support/v7/view/menu/i;)Z
    .locals 2

    .prologue
    .line 586
    iget-object v0, p0, Landroid/support/v7/a/bh;->a:Landroid/support/v7/a/bf;

    invoke-static {v0}, Landroid/support/v7/a/bf;->a(Landroid/support/v7/a/bf;)Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 587
    iget-object v0, p0, Landroid/support/v7/a/bh;->a:Landroid/support/v7/a/bf;

    invoke-static {v0}, Landroid/support/v7/a/bf;->a(Landroid/support/v7/a/bf;)Landroid/view/Window$Callback;

    move-result-object v0

    const/16 v1, 0x6c

    invoke-interface {v0, v1, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    .line 588
    const/4 v0, 0x1

    .line 590
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
