.class public Landroid/support/v7/a/bj;
.super Landroid/support/v7/a/a;
.source "SourceFile"

# interfaces
.implements Landroid/support/v7/widget/i;


# static fields
.field static final synthetic h:Z

.field private static final i:Landroid/view/animation/Interpolator;

.field private static final j:Landroid/view/animation/Interpolator;

.field private static final k:Z


# instance fields
.field private A:Ljava/util/ArrayList;

.field private B:Z

.field private C:I

.field private D:Z

.field private E:Z

.field private F:Z

.field private G:Z

.field private H:Z

.field private I:Landroid/support/v7/view/l;

.field private J:Z

.field a:Landroid/support/v7/a/bn;

.field b:Landroid/support/v7/view/b;

.field c:Landroid/support/v7/view/c;

.field d:Z

.field final e:Landroid/support/v4/view/eo;

.field final f:Landroid/support/v4/view/eo;

.field final g:Landroid/support/v4/view/eq;

.field private l:Landroid/content/Context;

.field private m:Landroid/content/Context;

.field private n:Landroid/app/Activity;

.field private o:Landroid/app/Dialog;

.field private p:Landroid/support/v7/widget/ActionBarOverlayLayout;

.field private q:Landroid/support/v7/widget/ActionBarContainer;

.field private r:Landroid/support/v7/widget/bm;

.field private s:Landroid/support/v7/widget/ActionBarContextView;

.field private t:Landroid/view/View;

.field private u:Landroid/support/v7/widget/ci;

.field private v:Ljava/util/ArrayList;

.field private w:Landroid/support/v7/a/bo;

.field private x:I

.field private y:Z

.field private z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 73
    const-class v0, Landroid/support/v7/a/bj;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    sput-boolean v0, Landroid/support/v7/a/bj;->h:Z

    .line 77
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    sput-object v0, Landroid/support/v7/a/bj;->i:Landroid/view/animation/Interpolator;

    .line 78
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    sput-object v0, Landroid/support/v7/a/bj;->j:Landroid/view/animation/Interpolator;

    .line 83
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xe

    if-lt v0, v3, :cond_1

    :goto_1
    sput-boolean v1, Landroid/support/v7/a/bj;->k:Z

    return-void

    :cond_0
    move v0, v2

    .line 73
    goto :goto_0

    :cond_1
    move v1, v2

    .line 83
    goto :goto_1
.end method

.method public constructor <init>(Landroid/app/Activity;Z)V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 169
    invoke-direct {p0}, Landroid/support/v7/a/a;-><init>()V

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/support/v7/a/bj;->v:Ljava/util/ArrayList;

    .line 100
    const/4 v0, -0x1

    iput v0, p0, Landroid/support/v7/a/bj;->x:I

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/support/v7/a/bj;->A:Ljava/util/ArrayList;

    .line 120
    const/4 v0, 0x0

    iput v0, p0, Landroid/support/v7/a/bj;->C:I

    .line 122
    iput-boolean v1, p0, Landroid/support/v7/a/bj;->D:Z

    .line 127
    iput-boolean v1, p0, Landroid/support/v7/a/bj;->H:Z

    .line 135
    new-instance v0, Landroid/support/v7/a/bk;

    invoke-direct {v0, p0}, Landroid/support/v7/a/bk;-><init>(Landroid/support/v7/a/bj;)V

    iput-object v0, p0, Landroid/support/v7/a/bj;->e:Landroid/support/v4/view/eo;

    .line 152
    new-instance v0, Landroid/support/v7/a/bl;

    invoke-direct {v0, p0}, Landroid/support/v7/a/bl;-><init>(Landroid/support/v7/a/bj;)V

    iput-object v0, p0, Landroid/support/v7/a/bj;->f:Landroid/support/v4/view/eo;

    .line 160
    new-instance v0, Landroid/support/v7/a/bm;

    invoke-direct {v0, p0}, Landroid/support/v7/a/bm;-><init>(Landroid/support/v7/a/bj;)V

    iput-object v0, p0, Landroid/support/v7/a/bj;->g:Landroid/support/v4/view/eq;

    .line 170
    iput-object p1, p0, Landroid/support/v7/a/bj;->n:Landroid/app/Activity;

    .line 171
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 172
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 173
    invoke-direct {p0, v0}, Landroid/support/v7/a/bj;->a(Landroid/view/View;)V

    .line 174
    if-nez p2, :cond_0

    .line 175
    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/support/v7/a/bj;->t:Landroid/view/View;

    .line 177
    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/app/Dialog;)V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 179
    invoke-direct {p0}, Landroid/support/v7/a/a;-><init>()V

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/support/v7/a/bj;->v:Ljava/util/ArrayList;

    .line 100
    const/4 v0, -0x1

    iput v0, p0, Landroid/support/v7/a/bj;->x:I

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/support/v7/a/bj;->A:Ljava/util/ArrayList;

    .line 120
    const/4 v0, 0x0

    iput v0, p0, Landroid/support/v7/a/bj;->C:I

    .line 122
    iput-boolean v1, p0, Landroid/support/v7/a/bj;->D:Z

    .line 127
    iput-boolean v1, p0, Landroid/support/v7/a/bj;->H:Z

    .line 135
    new-instance v0, Landroid/support/v7/a/bk;

    invoke-direct {v0, p0}, Landroid/support/v7/a/bk;-><init>(Landroid/support/v7/a/bj;)V

    iput-object v0, p0, Landroid/support/v7/a/bj;->e:Landroid/support/v4/view/eo;

    .line 152
    new-instance v0, Landroid/support/v7/a/bl;

    invoke-direct {v0, p0}, Landroid/support/v7/a/bl;-><init>(Landroid/support/v7/a/bj;)V

    iput-object v0, p0, Landroid/support/v7/a/bj;->f:Landroid/support/v4/view/eo;

    .line 160
    new-instance v0, Landroid/support/v7/a/bm;

    invoke-direct {v0, p0}, Landroid/support/v7/a/bm;-><init>(Landroid/support/v7/a/bj;)V

    iput-object v0, p0, Landroid/support/v7/a/bj;->g:Landroid/support/v4/view/eq;

    .line 180
    iput-object p1, p0, Landroid/support/v7/a/bj;->o:Landroid/app/Dialog;

    .line 181
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/support/v7/a/bj;->a(Landroid/view/View;)V

    .line 182
    return-void
.end method

