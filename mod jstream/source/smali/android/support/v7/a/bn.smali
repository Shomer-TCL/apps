.class public Landroid/support/v7/a/bn;
.super Landroid/support/v7/view/b;
.source "SourceFile"

# interfaces
.implements Landroid/support/v7/view/menu/j;


# instance fields
.field final synthetic a:Landroid/support/v7/a/bj;

.field private final b:Landroid/content/Context;

.field private final c:Landroid/support/v7/view/menu/i;

.field private d:Landroid/support/v7/view/c;

.field private e:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(Landroid/support/v7/a/bj;Landroid/content/Context;Landroid/support/v7/view/c;)V
    .locals 2

    .prologue
    .line 939
    iput-object p1, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-direct {p0}, Landroid/support/v7/view/b;-><init>()V

    .line 940
    iput-object p2, p0, Landroid/support/v7/a/bn;->b:Landroid/content/Context;

    .line 941
    iput-object p3, p0, Landroid/support/v7/a/bn;->d:Landroid/support/v7/view/c;

    .line 942
    new-instance v0, Landroid/support/v7/view/menu/i;

    invoke-direct {v0, p2}, Landroid/support/v7/view/menu/i;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v7/view/menu/i;->a(I)Landroid/support/v7/view/menu/i;

    move-result-object v0

    iput-object v0, p0, Landroid/support/v7/a/bn;->c:Landroid/support/v7/view/menu/i;

    .line 944
    iget-object v0, p0, Landroid/support/v7/a/bn;->c:Landroid/support/v7/view/menu/i;

    invoke-virtual {v0, p0}, Landroid/support/v7/view/menu/i;->a(Landroid/support/v7/view/menu/j;)V

    .line 945
    return-void
.end method


