.class public Landroid/support/v7/a/bo;
.super Landroid/support/v7/a/d;
.source "SourceFile"


# instance fields
.field final synthetic a:Landroid/support/v7/a/bj;

.field private b:Landroid/support/v7/a/e;

.field private c:Landroid/graphics/drawable/Drawable;

.field private d:Ljava/lang/CharSequence;

.field private e:Ljava/lang/CharSequence;

.field private f:I

.field private g:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/support/v7/a/bj;)V
    .locals 1

    .prologue
    .line 1105
    iput-object p1, p0, Landroid/support/v7/a/bo;->a:Landroid/support/v7/a/bj;

    invoke-direct {p0}, Landroid/support/v7/a/d;-><init>()V

    .line 1111
    const/4 v0, -0x1

    iput v0, p0, Landroid/support/v7/a/bo;->f:I

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    .prologue
    .line 1162
    iget v0, p0, Landroid/support/v7/a/bo;->f:I

    return v0
.end method

.method public a(Landroid/support/v7/a/e;)Landroid/support/v7/a/d;
    .locals 0

    .prologue
    .line 1131
    iput-object p1, p0, Landroid/support/v7/a/bo;->b:Landroid/support/v7/a/e;

    .line 1132
    return-object p0
.end method

.method public a(Ljava/lang/CharSequence;)Landroid/support/v7/a/d;
    .locals 2

    .prologue
    .line 1190
    iput-object p1, p0, Landroid/support/v7/a/bo;->d:Ljava/lang/CharSequence;

    .line 1191
    iget v0, p0, Landroid/support/v7/a/bo;->f:I

    if-ltz v0, :cond_0

    .line 1192
    iget-object v0, p0, Landroid/support/v7/a/bo;->a:Landroid/support/v7/a/bj;

    invoke-static {v0}, Landroid/support/v7/a/bj;->j(Landroid/support/v7/a/bj;)Landroid/support/v7/widget/ci;

    move-result-object v0

    iget v1, p0, Landroid/support/v7/a/bo;->f:I

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/ci;->b(I)V

    .line 1194
    :cond_0
    return-object p0
.end method

.method public a(I)V
    .locals 0

    .prologue
    .line 1166
    iput p1, p0, Landroid/support/v7/a/bo;->f:I

    .line 1167
    return-void
.end method

.method public b()Landroid/graphics/drawable/Drawable;
    .locals 1

    .prologue
    .line 1157
    iget-object v0, p0, Landroid/support/v7/a/bo;->c:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public c()Ljava/lang/CharSequence;
    .locals 1

    .prologue
    .line 1171
    iget-object v0, p0, Landroid/support/v7/a/bo;->d:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public d()Landroid/view/View;
    .locals 1

    .prologue
    .line 1137
    iget-object v0, p0, Landroid/support/v7/a/bo;->g:Landroid/view/View;

    return-object v0
.end method

.method public e()V
    .locals 1

    .prologue
    .line 1204
    iget-object v0, p0, Landroid/support/v7/a/bo;->a:Landroid/support/v7/a/bj;

    invoke-virtual {v0, p0}, Landroid/support/v7/a/bj;->b(Landroid/support/v7/a/d;)V

    .line 1205
    return-void
.end method

.method public f()Ljava/lang/CharSequence;
    .locals 1

    .prologue
    .line 1223
    iget-object v0, p0, Landroid/support/v7/a/bo;->e:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public g()Landroid/support/v7/a/e;
    .locals 1

    .prologue
    .line 1126
    iget-object v0, p0, Landroid/support/v7/a/bo;->b:Landroid/support/v7/a/e;

    return-object v0
.end method
