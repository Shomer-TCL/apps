.class Landroid/support/v7/a/bl;
.super Landroid/support/v4/view/ep;
.source "SourceFile"


# instance fields
.field final synthetic a:Landroid/support/v7/a/bj;


# direct methods
.method constructor <init>(Landroid/support/v7/a/bj;)V
    .locals 0

    .prologue
    .line 152
    iput-object p1, p0, Landroid/support/v7/a/bl;->a:Landroid/support/v7/a/bj;

    invoke-direct {p0}, Landroid/support/v4/view/ep;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 155
    iget-object v0, p0, Landroid/support/v7/a/bl;->a:Landroid/support/v7/a/bj;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/support/v7/a/bj;->a(Landroid/support/v7/a/bj;Landroid/support/v7/view/l;)Landroid/support/v7/view/l;

    .line 156
    iget-object v0, p0, Landroid/support/v7/a/bl;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->c(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContainer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/ActionBarContainer;->requestLayout()V

    .line 157
    return-void
.end method