.method static synthetic a(Landroid/support/v7/a/bj;Landroid/support/v7/view/l;)Landroid/support/v7/view/l;
    .locals 0

    .prologue
    .line 73
    iput-object p1, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    return-object p1
.end method

.method private a(Landroid/support/v7/a/d;I)V
    .locals 3

    .prologue
    .line 510
    check-cast p1, Landroid/support/v7/a/bo;

    .line 511
    invoke-virtual {p1}, Landroid/support/v7/a/bo;->g()Landroid/support/v7/a/e;

    move-result-object v0

    .line 513
    if-nez v0, :cond_0

    .line 514
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Action Bar Tab must have a Callback"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 517
    :cond_0
    invoke-virtual {p1, p2}, Landroid/support/v7/a/bo;->a(I)V

    .line 518
    iget-object v0, p0, Landroid/support/v7/a/bj;->v:Ljava/util/ArrayList;

    invoke-virtual {v0, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 520
    iget-object v0, p0, Landroid/support/v7/a/bj;->v:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 521
    add-int/lit8 v0, p2, 0x1

    move v1, v0

    :goto_0
    if-ge v1, v2, :cond_1

    .line 522
    iget-object v0, p0, Landroid/support/v7/a/bj;->v:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v7/a/bo;

    invoke-virtual {v0, v1}, Landroid/support/v7/a/bo;->a(I)V

    .line 521
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 524
    :cond_1
    return-void
.end method

.method private a(Landroid/view/View;)V
    .locals 6

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 194
    sget v0, Landroid/support/v7/b/g;->decor_content_parent:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/ActionBarOverlayLayout;

    iput-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    .line 195
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    if-eqz v0, :cond_0

    .line 196
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    invoke-virtual {v0, p0}, Landroid/support/v7/widget/ActionBarOverlayLayout;->setActionBarVisibilityCallback(Landroid/support/v7/widget/i;)V

    .line 198
    :cond_0
    sget v0, Landroid/support/v7/b/g;->action_bar:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/support/v7/a/bj;->b(Landroid/view/View;)Landroid/support/v7/widget/bm;

    move-result-object v0

    iput-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    .line 199
    sget v0, Landroid/support/v7/b/g;->action_context_bar:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/ActionBarContextView;

    iput-object v0, p0, Landroid/support/v7/a/bj;->s:Landroid/support/v7/widget/ActionBarContextView;

    .line 201
    sget v0, Landroid/support/v7/b/g;->action_bar_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/ActionBarContainer;

    iput-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    .line 204
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroid/support/v7/a/bj;->s:Landroid/support/v7/widget/ActionBarContextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    if-nez v0, :cond_2

    .line 205
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " can only be used "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "with a compatible window decor layout"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 209
    :cond_2
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->b()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Landroid/support/v7/a/bj;->l:Landroid/content/Context;

    .line 212
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->o()I

    move-result v0

    .line 213
    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_7

    move v0, v2

    .line 214
    :goto_0
    if-eqz v0, :cond_3

    .line 215
    iput-boolean v2, p0, Landroid/support/v7/a/bj;->y:Z

    .line 218
    :cond_3
    iget-object v3, p0, Landroid/support/v7/a/bj;->l:Landroid/content/Context;

    invoke-static {v3}, Landroid/support/v7/view/a;->a(Landroid/content/Context;)Landroid/support/v7/view/a;

    move-result-object v3

    .line 219
    invoke-virtual {v3}, Landroid/support/v7/view/a;->f()Z

    move-result v4

    if-nez v4, :cond_4

    if-eqz v0, :cond_8

    :cond_4
    move v0, v2

    :goto_1
    invoke-virtual {p0, v0}, Landroid/support/v7/a/bj;->b(Z)V

    .line 220
    invoke-virtual {v3}, Landroid/support/v7/view/a;->d()Z

    move-result v0

    invoke-direct {p0, v0}, Landroid/support/v7/a/bj;->k(Z)V

    .line 222
    iget-object v0, p0, Landroid/support/v7/a/bj;->l:Landroid/content/Context;

    const/4 v3, 0x0

    sget-object v4, Landroid/support/v7/b/l;->ActionBar:[I

    sget v5, Landroid/support/v7/b/b;->actionBarStyle:I

    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 225
    sget v3, Landroid/support/v7/b/l;->ActionBar_hideOnContentScroll:I

    invoke-virtual {v0, v3, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 226
    invoke-virtual {p0, v2}, Landroid/support/v7/a/bj;->c(Z)V

    .line 228
    :cond_5
    sget v2, Landroid/support/v7/b/l;->ActionBar_elevation:I

    invoke-virtual {v0, v2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    .line 229
    if-eqz v1, :cond_6

    .line 230
    int-to-float v1, v1

    invoke-virtual {p0, v1}, Landroid/support/v7/a/bj;->a(F)V

    .line 232
    :cond_6
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 233
    return-void

    :cond_7
    move v0, v1

    .line 213
    goto :goto_0

    :cond_8
    move v0, v1

    .line 219
    goto :goto_1
.end method

.method static synthetic a(Landroid/support/v7/a/bj;)Z
    .locals 1

    .prologue
    .line 73
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->D:Z

    return v0
.end method

.method static synthetic a(ZZZ)Z
    .locals 1

    .prologue
    .line 73
    invoke-static {p0, p1, p2}, Landroid/support/v7/a/bj;->b(ZZZ)Z

    move-result v0

    return v0
.end method

.method private b(Landroid/view/View;)Landroid/support/v7/widget/bm;
    .locals 3

    .prologue
    .line 236
    instance-of v0, p1, Landroid/support/v7/widget/bm;

    if-eqz v0, :cond_0

    .line 237
    check-cast p1, Landroid/support/v7/widget/bm;

    .line 239
    :goto_0
    return-object p1

    .line 238
    :cond_0
    instance-of v0, p1, Landroid/support/v7/widget/Toolbar;

    if-eqz v0, :cond_1

    .line 239
    check-cast p1, Landroid/support/v7/widget/Toolbar;

    invoke-virtual {p1}, Landroid/support/v7/widget/Toolbar;->getWrapper()Landroid/support/v7/widget/bm;

    move-result-object p1

    goto :goto_0

    .line 241
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t make a decor toolbar out of "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    const-string v0, "null"

    goto :goto_1
.end method

.method static synthetic b(Landroid/support/v7/a/bj;)Landroid/view/View;
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Landroid/support/v7/a/bj;->t:Landroid/view/View;

    return-object v0
.end method

.method private static b(ZZZ)Z
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 723
    if-eqz p2, :cond_1

    .line 728
    :cond_0
    :goto_0
    return v0

    .line 725
    :cond_1
    if-nez p0, :cond_2

    if-eqz p1, :cond_0

    .line 726
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static synthetic c(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContainer;
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    return-object v0
.end method

.method static synthetic d(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarOverlayLayout;
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    return-object v0
.end method

.method static synthetic e(Landroid/support/v7/a/bj;)Z
    .locals 1

    .prologue
    .line 73
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->E:Z

    return v0
.end method

.method static synthetic f(Landroid/support/v7/a/bj;)Z
    .locals 1

    .prologue
    .line 73
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->F:Z

    return v0
.end method

.method static synthetic g(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ActionBarContextView;
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Landroid/support/v7/a/bj;->s:Landroid/support/v7/widget/ActionBarContextView;

    return-object v0
.end method

.method static synthetic h(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/bm;
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    return-object v0
.end method

.method static synthetic i(Landroid/support/v7/a/bj;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Landroid/support/v7/a/bj;->l:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic j(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ci;
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    return-object v0
.end method

.method private k(Z)V
    .locals 5

    .prologue
    const/4 v3, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 261
    iput-boolean p1, p0, Landroid/support/v7/a/bj;->B:Z

    .line 263
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->B:Z

    if-nez v0, :cond_1

    .line 264
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0, v3}, Landroid/support/v7/widget/bm;->a(Landroid/support/v7/widget/ci;)V

    .line 265
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    iget-object v3, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    invoke-virtual {v0, v3}, Landroid/support/v7/widget/ActionBarContainer;->setTabContainer(Landroid/support/v7/widget/ci;)V

    .line 270
    :goto_0
    invoke-virtual {p0}, Landroid/support/v7/a/bj;->g()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    move v0, v1

    .line 271
    :goto_1
    iget-object v3, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    if-eqz v3, :cond_0

    .line 272
    if-eqz v0, :cond_3

    .line 273
    iget-object v3, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    invoke-virtual {v3, v2}, Landroid/support/v7/widget/ci;->setVisibility(I)V

    .line 274
    iget-object v3, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    if-eqz v3, :cond_0

    .line 275
    iget-object v3, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    invoke-static {v3}, Landroid/support/v4/view/bv;->k(Landroid/view/View;)V

    .line 281
    :cond_0
    :goto_2
    iget-object v4, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    iget-boolean v3, p0, Landroid/support/v7/a/bj;->B:Z

    if-nez v3, :cond_4

    if-eqz v0, :cond_4

    move v3, v1

    :goto_3
    invoke-interface {v4, v3}, Landroid/support/v7/widget/bm;->a(Z)V

    .line 282
    iget-object v3, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    iget-boolean v4, p0, Landroid/support/v7/a/bj;->B:Z

    if-nez v4, :cond_5

    if-eqz v0, :cond_5

    :goto_4
    invoke-virtual {v3, v1}, Landroid/support/v7/widget/ActionBarOverlayLayout;->setHasNonEmbeddedTabs(Z)V

    .line 283
    return-void

    .line 267
    :cond_1
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-virtual {v0, v3}, Landroid/support/v7/widget/ActionBarContainer;->setTabContainer(Landroid/support/v7/widget/ci;)V

    .line 268
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    iget-object v3, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    invoke-interface {v0, v3}, Landroid/support/v7/widget/bm;->a(Landroid/support/v7/widget/ci;)V

    goto :goto_0

    :cond_2
    move v0, v2

    .line 270
    goto :goto_1

    .line 278
    :cond_3
    iget-object v3, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/support/v7/widget/ci;->setVisibility(I)V

    goto :goto_2

    :cond_4
    move v3, v2

    .line 281
    goto :goto_3

    :cond_5
    move v1, v2

    .line 282
    goto :goto_4
.end method

.method private l(Z)V
    .locals 3

    .prologue
    .line 734
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->E:Z

    iget-boolean v1, p0, Landroid/support/v7/a/bj;->F:Z

    iget-boolean v2, p0, Landroid/support/v7/a/bj;->G:Z

    invoke-static {v0, v1, v2}, Landroid/support/v7/a/bj;->b(ZZZ)Z

    move-result v0

    .line 737
    if-eqz v0, :cond_1

    .line 738
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->H:Z

    if-nez v0, :cond_0

    .line 739
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/support/v7/a/bj;->H:Z

    .line 740
    invoke-virtual {p0, p1}, Landroid/support/v7/a/bj;->h(Z)V

    .line 748
    :cond_0
    :goto_0
    return-void

    .line 743
    :cond_1
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->H:Z

    if-eqz v0, :cond_0

    .line 744
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/support/v7/a/bj;->H:Z

    .line 745
    invoke-virtual {p0, p1}, Landroid/support/v7/a/bj;->i(Z)V

    goto :goto_0
.end method

.method private m()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 286
    iget-object v0, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    if-eqz v0, :cond_0

    .line 307
    :goto_0
    return-void

    .line 290
    :cond_0
    new-instance v0, Landroid/support/v7/widget/ci;

    iget-object v1, p0, Landroid/support/v7/a/bj;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/support/v7/widget/ci;-><init>(Landroid/content/Context;)V

    .line 292
    iget-boolean v1, p0, Landroid/support/v7/a/bj;->B:Z

    if-eqz v1, :cond_1

    .line 293
    invoke-virtual {v0, v3}, Landroid/support/v7/widget/ci;->setVisibility(I)V

    .line 294
    iget-object v1, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v1, v0}, Landroid/support/v7/widget/bm;->a(Landroid/support/v7/widget/ci;)V

    .line 306
    :goto_1
    iput-object v0, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    goto :goto_0

    .line 296
    :cond_1
    invoke-virtual {p0}, Landroid/support/v7/a/bj;->g()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    .line 297
    invoke-virtual {v0, v3}, Landroid/support/v7/widget/ci;->setVisibility(I)V

    .line 298
    iget-object v1, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    if-eqz v1, :cond_2

    .line 299
    iget-object v1, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    invoke-static {v1}, Landroid/support/v4/view/bv;->k(Landroid/view/View;)V

    .line 304
    :cond_2
    :goto_2
    iget-object v1, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/ActionBarContainer;->setTabContainer(Landroid/support/v7/widget/ci;)V

    goto :goto_1

    .line 302
    :cond_3
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ci;->setVisibility(I)V

    goto :goto_2
.end method

.method private n()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 651
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->G:Z

    if-nez v0, :cond_1

    .line 652
    iput-boolean v1, p0, Landroid/support/v7/a/bj;->G:Z

    .line 653
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    if-eqz v0, :cond_0

    .line 654
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ActionBarOverlayLayout;->setShowingForActionMode(Z)V

    .line 656
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/support/v7/a/bj;->l(Z)V

    .line 658
    :cond_1
    return-void
.end method

.method private o()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 676
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->G:Z

    if-eqz v0, :cond_1

    .line 677
    iput-boolean v1, p0, Landroid/support/v7/a/bj;->G:Z

    .line 678
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    if-eqz v0, :cond_0

    .line 679
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ActionBarOverlayLayout;->setShowingForActionMode(Z)V

    .line 681
    :cond_0
    invoke-direct {p0, v1}, Landroid/support/v7/a/bj;->l(Z)V

    .line 683
    :cond_1
    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    .prologue
    .line 487
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->o()I

    move-result v0

    return v0
.end method

.method public a(Landroid/support/v7/view/c;)Landroid/support/v7/view/b;
    .locals 3

    .prologue
    .line 491
    iget-object v0, p0, Landroid/support/v7/a/bj;->a:Landroid/support/v7/a/bn;

    if-eqz v0, :cond_0

    .line 492
    iget-object v0, p0, Landroid/support/v7/a/bj;->a:Landroid/support/v7/a/bn;

    invoke-virtual {v0}, Landroid/support/v7/a/bn;->c()V

    .line 495
    :cond_0
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ActionBarOverlayLayout;->setHideOnContentScrollEnabled(Z)V

    .line 496
    iget-object v0, p0, Landroid/support/v7/a/bj;->s:Landroid/support/v7/widget/ActionBarContextView;

    invoke-virtual {v0}, Landroid/support/v7/widget/ActionBarContextView;->c()V

    .line 497
    new-instance v0, Landroid/support/v7/a/bn;

    iget-object v1, p0, Landroid/support/v7/a/bj;->s:Landroid/support/v7/widget/ActionBarContextView;

    invoke-virtual {v1}, Landroid/support/v7/widget/ActionBarContextView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Landroid/support/v7/a/bn;-><init>(Landroid/support/v7/a/bj;Landroid/content/Context;Landroid/support/v7/view/c;)V

    .line 498
    invoke-virtual {v0}, Landroid/support/v7/a/bn;->e()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 499
    invoke-virtual {v0}, Landroid/support/v7/a/bn;->d()V

    .line 500
    iget-object v1, p0, Landroid/support/v7/a/bj;->s:Landroid/support/v7/widget/ActionBarContextView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/ActionBarContextView;->a(Landroid/support/v7/view/b;)V

    .line 501
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/support/v7/a/bj;->j(Z)V

    .line 502
    iget-object v1, p0, Landroid/support/v7/a/bj;->s:Landroid/support/v7/widget/ActionBarContextView;

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/ActionBarContextView;->sendAccessibilityEvent(I)V

    .line 503
    iput-object v0, p0, Landroid/support/v7/a/bj;->a:Landroid/support/v7/a/bn;

    .line 506
    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public a(F)V
    .locals 1

    .prologue
    .line 248
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-static {v0, p1}, Landroid/support/v4/view/bv;->c(Landroid/view/View;F)V

    .line 249
    return-void
.end method

.method public a(I)V
    .locals 2

    .prologue
    .line 402
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->p()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 410
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setSelectedNavigationIndex not valid for current navigation mode"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 404
    :pswitch_0
    iget-object v0, p0, Landroid/support/v7/a/bj;->v:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v7/a/d;

    invoke-virtual {p0, v0}, Landroid/support/v7/a/bj;->b(Landroid/support/v7/a/d;)V

    .line 413
    :goto_0
    return-void

    .line 407
    :pswitch_1
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0, p1}, Landroid/support/v7/widget/bm;->e(I)V

    goto :goto_0

    .line 402
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public a(II)V
    .locals 4

    .prologue
    .line 451
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->o()I

    move-result v0

    .line 452
    and-int/lit8 v1, p2, 0x4

    if-eqz v1, :cond_0

    .line 453
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/support/v7/a/bj;->y:Z

    .line 455
    :cond_0
    iget-object v1, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    and-int v2, p1, p2

    xor-int/lit8 v3, p2, -0x1

    and-int/2addr v0, v3

    or-int/2addr v0, v2

    invoke-interface {v1, v0}, Landroid/support/v7/widget/bm;->c(I)V

    .line 456
    return-void
.end method

.method public a(Landroid/content/res/Configuration;)V
    .locals 1

    .prologue
    .line 257
    iget-object v0, p0, Landroid/support/v7/a/bj;->l:Landroid/content/Context;

    invoke-static {v0}, Landroid/support/v7/view/a;->a(Landroid/content/Context;)Landroid/support/v7/view/a;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/view/a;->d()Z

    move-result v0

    invoke-direct {p0, v0}, Landroid/support/v7/a/bj;->k(Z)V

    .line 258
    return-void
.end method

.method public a(Landroid/support/v7/a/d;)V
    .locals 1

    .prologue
    .line 528
    iget-object v0, p0, Landroid/support/v7/a/bj;->v:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Landroid/support/v7/a/bj;->a(Landroid/support/v7/a/d;Z)V

    .line 529
    return-void
.end method

.method public a(Landroid/support/v7/a/d;Z)V
    .locals 1

    .prologue
    .line 538
    invoke-direct {p0}, Landroid/support/v7/a/bj;->m()V

    .line 539
    iget-object v0, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    invoke-virtual {v0, p1, p2}, Landroid/support/v7/widget/ci;->a(Landroid/support/v7/a/d;Z)V

    .line 540
    iget-object v0, p0, Landroid/support/v7/a/bj;->v:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {p0, p1, v0}, Landroid/support/v7/a/bj;->a(Landroid/support/v7/a/d;I)V

    .line 541
    if-eqz p2, :cond_0

    .line 542
    invoke-virtual {p0, p1}, Landroid/support/v7/a/bj;->b(Landroid/support/v7/a/d;)V

    .line 544
    :cond_0
    return-void
.end method

.method public a(Ljava/lang/CharSequence;)V
    .locals 1

    .prologue
    .line 436
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0, p1}, Landroid/support/v7/widget/bm;->a(Ljava/lang/CharSequence;)V

    .line 437
    return-void
.end method

.method public a(Z)V
    .locals 2

    .prologue
    const/4 v1, 0x4

    .line 373
    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p0, v0, v1}, Landroid/support/v7/a/bj;->a(II)V

    .line 374
    return-void

    .line 373
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public b()Landroid/support/v7/a/d;
    .locals 1

    .prologue
    .line 558
    new-instance v0, Landroid/support/v7/a/bo;

    invoke-direct {v0, p0}, Landroid/support/v7/a/bo;-><init>(Landroid/support/v7/a/bj;)V

    return-object v0
.end method

.method public b(I)V
    .locals 7

    .prologue
    const/4 v6, 0x2

    const/4 v1, 0x1

    const/4 v5, -0x1

    const/4 v2, 0x0

    .line 1274
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->p()I

    move-result v0

    .line 1275
    packed-switch v0, :pswitch_data_0

    .line 1282
    :goto_0
    if-eq v0, p1, :cond_0

    iget-boolean v0, p0, Landroid/support/v7/a/bj;->B:Z

    if-nez v0, :cond_0

    .line 1283
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    if-eqz v0, :cond_0

    .line 1284
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    invoke-static {v0}, Landroid/support/v4/view/bv;->k(Landroid/view/View;)V

    .line 1287
    :cond_0
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0, p1}, Landroid/support/v7/widget/bm;->d(I)V

    .line 1288
    packed-switch p1, :pswitch_data_1

    .line 1298
    :cond_1
    :goto_1
    iget-object v3, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    if-ne p1, v6, :cond_2

    iget-boolean v0, p0, Landroid/support/v7/a/bj;->B:Z

    if-nez v0, :cond_2

    move v0, v1

    :goto_2
    invoke-interface {v3, v0}, Landroid/support/v7/widget/bm;->a(Z)V

    .line 1299
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    if-ne p1, v6, :cond_3

    iget-boolean v3, p0, Landroid/support/v7/a/bj;->B:Z

    if-nez v3, :cond_3

    :goto_3
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ActionBarOverlayLayout;->setHasNonEmbeddedTabs(Z)V

    .line 1300
    return-void

    .line 1277
    :pswitch_0
    invoke-virtual {p0}, Landroid/support/v7/a/bj;->l()I

    move-result v3

    iput v3, p0, Landroid/support/v7/a/bj;->x:I

    .line 1278
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/support/v7/a/bj;->b(Landroid/support/v7/a/d;)V

    .line 1279
    iget-object v3, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/support/v7/widget/ci;->setVisibility(I)V

    goto :goto_0

    .line 1290
    :pswitch_1
    invoke-direct {p0}, Landroid/support/v7/a/bj;->m()V

    .line 1291
    iget-object v0, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/ci;->setVisibility(I)V

    .line 1292
    iget v0, p0, Landroid/support/v7/a/bj;->x:I

    if-eq v0, v5, :cond_1

    .line 1293
    iget v0, p0, Landroid/support/v7/a/bj;->x:I

    invoke-virtual {p0, v0}, Landroid/support/v7/a/bj;->a(I)V

    .line 1294
    iput v5, p0, Landroid/support/v7/a/bj;->x:I

    goto :goto_1

    :cond_2
    move v0, v2

    .line 1298
    goto :goto_2

    :cond_3
    move v1, v2

    .line 1299
    goto :goto_3

    .line 1275
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch

    .line 1288
    :pswitch_data_1
    .packed-switch 0x2
        :pswitch_1
    .end packed-switch
.end method

.method public b(Landroid/support/v7/a/d;)V
    .locals 3

    .prologue
    const/4 v1, -0x1

    .line 593
    invoke-virtual {p0}, Landroid/support/v7/a/bj;->g()I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    .line 594
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/support/v7/a/d;->a()I

    move-result v0

    :goto_0
    iput v0, p0, Landroid/support/v7/a/bj;->x:I

    .line 626
    :cond_0
    :goto_1
    return-void

    :cond_1
    move v0, v1

    .line 594
    goto :goto_0

    .line 599
    :cond_2
    iget-object v0, p0, Landroid/support/v7/a/bj;->n:Landroid/app/Activity;

    instance-of v0, v0, Landroid/support/v4/app/q;

    if-eqz v0, :cond_4

    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->a()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_4

    .line 601
    iget-object v0, p0, Landroid/support/v7/a/bj;->n:Landroid/app/Activity;

    check-cast v0, Landroid/support/v4/app/q;

    invoke-virtual {v0}, Landroid/support/v4/app/q;->g()Landroid/support/v4/app/x;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/x;->a()Landroid/support/v4/app/aj;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/aj;->a()Landroid/support/v4/app/aj;

    move-result-object v0

    .line 607
    :goto_2
    iget-object v2, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    if-ne v2, p1, :cond_5

    .line 608
    iget-object v1, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    if-eqz v1, :cond_3

    .line 609
    iget-object v1, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    invoke-virtual {v1}, Landroid/support/v7/a/bo;->g()Landroid/support/v7/a/e;

    move-result-object v1

    iget-object v2, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    invoke-interface {v1, v2, v0}, Landroid/support/v7/a/e;->c(Landroid/support/v7/a/d;Landroid/support/v4/app/aj;)V

    .line 610
    iget-object v1, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    invoke-virtual {p1}, Landroid/support/v7/a/d;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/ci;->a(I)V

    .line 623
    :cond_3
    :goto_3
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/support/v4/app/aj;->e()Z

    move-result v1

    if-nez v1, :cond_0

    .line 624
    invoke-virtual {v0}, Landroid/support/v4/app/aj;->b()I

    goto :goto_1

    .line 604
    :cond_4
    const/4 v0, 0x0

    goto :goto_2

    .line 613
    :cond_5
    iget-object v2, p0, Landroid/support/v7/a/bj;->u:Landroid/support/v7/widget/ci;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/support/v7/a/d;->a()I

    move-result v1

    :cond_6
    invoke-virtual {v2, v1}, Landroid/support/v7/widget/ci;->setTabSelected(I)V

    .line 614
    iget-object v1, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    if-eqz v1, :cond_7

    .line 615
    iget-object v1, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    invoke-virtual {v1}, Landroid/support/v7/a/bo;->g()Landroid/support/v7/a/e;

    move-result-object v1

    iget-object v2, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    invoke-interface {v1, v2, v0}, Landroid/support/v7/a/e;->b(Landroid/support/v7/a/d;Landroid/support/v4/app/aj;)V

    .line 617
    :cond_7
    check-cast p1, Landroid/support/v7/a/bo;

    iput-object p1, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    .line 618
    iget-object v1, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    if-eqz v1, :cond_3

    .line 619
    iget-object v1, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    invoke-virtual {v1}, Landroid/support/v7/a/bo;->g()Landroid/support/v7/a/e;

    move-result-object v1

    iget-object v2, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    invoke-interface {v1, v2, v0}, Landroid/support/v7/a/e;->a(Landroid/support/v7/a/d;Landroid/support/v4/app/aj;)V

    goto :goto_3
.end method

.method public b(Z)V
    .locals 1

    .prologue
    .line 388
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0, p1}, Landroid/support/v7/widget/bm;->b(Z)V

    .line 389
    return-void
.end method

.method public c()Landroid/content/Context;
    .locals 4

    .prologue
    .line 868
    iget-object v0, p0, Landroid/support/v7/a/bj;->m:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 869
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 870
    iget-object v1, p0, Landroid/support/v7/a/bj;->l:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    .line 871
    sget v2, Landroid/support/v7/b/b;->actionBarWidgetTheme:I

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 872
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    .line 874
    if-eqz v0, :cond_1

    .line 875
    new-instance v1, Landroid/view/ContextThemeWrapper;

    iget-object v2, p0, Landroid/support/v7/a/bj;->l:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Landroid/support/v7/a/bj;->m:Landroid/content/Context;

    .line 880
    :cond_0
    :goto_0
    iget-object v0, p0, Landroid/support/v7/a/bj;->m:Landroid/content/Context;

    return-object v0

    .line 877
    :cond_1
    iget-object v0, p0, Landroid/support/v7/a/bj;->l:Landroid/content/Context;

    iput-object v0, p0, Landroid/support/v7/a/bj;->m:Landroid/content/Context;

    goto :goto_0
.end method

.method public c(I)V
    .locals 0

    .prologue
    .line 318
    iput p1, p0, Landroid/support/v7/a/bj;->C:I

    .line 319
    return-void
.end method

.method public c(Z)V
    .locals 2

    .prologue
    .line 694
    if-eqz p1, :cond_0

    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    invoke-virtual {v0}, Landroid/support/v7/widget/ActionBarOverlayLayout;->a()Z

    move-result v0

    if-nez v0, :cond_0

    .line 695
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Action bar must be in overlay mode (Window.FEATURE_OVERLAY_ACTION_BAR) to enable hide on content scroll"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 698
    :cond_0
    iput-boolean p1, p0, Landroid/support/v7/a/bj;->d:Z

    .line 699
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/ActionBarOverlayLayout;->setHideOnContentScrollEnabled(Z)V

    .line 700
    return-void
.end method

.method public d(Z)V
    .locals 1

    .prologue
    .line 1337
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->y:Z

    if-nez v0, :cond_0

    .line 1338
    invoke-virtual {p0, p1}, Landroid/support/v7/a/bj;->a(Z)V

    .line 1340
    :cond_0
    return-void
.end method

.method public e(Z)V
    .locals 1

    .prologue
    .line 329
    iput-boolean p1, p0, Landroid/support/v7/a/bj;->J:Z

    .line 330
    if-nez p1, :cond_0

    iget-object v0, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    if-eqz v0, :cond_0

    .line 331
    iget-object v0, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    invoke-virtual {v0}, Landroid/support/v7/view/l;->b()V

    .line 333
    :cond_0
    return-void
.end method

.method public e()Z
    .locals 1

    .prologue
    .line 922
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 923
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->d()V

    .line 924
    const/4 v0, 0x1

    .line 926
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method f()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 310
    iget-object v0, p0, Landroid/support/v7/a/bj;->c:Landroid/support/v7/view/c;

    if-eqz v0, :cond_0

    .line 311
    iget-object v0, p0, Landroid/support/v7/a/bj;->c:Landroid/support/v7/view/c;

    iget-object v1, p0, Landroid/support/v7/a/bj;->b:Landroid/support/v7/view/b;

    invoke-interface {v0, v1}, Landroid/support/v7/view/c;->a(Landroid/support/v7/view/b;)V

    .line 312
    iput-object v2, p0, Landroid/support/v7/a/bj;->b:Landroid/support/v7/view/b;

    .line 313
    iput-object v2, p0, Landroid/support/v7/a/bj;->c:Landroid/support/v7/view/c;

    .line 315
    :cond_0
    return-void
.end method

.method public f(Z)V
    .locals 3

    .prologue
    .line 344
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->z:Z

    if-ne p1, v0, :cond_1

    .line 353
    :cond_0
    return-void

    .line 347
    :cond_1
    iput-boolean p1, p0, Landroid/support/v7/a/bj;->z:Z

    .line 349
    iget-object v0, p0, Landroid/support/v7/a/bj;->A:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 350
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v2, :cond_0

    .line 351
    iget-object v0, p0, Landroid/support/v7/a/bj;->A:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v7/a/c;

    invoke-interface {v0, p1}, Landroid/support/v7/a/c;->a(Z)V

    .line 350
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public g()I
    .locals 1

    .prologue
    .line 483
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->p()I

    move-result v0

    return v0
.end method

.method public g(Z)V
    .locals 0

    .prologue
    .line 639
    iput-boolean p1, p0, Landroid/support/v7/a/bj;->D:Z

    .line 640
    return-void
.end method

.method public h()V
    .locals 1

    .prologue
    .line 661
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->F:Z

    if-eqz v0, :cond_0

    .line 662
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/support/v7/a/bj;->F:Z

    .line 663
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/support/v7/a/bj;->l(Z)V

    .line 665
    :cond_0
    return-void
.end method

.method public h(Z)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 751
    iget-object v0, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    if-eqz v0, :cond_0

    .line 752
    iget-object v0, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    invoke-virtual {v0}, Landroid/support/v7/view/l;->b()V

    .line 754
    :cond_0
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ActionBarContainer;->setVisibility(I)V

    .line 756
    iget v0, p0, Landroid/support/v7/a/bj;->C:I

    if-nez v0, :cond_5

    sget-boolean v0, Landroid/support/v7/a/bj;->k:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Landroid/support/v7/a/bj;->J:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_5

    .line 759
    :cond_1
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-static {v0, v4}, Landroid/support/v4/view/bv;->a(Landroid/view/View;F)V

    .line 760
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-virtual {v0}, Landroid/support/v7/widget/ActionBarContainer;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    .line 761
    if-eqz p1, :cond_2

    .line 762
    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    .line 763
    iget-object v2, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-virtual {v2, v1}, Landroid/support/v7/widget/ActionBarContainer;->getLocationInWindow([I)V

    .line 764
    const/4 v2, 0x1

    aget v1, v1, v2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    .line 766
    :cond_2
    iget-object v1, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-static {v1, v0}, Landroid/support/v4/view/bv;->a(Landroid/view/View;F)V

    .line 767
    new-instance v1, Landroid/support/v7/view/l;

    invoke-direct {v1}, Landroid/support/v7/view/l;-><init>()V

    .line 768
    iget-object v2, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-static {v2}, Landroid/support/v4/view/bv;->i(Landroid/view/View;)Landroid/support/v4/view/dx;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/support/v4/view/dx;->b(F)Landroid/support/v4/view/dx;

    move-result-object v2

    .line 769
    iget-object v3, p0, Landroid/support/v7/a/bj;->g:Landroid/support/v4/view/eq;

    invoke-virtual {v2, v3}, Landroid/support/v4/view/dx;->a(Landroid/support/v4/view/eq;)Landroid/support/v4/view/dx;

    .line 770
    invoke-virtual {v1, v2}, Landroid/support/v7/view/l;->a(Landroid/support/v4/view/dx;)Landroid/support/v7/view/l;

    .line 771
    iget-boolean v2, p0, Landroid/support/v7/a/bj;->D:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Landroid/support/v7/a/bj;->t:Landroid/view/View;

    if-eqz v2, :cond_3

    .line 772
    iget-object v2, p0, Landroid/support/v7/a/bj;->t:Landroid/view/View;

    invoke-static {v2, v0}, Landroid/support/v4/view/bv;->a(Landroid/view/View;F)V

    .line 773
    iget-object v0, p0, Landroid/support/v7/a/bj;->t:Landroid/view/View;

    invoke-static {v0}, Landroid/support/v4/view/bv;->i(Landroid/view/View;)Landroid/support/v4/view/dx;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/support/v4/view/dx;->b(F)Landroid/support/v4/view/dx;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/support/v7/view/l;->a(Landroid/support/v4/view/dx;)Landroid/support/v7/view/l;

    .line 775
    :cond_3
    sget-object v0, Landroid/support/v7/a/bj;->j:Landroid/view/animation/Interpolator;

    invoke-virtual {v1, v0}, Landroid/support/v7/view/l;->a(Landroid/view/animation/Interpolator;)Landroid/support/v7/view/l;

    .line 776
    const-wide/16 v2, 0xfa

    invoke-virtual {v1, v2, v3}, Landroid/support/v7/view/l;->a(J)Landroid/support/v7/view/l;

    .line 784
    iget-object v0, p0, Landroid/support/v7/a/bj;->f:Landroid/support/v4/view/eo;

    invoke-virtual {v1, v0}, Landroid/support/v7/view/l;->a(Landroid/support/v4/view/eo;)Landroid/support/v7/view/l;

    .line 785
    iput-object v1, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    .line 786
    invoke-virtual {v1}, Landroid/support/v7/view/l;->a()V

    .line 795
    :goto_0
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    if-eqz v0, :cond_4

    .line 796
    iget-object v0, p0, Landroid/support/v7/a/bj;->p:Landroid/support/v7/widget/ActionBarOverlayLayout;

    invoke-static {v0}, Landroid/support/v4/view/bv;->k(Landroid/view/View;)V

    .line 798
    :cond_4
    return-void

    .line 788
    :cond_5
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Landroid/support/v4/view/bv;->b(Landroid/view/View;F)V

    .line 789
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-static {v0, v4}, Landroid/support/v4/view/bv;->a(Landroid/view/View;F)V

    .line 790
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->D:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Landroid/support/v7/a/bj;->t:Landroid/view/View;

    if-eqz v0, :cond_6

    .line 791
    iget-object v0, p0, Landroid/support/v7/a/bj;->t:Landroid/view/View;

    invoke-static {v0, v4}, Landroid/support/v4/view/bv;->a(Landroid/view/View;F)V

    .line 793
    :cond_6
    iget-object v0, p0, Landroid/support/v7/a/bj;->f:Landroid/support/v4/view/eo;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/support/v4/view/eo;->b(Landroid/view/View;)V

    goto :goto_0

    .line 762
    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public i()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 686
    iget-boolean v0, p0, Landroid/support/v7/a/bj;->F:Z

    if-nez v0, :cond_0

    .line 687
    iput-boolean v1, p0, Landroid/support/v7/a/bj;->F:Z

    .line 688
    invoke-direct {p0, v1}, Landroid/support/v7/a/bj;->l(Z)V

    .line 690
    :cond_0
    return-void
.end method

.method public i(Z)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 801
    iget-object v0, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    if-eqz v0, :cond_0

    .line 802
    iget-object v0, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    invoke-virtual {v0}, Landroid/support/v7/view/l;->b()V

    .line 805
    :cond_0
    iget v0, p0, Landroid/support/v7/a/bj;->C:I

    if-nez v0, :cond_4

    sget-boolean v0, Landroid/support/v7/a/bj;->k:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Landroid/support/v7/a/bj;->J:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_4

    .line 807
    :cond_1
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Landroid/support/v4/view/bv;->b(Landroid/view/View;F)V

    .line 808
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-virtual {v0, v4}, Landroid/support/v7/widget/ActionBarContainer;->setTransitioning(Z)V

    .line 809
    new-instance v1, Landroid/support/v7/view/l;

    invoke-direct {v1}, Landroid/support/v7/view/l;-><init>()V

    .line 810
    iget-object v0, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-virtual {v0}, Landroid/support/v7/widget/ActionBarContainer;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    .line 811
    if-eqz p1, :cond_2

    .line 812
    const/4 v2, 0x2

    new-array v2, v2, [I

    fill-array-data v2, :array_0

    .line 813
    iget-object v3, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-virtual {v3, v2}, Landroid/support/v7/widget/ActionBarContainer;->getLocationInWindow([I)V

    .line 814
    aget v2, v2, v4

    int-to-float v2, v2

    sub-float/2addr v0, v2

    .line 816
    :cond_2
    iget-object v2, p0, Landroid/support/v7/a/bj;->q:Landroid/support/v7/widget/ActionBarContainer;

    invoke-static {v2}, Landroid/support/v4/view/bv;->i(Landroid/view/View;)Landroid/support/v4/view/dx;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/support/v4/view/dx;->b(F)Landroid/support/v4/view/dx;

    move-result-object v2

    .line 817
    iget-object v3, p0, Landroid/support/v7/a/bj;->g:Landroid/support/v4/view/eq;

    invoke-virtual {v2, v3}, Landroid/support/v4/view/dx;->a(Landroid/support/v4/view/eq;)Landroid/support/v4/view/dx;

    .line 818
    invoke-virtual {v1, v2}, Landroid/support/v7/view/l;->a(Landroid/support/v4/view/dx;)Landroid/support/v7/view/l;

    .line 819
    iget-boolean v2, p0, Landroid/support/v7/a/bj;->D:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Landroid/support/v7/a/bj;->t:Landroid/view/View;

    if-eqz v2, :cond_3

    .line 820
    iget-object v2, p0, Landroid/support/v7/a/bj;->t:Landroid/view/View;

    invoke-static {v2}, Landroid/support/v4/view/bv;->i(Landroid/view/View;)Landroid/support/v4/view/dx;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/support/v4/view/dx;->b(F)Landroid/support/v4/view/dx;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/support/v7/view/l;->a(Landroid/support/v4/view/dx;)Landroid/support/v7/view/l;

    .line 822
    :cond_3
    sget-object v0, Landroid/support/v7/a/bj;->i:Landroid/view/animation/Interpolator;

    invoke-virtual {v1, v0}, Landroid/support/v7/view/l;->a(Landroid/view/animation/Interpolator;)Landroid/support/v7/view/l;

    .line 823
    const-wide/16 v2, 0xfa

    invoke-virtual {v1, v2, v3}, Landroid/support/v7/view/l;->a(J)Landroid/support/v7/view/l;

    .line 824
    iget-object v0, p0, Landroid/support/v7/a/bj;->e:Landroid/support/v4/view/eo;

    invoke-virtual {v1, v0}, Landroid/support/v7/view/l;->a(Landroid/support/v4/view/eo;)Landroid/support/v7/view/l;

    .line 825
    iput-object v1, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    .line 826
    invoke-virtual {v1}, Landroid/support/v7/view/l;->a()V

    .line 830
    :goto_0
    return-void

    .line 828
    :cond_4
    iget-object v0, p0, Landroid/support/v7/a/bj;->e:Landroid/support/v4/view/eo;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/support/v4/view/eo;->b(Landroid/view/View;)V

    goto :goto_0

    .line 812
    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public j()V
    .locals 1

    .prologue
    .line 910
    iget-object v0, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    if-eqz v0, :cond_0

    .line 911
    iget-object v0, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    invoke-virtual {v0}, Landroid/support/v7/view/l;->b()V

    .line 912
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/support/v7/a/bj;->I:Landroid/support/v7/view/l;

    .line 914
    :cond_0
    return-void
.end method

.method public j(Z)V
    .locals 8

    .prologue
    const-wide/16 v6, 0xc8

    const-wide/16 v4, 0x64

    const/4 v2, 0x0

    .line 839
    if-eqz p1, :cond_0

    .line 840
    invoke-direct {p0}, Landroid/support/v7/a/bj;->n()V

    .line 846
    :goto_0
    if-eqz p1, :cond_1

    .line 851
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    const/4 v1, 0x4

    invoke-interface {v0, v1, v4, v5}, Landroid/support/v7/widget/bm;->a(IJ)Landroid/support/v4/view/dx;

    move-result-object v0

    .line 853
    iget-object v1, p0, Landroid/support/v7/a/bj;->s:Landroid/support/v7/widget/ActionBarContextView;

    invoke-virtual {v1, v2, v6, v7}, Landroid/support/v7/widget/ActionBarContextView;->a(IJ)Landroid/support/v4/view/dx;

    move-result-object v1

    .line 861
    :goto_1
    new-instance v2, Landroid/support/v7/view/l;

    invoke-direct {v2}, Landroid/support/v7/view/l;-><init>()V

    .line 862
    invoke-virtual {v2, v0, v1}, Landroid/support/v7/view/l;->a(Landroid/support/v4/view/dx;Landroid/support/v4/view/dx;)Landroid/support/v7/view/l;

    .line 863
    invoke-virtual {v2}, Landroid/support/v7/view/l;->a()V

    .line 865
    return-void

    .line 842
    :cond_0
    invoke-direct {p0}, Landroid/support/v7/a/bj;->o()V

    goto :goto_0

    .line 856
    :cond_1
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0, v2, v6, v7}, Landroid/support/v7/widget/bm;->a(IJ)Landroid/support/v4/view/dx;

    move-result-object v1

    .line 858
    iget-object v0, p0, Landroid/support/v7/a/bj;->s:Landroid/support/v7/widget/ActionBarContextView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2, v4, v5}, Landroid/support/v7/widget/ActionBarContextView;->a(IJ)Landroid/support/v4/view/dx;

    move-result-object v0

    goto :goto_1
.end method

.method public k()V
    .locals 0

    .prologue
    .line 918
    return-void
.end method

.method public l()I
    .locals 2

    .prologue
    const/4 v0, -0x1

    .line 1245
    iget-object v1, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v1}, Landroid/support/v7/widget/bm;->p()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 1251
    :cond_0
    :goto_0
    return v0

    .line 1247
    :pswitch_0
    iget-object v1, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    if-eqz v1, :cond_0

    iget-object v0, p0, Landroid/support/v7/a/bj;->w:Landroid/support/v7/a/bo;

    invoke-virtual {v0}, Landroid/support/v7/a/bo;->a()I

    move-result v0

    goto :goto_0

    .line 1249
    :pswitch_1
    iget-object v0, p0, Landroid/support/v7/a/bj;->r:Landroid/support/v7/widget/bm;

    invoke-interface {v0}, Landroid/support/v7/widget/bm;->q()I

    move-result v0

    goto :goto_0

    .line 1245
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
