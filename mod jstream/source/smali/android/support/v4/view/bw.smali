.class Landroid/support/v4/view/bw;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/support/v4/view/ci;


# instance fields
.field a:Ljava/util/WeakHashMap;


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 461
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 465
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/support/v4/view/bw;->a:Ljava/util/WeakHashMap;

    return-void
.end method

.method private a(Landroid/support/v4/view/bo;I)Z
    .locals 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 936
    invoke-interface {p1}, Landroid/support/v4/view/bo;->computeHorizontalScrollOffset()I

    move-result v2

    .line 937
    invoke-interface {p1}, Landroid/support/v4/view/bo;->computeHorizontalScrollRange()I

    move-result v3

    invoke-interface {p1}, Landroid/support/v4/view/bo;->computeHorizontalScrollExtent()I

    move-result v4

    sub-int/2addr v3, v4

    .line 939
    if-nez v3, :cond_1

    move v0, v1

    .line 943
    :cond_0
    :goto_0
    return v0

    .line 940
    :cond_1
    if-gez p2, :cond_2

    .line 941
    if-gtz v2, :cond_0

    move v0, v1

    goto :goto_0

    .line 943
    :cond_2
    add-int/lit8 v3, v3, -0x1

    if-lt v2, v3, :cond_0

    move v0, v1

    goto :goto_0
.end method

.method private b(Landroid/support/v4/view/bo;I)Z
    .locals 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 948
    invoke-interface {p1}, Landroid/support/v4/view/bo;->computeVerticalScrollOffset()I

    move-result v2

    .line 949
    invoke-interface {p1}, Landroid/support/v4/view/bo;->computeVerticalScrollRange()I

    move-result v3

    invoke-interface {p1}, Landroid/support/v4/view/bo;->computeVerticalScrollExtent()I

    move-result v4

    sub-int/2addr v3, v4

    .line 951
    if-nez v3, :cond_1

    move v0, v1

    .line 955
    :cond_0
    :goto_0
    return v0

    .line 952
    :cond_1
    if-gez p2, :cond_2

    .line 953
    if-gtz v2, :cond_0

    move v0, v1

    goto :goto_0

    .line 955
    :cond_2
    add-int/lit8 v3, v3, -0x1

    if-lt v2, v3, :cond_0

    move v0, v1

    goto :goto_0
.end method


# virtual methods
.method public a(III)I
    .locals 1

    .prologue
    .line 581
    invoke-static {p1, p2}, Landroid/view/View;->resolveSize(II)I

    move-result v0

    return v0
.end method

.method public a(Landroid/view/View;)I
    .locals 1

    .prologue
    .line 477
    const/4 v0, 0x2

    return v0
.end method

.method a()J
    .locals 2

    .prologue
    .line 520
    const-wide/16 v0, 0xa

    return-wide v0
.end method

.method public a(Landroid/view/View;Landroid/support/v4/view/er;)Landroid/support/v4/view/er;
    .locals 0

    .prologue
    .line 878
    return-object p2
.end method

.method public a(Landroid/view/View;F)V
    .locals 0

    .prologue
    .line 748
    return-void
.end method

.method public a(Landroid/view/View;II)V
    .locals 0

    .prologue
    .line 1057
    return-void
.end method

.method public a(Landroid/view/View;ILandroid/graphics/Paint;)V
    .locals 0

    .prologue
    .line 542
    return-void
.end method

