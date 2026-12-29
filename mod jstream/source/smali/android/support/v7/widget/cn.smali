.class public Landroid/support/v7/widget/cn;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/support/v4/view/eo;


# instance fields
.field final synthetic a:Landroid/support/v7/widget/ci;

.field private b:Z

.field private c:I


# direct methods
.method protected constructor <init>(Landroid/support/v7/widget/ci;)V
    .locals 1

    .prologue
    .line 583
    iput-object p1, p0, Landroid/support/v7/widget/cn;->a:Landroid/support/v7/widget/ci;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 584
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/support/v7/widget/cn;->b:Z

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 596
    iget-object v0, p0, Landroid/support/v7/widget/cn;->a:Landroid/support/v7/widget/ci;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ci;->setVisibility(I)V

    .line 597
    iput-boolean v1, p0, Landroid/support/v7/widget/cn;->b:Z

    .line 598
    return-void
.end method

.method public b(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 602
    iget-boolean v0, p0, Landroid/support/v7/widget/cn;->b:Z

    if-eqz v0, :cond_0

    .line 606
    :goto_0
    return-void

    .line 604
    :cond_0
    iget-object v0, p0, Landroid/support/v7/widget/cn;->a:Landroid/support/v7/widget/ci;

    const/4 v1, 0x0

    iput-object v1, v0, Landroid/support/v7/widget/ci;->d:Landroid/support/v4/view/dx;

    .line 605
    iget-object v0, p0, Landroid/support/v7/widget/cn;->a:Landroid/support/v7/widget/ci;

    iget v1, p0, Landroid/support/v7/widget/cn;->c:I

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ci;->setVisibility(I)V

    goto :goto_0
.end method

.method public c(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 610
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/support/v7/widget/cn;->b:Z

    .line 611
    return-void
.end method
