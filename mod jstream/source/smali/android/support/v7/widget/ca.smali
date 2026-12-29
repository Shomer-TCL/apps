.class Landroid/support/v7/widget/ca;
.super Landroid/database/DataSetObserver;
.source "SourceFile"


# instance fields
.field final synthetic a:Landroid/support/v7/widget/br;


# direct methods
.method private constructor <init>(Landroid/support/v7/widget/br;)V
    .locals 0

    .prologue
    .line 1767
    iput-object p1, p0, Landroid/support/v7/widget/ca;->a:Landroid/support/v7/widget/br;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/support/v7/widget/br;Landroid/support/v7/widget/bs;)V
    .locals 0

    .prologue
    .line 1767
    invoke-direct {p0, p1}, Landroid/support/v7/widget/ca;-><init>(Landroid/support/v7/widget/br;)V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .prologue
    .line 1770
    iget-object v0, p0, Landroid/support/v7/widget/ca;->a:Landroid/support/v7/widget/br;

    invoke-virtual {v0}, Landroid/support/v7/widget/br;->k()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1772
    iget-object v0, p0, Landroid/support/v7/widget/ca;->a:Landroid/support/v7/widget/br;

    invoke-virtual {v0}, Landroid/support/v7/widget/br;->c()V

    .line 1774
    :cond_0
    return-void
.end method

.method public onInvalidated()V
    .locals 1

    .prologue
    .line 1778
    iget-object v0, p0, Landroid/support/v7/widget/ca;->a:Landroid/support/v7/widget/br;

    invoke-virtual {v0}, Landroid/support/v7/widget/br;->i()V

    .line 1779
    return-void
.end method
