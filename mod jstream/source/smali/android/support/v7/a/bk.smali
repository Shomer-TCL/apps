.class Landroid/support/v7/a/bk;
.super Landroid/support/v4/view/ep;
.source "SourceFile"


# instance fields
.field final synthetic a:Landroid/support/v7/a/bj;


# direct methods
.method constructor <init>(Landroid/support/v7/a/bj;)V
    .locals 0

    .prologue
    .line 135
    iput-object p1, p0, Landroid/support/v7/a/bk;->a:Landroid/support/v7/a/bj;

    invoke-direct {p0}, Landroid/support/v4/view/ep;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Landroid/view/View;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 138
    iget-object v0, p0, Landroid/support/v7/a/bk;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->a(Landroid/support/v7/a/bj;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroid/support/v7/a/bk;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->b(Landroid/support/v7/a/bj;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 139
    iget-object v0, p0, Landroid/support/v7/a/bk;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->b(Landroid/support/v7/a/bj;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/support/v4/view/bv;->a(Landroid/view/View;F)V

    .line 140
    iget-object v0, p0, Landroid/support/v7/a/bk;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->c(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContainer;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/support/v4/view/bv;->a(Landroid/view/View;F)V

    .line 142
    :cond_0
    iget-object v0, p0, Landroid/support/v7/a/bk;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->c(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContainer;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ActionBarContainer;->setVisibility(I)V

    .line 143
    iget-object v0, p0, Landroid/support/v7/a/bk;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->c(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContainer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ActionBarContainer;->setTransitioning(Z)V

    .line 144
    iget-object v0, p0, Landroid/support/v7/a/bk;->a:Landroid/support/v7/a/bj;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/support/v7/a/bj;->a(Landroid/support/v7/a/bj;Landroid/support/v7/view/l;)Landroid/support/v7/view/l;

    .line 145
    iget-object v0, p0, Landroid/support/v7/a/bk;->a:Landroid/support/v7/a/bj;

    invoke-virtual {v0}, Landroid/support/v7/a/bj;->f()V

    .line 146
    iget-object v0, p0, Landroid/support/v7/a/bk;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->d(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarOverlayLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 147
    iget-object v0, p0, Landroid/support/v7/a/bk;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->d(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarOverlayLayout;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/view/bv;->k(Landroid/view/View;)V

    .line 149
    :cond_1
    return-void
.end method
