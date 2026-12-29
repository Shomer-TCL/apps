.class Landroid/support/v7/widget/dl;
.super Landroid/support/v4/view/ep;
.source "SourceFile"


# instance fields
.field final synthetic a:I

.field final synthetic b:Landroid/support/v7/widget/dj;

.field private c:Z


# direct methods
.method constructor <init>(Landroid/support/v7/widget/dj;I)V
    .locals 1

    .prologue
    .line 593
    iput-object p1, p0, Landroid/support/v7/widget/dl;->b:Landroid/support/v7/widget/dj;

    iput p2, p0, Landroid/support/v7/widget/dl;->a:I

    invoke-direct {p0}, Landroid/support/v4/view/ep;-><init>()V

    .line 594
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/support/v7/widget/dl;->c:Z

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 598
    iget-object v0, p0, Landroid/support/v7/widget/dl;->b:Landroid/support/v7/widget/dj;

    invoke-static {v0}, Landroid/support/v7/widget/dj;->a(Landroid/support/v7/widget/dj;)Landroid/support/v7/widget/Toolbar;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/Toolbar;->setVisibility(I)V

    .line 599
    return-void
.end method

.method public b(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 603
    iget-boolean v0, p0, Landroid/support/v7/widget/dl;->c:Z

    if-nez v0, :cond_0

    .line 604
    iget-object v0, p0, Landroid/support/v7/widget/dl;->b:Landroid/support/v7/widget/dj;

    invoke-static {v0}, Landroid/support/v7/widget/dj;->a(Landroid/support/v7/widget/dj;)Landroid/support/v7/widget/Toolbar;

    move-result-object v0

    iget v1, p0, Landroid/support/v7/widget/dl;->a:I

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/Toolbar;->setVisibility(I)V

    .line 606
    :cond_0
    return-void
.end method

.method public c(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 610
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/support/v7/widget/dl;->c:Z

    .line 611
    return-void
.end method
