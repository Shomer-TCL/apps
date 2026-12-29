.class Landroid/support/v7/a/bf;
.super Landroid/support/v7/a/a;
.source "SourceFile"


# instance fields
.field private a:Landroid/support/v7/widget/bm;

.field private b:Landroid/view/Window$Callback;

.field private c:Z

.field private d:Z

.field private e:Ljava/util/ArrayList;

.field private final f:Ljava/lang/Runnable;


# direct methods
.method static synthetic a(Landroid/support/v7/a/bf;)Landroid/view/Window$Callback;
    .locals 1

    .prologue
    .line 46
    iget-object v0, p0, Landroid/support/v7/a/bf;->b:Landroid/view/Window$Callback;

    return-object v0
.end method

.method static synthetic b(Landroid/support/v7/a/bf;)Landroid/support/v7/widget/bm;
    .locals 1

    .prologue
    .line 46
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    return-object v0
.end method

.method private g()Landroid/view/Menu;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 573
    iget-boolean v0, p0, Landroid/support/v7/a/bf;->c:Z

    if-nez v0, :cond_0

    .line 574
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    new-instance v1, Landroid/support/v7/a/bh;

    invoke-direct {v1, p0, v3}, Landroid/support/v7/a/bh;-><init>(Landroid/support/v7/a/bf;Landroid/support/v7/a/bg;)V

    new-instance v2, Landroid/support/v7/a/bi;

    invoke-direct {v2, p0, v3}, Landroid/support/v7/a/bi;-><init>(Landroid/support/v7/a/bf;Landroid/support/v7/a/bg;)V

    invoke-interface {v0, v1, v2}, Landroid/support/v7/widget/bm;->a(Landroid/support/v7/view/menu/y;Landroid/support/v7/view/menu/j;)V

    .line 576
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/support/v7/a/bf;->c:Z

    .line 578
    :cond_0
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->r()Landroid/view/Menu;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()I
    .locals 1

    .prologue
    .line 316
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->o()I

    move-result v0

    return v0
.end method

.method public a(F)V
    .locals 1

    .prologue
    .line 140
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->a()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/support/v4/view/bv;->c(Landroid/view/View;F)V

    .line 141
    return-void
.end method

.method public a(I)V
    .locals 2

    .prologue
    .line 200
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->p()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 205
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setSelectedNavigationIndex not valid for current navigation mode"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 202
    :pswitch_0
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0, p1}, Landroid/support/v7/widget/bm;->e(I)V

    .line 208
    return-void

    .line 200
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public a(II)V
    .locals 4

    .prologue
    .line 252
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->o()I

    move-result v0

    .line 253
    iget-object v1, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    and-int v2, p1, p2

    xor-int/lit8 v3, p2, -0x1

    and-int/2addr v0, v3

    or-int/2addr v0, v2

    invoke-interface {v1, v0}, Landroid/support/v7/widget/bm;->c(I)V

    .line 254
    return-void
.end method

.method public a(Landroid/content/res/Configuration;)V
    .locals 0

    .prologue
    .line 190
    invoke-super {p0, p1}, Landroid/support/v7/a/a;->a(Landroid/content/res/Configuration;)V

    .line 191
    return-void
.end method

.method public a(Landroid/support/v7/a/d;)V
    .locals 2

    .prologue
    .line 327
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Tabs are not supported in toolbar action bars"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public a(Ljava/lang/CharSequence;)V
    .locals 1

    .prologue
    .line 232
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0, p1}, Landroid/support/v7/widget/bm;->a(Ljava/lang/CharSequence;)V

    .line 233
    return-void
.end method

.method public a(Z)V
    .locals 2

    .prologue
    const/4 v1, 0x4

    .line 268
    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p0, v0, v1}, Landroid/support/v7/a/bf;->a(II)V

    .line 269
    return-void

    .line 268
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public a(ILandroid/view/KeyEvent;)Z
    .locals 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 464
    invoke-direct {p0}, Landroid/support/v7/a/bf;->g()Landroid/view/Menu;

    move-result-object v3

    .line 465
    if-eqz v3, :cond_0

    .line 466
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v0

    :goto_0
    invoke-static {v0}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object v0

    .line 468
    invoke-virtual {v0}, Landroid/view/KeyCharacterMap;->getKeyboardType()I

    move-result v0

    if-eq v0, v1, :cond_2

    move v0, v1

    :goto_1
    invoke-interface {v3, v0}, Landroid/view/Menu;->setQwertyMode(Z)V

    .line 469
    invoke-interface {v3, p1, p2, v2}, Landroid/view/Menu;->performShortcut(ILandroid/view/KeyEvent;I)Z

    .line 474
    :cond_0
    return v1

    .line 466
    :cond_1
    const/4 v0, -0x1

    goto :goto_0

    :cond_2
    move v0, v2

    .line 468
    goto :goto_1
