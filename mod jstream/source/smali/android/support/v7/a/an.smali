.class final Landroid/support/v7/a/an;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/support/v7/view/menu/y;


# instance fields
.field final synthetic a:Landroid/support/v7/a/af;


# direct methods
.method private constructor <init>(Landroid/support/v7/a/af;)V
    .locals 0

    .prologue
    .line 1767
    iput-object p1, p0, Landroid/support/v7/a/an;->a:Landroid/support/v7/a/af;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/support/v7/a/af;Landroid/support/v7/a/ag;)V
    .locals 0

    .prologue
    .line 1767
    invoke-direct {p0, p1}, Landroid/support/v7/a/an;-><init>(Landroid/support/v7/a/af;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/support/v7/view/menu/i;Z)V
    .locals 1

    .prologue
    .line 1779
    iget-object v0, p0, Landroid/support/v7/a/an;->a:Landroid/support/v7/a/af;

    invoke-static {v0, p1}, Landroid/support/v7/a/af;->a(Landroid/support/v7/a/af;Landroid/support/v7/view/menu/i;)V

    .line 1780
    return-void
.end method

.method public a(Landroid/support/v7/view/menu/i;)Z
    .locals 2

    .prologue
    .line 1770
    iget-object v0, p0, Landroid/support/v7/a/an;->a:Landroid/support/v7/a/af;

    invoke-virtual {v0}, Landroid/support/v7/a/af;->m()Landroid/view/Window$Callback;

    move-result-object v0

    .line 1771
    if-eqz v0, :cond_0

    .line 1772
    const/16 v1, 0x6c

    invoke-interface {v0, v1, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    .line 1774
    :cond_0
    const/4 v0, 0x1

    return v0
.end method