.method public a(Landroid/view/View;Landroid/content/res/ColorStateList;)V
    .locals 0

    .prologue
    .line 922
    invoke-static {p1, p2}, Landroid/support/v4/view/cj;->a(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    .line 923
    return-void
.end method

.method public a(Landroid/view/View;Landroid/graphics/PorterDuff$Mode;)V
    .locals 0

    .prologue
    .line 927
    invoke-static {p1, p2}, Landroid/support/v4/view/cj;->a(Landroid/view/View;Landroid/graphics/PorterDuff$Mode;)V

    .line 928
    return-void
.end method

.method public a(Landroid/view/View;Landroid/support/v4/view/a;)V
    .locals 0

    .prologue
    .line 484
    return-void
.end method

.method public a(Landroid/view/View;Landroid/support/v4/view/bm;)V
    .locals 0

    .prologue
    .line 874
    return-void
.end method

.method public a(Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 2

    .prologue
    .line 514
    invoke-virtual {p0}, Landroid/support/v4/view/bw;->a()J

    move-result-wide v0

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 515
    return-void
.end method

.method public a(Landroid/view/View;Ljava/lang/Runnable;J)V
    .locals 3

    .prologue
    .line 517
    invoke-virtual {p0}, Landroid/support/v4/view/bw;->a()J

    move-result-wide v0

    add-long/2addr v0, p3

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 518
    return-void
.end method

.method public a(Landroid/view/View;Z)V
    .locals 0

    .prologue
    .line 889
    return-void
.end method

.method public a(Landroid/view/View;I)Z
    .locals 1

    .prologue
    .line 469
    instance-of v0, p1, Landroid/support/v4/view/bo;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/support/v4/view/bo;

    invoke-direct {p0, p1, p2}, Landroid/support/v4/view/bw;->a(Landroid/support/v4/view/bo;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public b(Landroid/view/View;)V
    .locals 0

    .prologue
    .line 508
    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 509
    return-void
.end method

.method public b(Landroid/view/View;F)V
    .locals 0

    .prologue
    .line 753
    return-void
.end method

.method public b(Landroid/view/View;Z)V
    .locals 0

    .prologue
    .line 894
    return-void
.end method

.method public b(Landroid/view/View;I)Z
    .locals 1

    .prologue
    .line 473
    instance-of v0, p1, Landroid/support/v4/view/bo;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/support/v4/view/bo;

    invoke-direct {p0, p1, p2}, Landroid/support/v4/view/bw;->b(Landroid/support/v4/view/bo;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public c(Landroid/view/View;)I
    .locals 1

    .prologue
    .line 523
    const/4 v0, 0x0

    return v0
.end method

.method public c(Landroid/view/View;F)V
    .locals 0

    .prologue
    .line 825
    return-void
.end method

.method public c(Landroid/view/View;I)V
    .locals 0

    .prologue
    .line 527
    return-void
.end method

.method public d(Landroid/view/View;)I
    .locals 1

    .prologue
    .line 544
    const/4 v0, 0x0

    return v0
.end method

.method public e(Landroid/view/View;)I
    .locals 1

    .prologue
    .line 558
    const/4 v0, 0x0

    return v0
.end method

.method public f(Landroid/view/View;)I
    .locals 1

    .prologue
    .line 596
    const/4 v0, 0x0

    return v0
.end method

.method public g(Landroid/view/View;)Z
    .locals 1

    .prologue
    .line 660
    const/4 v0, 0x1

    return v0
.end method

.method public h(Landroid/view/View;)F
    .locals 1

    .prologue
    .line 682
    const/4 v0, 0x0

    return v0
.end method

.method public i(Landroid/view/View;)I
    .locals 1

    .prologue
    .line 727
    invoke-static {p1}, Landroid/support/v4/view/cj;->b(Landroid/view/View;)I

    move-result v0

    return v0
.end method

.method public j(Landroid/view/View;)Landroid/support/v4/view/dx;
    .locals 1

    .prologue
    .line 732
    new-instance v0, Landroid/support/v4/view/dx;

    invoke-direct {v0, p1}, Landroid/support/v4/view/dx;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method public k(Landroid/view/View;)I
    .locals 1

    .prologue
    .line 816
    const/4 v0, 0x0

    return v0
.end method

.method public l(Landroid/view/View;)V
    .locals 0

    .prologue
    .line 821
    return-void
.end method

.method public m(Landroid/view/View;)V
    .locals 0

    .prologue
    .line 868
    return-void
.end method

.method public n(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 968
    instance-of v0, p1, Landroid/support/v4/view/bi;

    if-eqz v0, :cond_0

    .line 969
    check-cast p1, Landroid/support/v4/view/bi;

    invoke-interface {p1}, Landroid/support/v4/view/bi;->stopNestedScroll()V

    .line 971
    :cond_0
    return-void
.end method

.method public o(Landroid/view/View;)Z
    .locals 1

    .prologue
    .line 1021
    invoke-static {p1}, Landroid/support/v4/view/cj;->a(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method public p(Landroid/view/View;)Z
    .locals 1

    .prologue
    .line 1036
    invoke-static {p1}, Landroid/support/v4/view/cj;->c(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method public q(Landroid/view/View;)Z
    .locals 1

    .prologue
    .line 1041
    const/4 v0, 0x0

    return v0
.end method