.end method

.method public b()Landroid/support/v7/a/d;
    .locals 2

    .prologue
    .line 321
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Tabs are not supported in toolbar action bars"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public b(I)V
    .locals 2

    .prologue
    .line 308
    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 309
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Tabs not supported in this configuration"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 311
    :cond_0
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0, p1}, Landroid/support/v7/widget/bm;->d(I)V

    .line 312
    return-void
.end method

.method public b(Z)V
    .locals 0

    .prologue
    .line 136
    return-void
.end method

.method public c()Landroid/content/Context;
    .locals 1

    .prologue
    .line 150
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->b()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public d(Z)V
    .locals 0

    .prologue
    .line 176
    return-void
.end method

.method public d()Z
    .locals 2

    .prologue
    .line 421
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->a()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Landroid/support/v7/a/bf;->f:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 422
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->a()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Landroid/support/v7/a/bf;->f:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Landroid/support/v4/view/bv;->a(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 423
    const/4 v0, 0x1

    return v0
.end method

.method public e(Z)V
    .locals 0

    .prologue
    .line 186
    return-void
.end method

.method public e()Z
    .locals 1

    .prologue
    .line 428
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 429
    iget-object v0, p0, Landroid/support/v7/a/bf;->a:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->d()V

    .line 430
    const/4 v0, 0x1

    .line 432
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method f()V
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 436
    invoke-direct {p0}, Landroid/support/v7/a/bf;->g()Landroid/view/Menu;

    move-result-object v1

    .line 437
    instance-of v2, v1, Landroid/support/v7/view/menu/i;

    if-eqz v2, :cond_4

    move-object v0, v1

    check-cast v0, Landroid/support/v7/view/menu/i;

    move-object v2, v0

    .line 438
    :goto_0
    if-eqz v2, :cond_0

    .line 439
    invoke-virtual {v2}, Landroid/support/v7/view/menu/i;->g()V

    .line 442
    :cond_0
    :try_start_0
    invoke-interface {v1}, Landroid/view/Menu;->clear()V

    .line 443
    iget-object v0, p0, Landroid/support/v7/a/bf;->b:Landroid/view/Window$Callback;

    const/4 v3, 0x0

    invoke-interface {v0, v3, v1}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroid/support/v7/a/bf;->b:Landroid/view/Window$Callback;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-interface {v0, v3, v4, v1}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 445
    :cond_1
    invoke-interface {v1}, Landroid/view/Menu;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 448
    :cond_2
    if-eqz v2, :cond_3

    .line 449
    invoke-virtual {v2}, Landroid/support/v7/view/menu/i;->h()V

    .line 452
    :cond_3
    return-void

    :cond_4
    move-object v2, v0

    .line 437
    goto :goto_0

    .line 448
    :catchall_0
    move-exception v0

    if-eqz v2, :cond_5

    .line 449
    invoke-virtual {v2}, Landroid/support/v7/view/menu/i;->h()V

    :cond_5
    throw v0
.end method

.method public f(Z)V
    .locals 3

    .prologue
    .line 486
    iget-boolean v0, p0, Landroid/support/v7/a/bf;->d:Z

    if-ne p1, v0, :cond_1

    .line 495
    :cond_0
    return-void

    .line 489
    :cond_1
    iput-boolean p1, p0, Landroid/support/v7/a/bf;->d:Z

    .line 491
    iget-object v0, p0, Landroid/support/v7/a/bf;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 492
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v2, :cond_0

    .line 493
    iget-object v0, p0, Landroid/support/v7/a/bf;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v7/a/c;

    invoke-interface {v0, p1}, Landroid/support/v7/a/c;->a(Z)V

    .line 492
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method
