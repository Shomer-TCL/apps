.class public Landroid/support/v4/app/bg;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final a:Landroid/support/v4/app/bo;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 830
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 831
    new-instance v0, Landroid/support/v4/app/bq;

    invoke-direct {v0}, Landroid/support/v4/app/bq;-><init>()V

    sput-object v0, Landroid/support/v4/app/bg;->a:Landroid/support/v4/app/bo;

    .line 847
    :goto_0
    return-void

    .line 832
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x14

    if-lt v0, v1, :cond_1

    .line 833
    new-instance v0, Landroid/support/v4/app/bp;

    invoke-direct {v0}, Landroid/support/v4/app/bp;-><init>()V

    sput-object v0, Landroid/support/v4/app/bg;->a:Landroid/support/v4/app/bo;

    goto :goto_0

    .line 834
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_2

    .line 835
    new-instance v0, Landroid/support/v4/app/bw;

    invoke-direct {v0}, Landroid/support/v4/app/bw;-><init>()V

    sput-object v0, Landroid/support/v4/app/bg;->a:Landroid/support/v4/app/bo;

    goto :goto_0

    .line 836
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_3

    .line 837
    new-instance v0, Landroid/support/v4/app/bv;

    invoke-direct {v0}, Landroid/support/v4/app/bv;-><init>()V

    sput-object v0, Landroid/support/v4/app/bg;->a:Landroid/support/v4/app/bo;

    goto :goto_0

    .line 838
    :cond_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xe

    if-lt v0, v1, :cond_4

    .line 839
    new-instance v0, Landroid/support/v4/app/bu;

    invoke-direct {v0}, Landroid/support/v4/app/bu;-><init>()V

    sput-object v0, Landroid/support/v4/app/bg;->a:Landroid/support/v4/app/bo;

    goto :goto_0

    .line 840
    :cond_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_5

    .line 841
    new-instance v0, Landroid/support/v4/app/bt;

    invoke-direct {v0}, Landroid/support/v4/app/bt;-><init>()V

    sput-object v0, Landroid/support/v4/app/bg;->a:Landroid/support/v4/app/bo;

    goto :goto_0

    .line 842
    :cond_5
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x9

    if-lt v0, v1, :cond_6

    .line 843
    new-instance v0, Landroid/support/v4/app/bs;

    invoke-direct {v0}, Landroid/support/v4/app/bs;-><init>()V

    sput-object v0, Landroid/support/v4/app/bg;->a:Landroid/support/v4/app/bo;

    goto :goto_0

    .line 845
    :cond_6
    new-instance v0, Landroid/support/v4/app/br;

    invoke-direct {v0}, Landroid/support/v4/app/br;-><init>()V

    sput-object v0, Landroid/support/v4/app/bg;->a:Landroid/support/v4/app/bo;

    goto :goto_0
.end method

.method static synthetic a()Landroid/support/v4/app/bo;
    .locals 1

    .prologue
    .line 42
    sget-object v0, Landroid/support/v4/app/bg;->a:Landroid/support/v4/app/bo;

    return-object v0
.end method

.method static synthetic a(Landroid/support/v4/app/be;Ljava/util/ArrayList;)V
    .locals 0

    .prologue
    .line 42
    invoke-static {p0, p1}, Landroid/support/v4/app/bg;->b(Landroid/support/v4/app/be;Ljava/util/ArrayList;)V

    return-void
.end method

.method static synthetic a(Landroid/support/v4/app/bf;Landroid/support/v4/app/bx;)V
    .locals 0

    .prologue
    .line 42
    invoke-static {p0, p1}, Landroid/support/v4/app/bg;->b(Landroid/support/v4/app/bf;Landroid/support/v4/app/bx;)V

    return-void
.end method

.method private static b(Landroid/support/v4/app/be;Ljava/util/ArrayList;)V
    .locals 2

    .prologue
    .line 794
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v4/app/bh;

    .line 795
    invoke-interface {p0, v0}, Landroid/support/v4/app/be;->a(Landroid/support/v4/app/cd;)V

    goto :goto_0

    .line 797
    :cond_0
    return-void
.end method

.method private static b(Landroid/support/v4/app/bf;Landroid/support/v4/app/bx;)V
    .locals 7

    .prologue
    .line 801
    if-eqz p1, :cond_0

    .line 802
    instance-of v0, p1, Landroid/support/v4/app/bk;

    if-eqz v0, :cond_1

    .line 803
    check-cast p1, Landroid/support/v4/app/bk;

    .line 804
    iget-object v0, p1, Landroid/support/v4/app/bk;->e:Ljava/lang/CharSequence;

    iget-boolean v1, p1, Landroid/support/v4/app/bk;->g:Z

    iget-object v2, p1, Landroid/support/v4/app/bk;->f:Ljava/lang/CharSequence;

    iget-object v3, p1, Landroid/support/v4/app/bk;->a:Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1, v2, v3}, Landroid/support/v4/app/cj;->a(Landroid/support/v4/app/bf;Ljava/lang/CharSequence;ZLjava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 827
    :cond_0
    :goto_0
    return-void

    .line 809
    :cond_1
    instance-of v0, p1, Landroid/support/v4/app/bn;

    if-eqz v0, :cond_2

    .line 810
    check-cast p1, Landroid/support/v4/app/bn;

    .line 811
    iget-object v0, p1, Landroid/support/v4/app/bn;->e:Ljava/lang/CharSequence;

    iget-boolean v1, p1, Landroid/support/v4/app/bn;->g:Z

    iget-object v2, p1, Landroid/support/v4/app/bn;->f:Ljava/lang/CharSequence;

    iget-object v3, p1, Landroid/support/v4/app/bn;->a:Ljava/util/ArrayList;

    invoke-static {p0, v0, v1, v2, v3}, Landroid/support/v4/app/cj;->a(Landroid/support/v4/app/bf;Ljava/lang/CharSequence;ZLjava/lang/CharSequence;Ljava/util/ArrayList;)V

    goto :goto_0

    .line 816
    :cond_2
    instance-of v0, p1, Landroid/support/v4/app/bj;

    if-eqz v0, :cond_0

    .line 817
    check-cast p1, Landroid/support/v4/app/bj;

    .line 818
    iget-object v1, p1, Landroid/support/v4/app/bj;->e:Ljava/lang/CharSequence;

    iget-boolean v2, p1, Landroid/support/v4/app/bj;->g:Z

    iget-object v3, p1, Landroid/support/v4/app/bj;->f:Ljava/lang/CharSequence;

    iget-object v4, p1, Landroid/support/v4/app/bj;->a:Landroid/graphics/Bitmap;

    iget-object v5, p1, Landroid/support/v4/app/bj;->b:Landroid/graphics/Bitmap;

    iget-boolean v6, p1, Landroid/support/v4/app/bj;->c:Z

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Landroid/support/v4/app/cj;->a(Landroid/support/v4/app/bf;Ljava/lang/CharSequence;ZLjava/lang/CharSequence;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Z)V

    goto :goto_0
.end method