# virtual methods
.method public a()Landroid/view/MenuInflater;
    .locals 2

    .prologue
    .line 949
    new-instance v0, Landroid/support/v7/view/i;

    iget-object v1, p0, Landroid/support/v7/a/bn;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/support/v7/view/i;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public a(I)V
    .locals 1

    .prologue
    .line 1032
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->i(Landroid/support/v7/a/bj;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/support/v7/a/bn;->b(Ljava/lang/CharSequence;)V

    .line 1033
    return-void
.end method

.method public a(Landroid/support/v7/view/menu/i;)V
    .locals 1

    .prologue
    .line 1094
    iget-object v0, p0, Landroid/support/v7/a/bn;->d:Landroid/support/v7/view/c;

    if-nez v0, :cond_0

    .line 1099
    :goto_0
    return-void

    .line 1097
    :cond_0
    invoke-virtual {p0}, Landroid/support/v7/a/bn;->d()V

    .line 1098
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->g(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/ActionBarContextView;->a()Z

    goto :goto_0
.end method

.method public a(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 1016
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->g(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/ActionBarContextView;->setCustomView(Landroid/view/View;)V

    .line 1017
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/support/v7/a/bn;->e:Ljava/lang/ref/WeakReference;

    .line 1018
    return-void
.end method

.method public a(Ljava/lang/CharSequence;)V
    .locals 1

    .prologue
    .line 1022
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->g(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/ActionBarContextView;->setSubtitle(Ljava/lang/CharSequence;)V

    .line 1023
    return-void
.end method

.method public a(Z)V
    .locals 1

    .prologue
    .line 1052
    invoke-super {p0, p1}, Landroid/support/v7/view/b;->a(Z)V

    .line 1053
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->g(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/ActionBarContextView;->setTitleOptional(Z)V

    .line 1054
    return-void
.end method

.method public a(Landroid/support/v7/view/menu/i;Landroid/view/MenuItem;)Z
    .locals 1

    .prologue
    .line 1067
    iget-object v0, p0, Landroid/support/v7/a/bn;->d:Landroid/support/v7/view/c;

    if-eqz v0, :cond_0

    .line 1068
    iget-object v0, p0, Landroid/support/v7/a/bn;->d:Landroid/support/v7/view/c;

    invoke-interface {v0, p0, p2}, Landroid/support/v7/view/c;->a(Landroid/support/v7/view/b;Landroid/view/MenuItem;)Z

    move-result v0

    .line 1070
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public b()Landroid/view/Menu;
    .locals 1

    .prologue
    .line 954
    iget-object v0, p0, Landroid/support/v7/a/bn;->c:Landroid/support/v7/view/menu/i;

    return-object v0
.end method

.method public b(I)V
    .locals 1

    .prologue
    .line 1037
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->i(Landroid/support/v7/a/bj;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/support/v7/a/bn;->a(Ljava/lang/CharSequence;)V

    .line 1038
    return-void
.end method

.method public b(Ljava/lang/CharSequence;)V
    .locals 1

    .prologue
    .line 1027
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->g(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/ActionBarContextView;->setTitle(Ljava/lang/CharSequence;)V

    .line 1028
    return-void
.end method

.method public c()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 959
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    iget-object v0, v0, Landroid/support/v7/a/bj;->a:Landroid/support/v7/a/bn;

    if-eq v0, p0, :cond_0

    .line 986
    :goto_0
    return-void

    .line 968
    :cond_0
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->e(Landroid/support/v7/a/bj;)Z

    move-result v0

    iget-object v1, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v1}, Landroid/support/v7/a/bj;->f(Landroid/support/v7/a/bj;)Z

    move-result v1

    invoke-static {v0, v1, v2}, Landroid/support/v7/a/bj;->a(ZZZ)Z

    move-result v0

    if-nez v0, :cond_1

    .line 971
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    iput-object p0, v0, Landroid/support/v7/a/bj;->b:Landroid/support/v7/view/b;

    .line 972
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    iget-object v1, p0, Landroid/support/v7/a/bn;->d:Landroid/support/v7/view/c;

    iput-object v1, v0, Landroid/support/v7/a/bj;->c:Landroid/support/v7/view/c;

    .line 976
    :goto_1
    iput-object v3, p0, Landroid/support/v7/a/bn;->d:Landroid/support/v7/view/c;

    .line 977
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-virtual {v0, v2}, Landroid/support/v7/a/bj;->j(Z)V

    .line 980
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->g(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/ActionBarContextView;->b()V

    .line 981
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->h(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/bm;

    move-result-object v0

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->a()Landroid/view/ViewGroup;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->sendAccessibilityEvent(I)V

    .line 983
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->d(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarOverlayLayout;

    move-result-object v0

    iget-object v1, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    iget-boolean v1, v1, Landroid/support/v7/a/bj;->d:Z

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ActionBarOverlayLayout;->setHideOnContentScrollEnabled(Z)V

    .line 985
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    iput-object v3, v0, Landroid/support/v7/a/bj;->a:Landroid/support/v7/a/bn;

    goto :goto_0

    .line 974
    :cond_1
    iget-object v0, p0, Landroid/support/v7/a/bn;->d:Landroid/support/v7/view/c;

    invoke-interface {v0, p0}, Landroid/support/v7/view/c;->a(Landroid/support/v7/view/b;)V

    goto :goto_1
.end method

.method public d()V
    .locals 2

    .prologue
    .line 990
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    iget-object v0, v0, Landroid/support/v7/a/bj;->a:Landroid/support/v7/a/bn;

    if-eq v0, p0, :cond_0

    .line 1003
    :goto_0
    return-void

    .line 997
    :cond_0
    iget-object v0, p0, Landroid/support/v7/a/bn;->c:Landroid/support/v7/view/menu/i;

    invoke-virtual {v0}, Landroid/support/v7/view/menu/i;->g()V

    .line 999
    :try_start_0
    iget-object v0, p0, Landroid/support/v7/a/bn;->d:Landroid/support/v7/view/c;

    iget-object v1, p0, Landroid/support/v7/a/bn;->c:Landroid/support/v7/view/menu/i;

    invoke-interface {v0, p0, v1}, Landroid/support/v7/view/c;->b(Landroid/support/v7/view/b;Landroid/view/Menu;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1001
    iget-object v0, p0, Landroid/support/v7/a/bn;->c:Landroid/support/v7/view/menu/i;

    invoke-virtual {v0}, Landroid/support/v7/view/menu/i;->h()V

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Landroid/support/v7/a/bn;->c:Landroid/support/v7/view/menu/i;

    invoke-virtual {v1}, Landroid/support/v7/view/menu/i;->h()V

    throw v0
.end method

.method public e()Z
    .locals 2

    .prologue
    .line 1006
    iget-object v0, p0, Landroid/support/v7/a/bn;->c:Landroid/support/v7/view/menu/i;

    invoke-virtual {v0}, Landroid/support/v7/view/menu/i;->g()V

    .line 1008
    :try_start_0
    iget-object v0, p0, Landroid/support/v7/a/bn;->d:Landroid/support/v7/view/c;

    iget-object v1, p0, Landroid/support/v7/a/bn;->c:Landroid/support/v7/view/menu/i;

    invoke-interface {v0, p0, v1}, Landroid/support/v7/view/c;->a(Landroid/support/v7/view/b;Landroid/view/Menu;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    .line 1010
    iget-object v1, p0, Landroid/support/v7/a/bn;->c:Landroid/support/v7/view/menu/i;

    invoke-virtual {v1}, Landroid/support/v7/view/menu/i;->h()V

    return v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Landroid/support/v7/a/bn;->c:Landroid/support/v7/view/menu/i;

    invoke-virtual {v1}, Landroid/support/v7/view/menu/i;->h()V

    throw v0
.end method

.method public f()Ljava/lang/CharSequence;
    .locals 1

    .prologue
    .line 1042
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->g(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/ActionBarContextView;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public g()Ljava/lang/CharSequence;
    .locals 1

    .prologue
    .line 1047
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->g(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/ActionBarContextView;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public h()Z
    .locals 1

    .prologue
    .line 1058
    iget-object v0, p0, Landroid/support/v7/a/bn;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->g(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/widget/ActionBarContextView;->d()Z

    move-result v0

    return v0
.end method

.method public i()Landroid/view/View;
    .locals 1

    .prologue
    .line 1063
    iget-object v0, p0, Landroid/support/v7/a/bn;->e:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroid/support/v7/a/bn;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
