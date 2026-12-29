.class public Landroid/support/v7/a/u;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:Landroid/support/v7/a/l;

.field private b:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .prologue
    .line 269
    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/support/v7/a/t;->a(Landroid/content/Context;I)I

    move-result v0

    invoke-direct {p0, p1, v0}, Landroid/support/v7/a/u;-><init>(Landroid/content/Context;I)V

    .line 270
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3

    .prologue
    .line 279
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 280
    new-instance v0, Landroid/support/v7/a/l;

    new-instance v1, Landroid/view/ContextThemeWrapper;

    invoke-static {p1, p2}, Landroid/support/v7/a/t;->a(Landroid/content/Context;I)I

    move-result v2

    invoke-direct {v1, p1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {v0, v1}, Landroid/support/v7/a/l;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    .line 282
    iput p2, p0, Landroid/support/v7/a/u;->b:I

    .line 283
    return-void
.end method


# virtual methods
.method public a()Landroid/content/Context;
    .locals 1

    .prologue
    .line 295
    iget-object v0, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iget-object v0, v0, Landroid/support/v7/a/l;->a:Landroid/content/Context;

    return-object v0
.end method

.method public a(Landroid/content/DialogInterface$OnKeyListener;)Landroid/support/v7/a/u;
    .locals 1

    .prologue
    .line 514
    iget-object v0, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iput-object p1, v0, Landroid/support/v7/a/l;->r:Landroid/content/DialogInterface$OnKeyListener;

    .line 515
    return-object p0
.end method

.method public a(Landroid/graphics/drawable/Drawable;)Landroid/support/v7/a/u;
    .locals 1

    .prologue
    .line 371
    iget-object v0, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iput-object p1, v0, Landroid/support/v7/a/l;->d:Landroid/graphics/drawable/Drawable;

    .line 372
    return-object p0
.end method

.method public a(Landroid/view/View;)Landroid/support/v7/a/u;
    .locals 1

    .prologue
    .line 329
    iget-object v0, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iput-object p1, v0, Landroid/support/v7/a/l;->g:Landroid/view/View;

    .line 330
    return-object p0
.end method

.method public a(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/a/u;
    .locals 1

    .prologue
    .line 554
    iget-object v0, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iput-object p1, v0, Landroid/support/v7/a/l;->t:Landroid/widget/ListAdapter;

    .line 555
    iget-object v0, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iput-object p2, v0, Landroid/support/v7/a/l;->u:Landroid/content/DialogInterface$OnClickListener;

    .line 556
    return-object p0
.end method

.method public a(Ljava/lang/CharSequence;)Landroid/support/v7/a/u;
    .locals 1

    .prologue
    .line 314
    iget-object v0, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iput-object p1, v0, Landroid/support/v7/a/l;->f:Ljava/lang/CharSequence;

    .line 315
    return-object p0
.end method

.method public b()Landroid/support/v7/a/t;
    .locals 4

    .prologue
    .line 882
    new-instance v0, Landroid/support/v7/a/t;

    iget-object v1, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iget-object v1, v1, Landroid/support/v7/a/l;->a:Landroid/content/Context;

    iget v2, p0, Landroid/support/v7/a/u;->b:I

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroid/support/v7/a/t;-><init>(Landroid/content/Context;IZ)V

    .line 883
    iget-object v1, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    invoke-static {v0}, Landroid/support/v7/a/t;->a(Landroid/support/v7/a/t;)Landroid/support/v7/a/f;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/support/v7/a/l;->a(Landroid/support/v7/a/f;)V

    .line 884
    iget-object v1, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iget-boolean v1, v1, Landroid/support/v7/a/l;->o:Z

    invoke-virtual {v0, v1}, Landroid/support/v7/a/t;->setCancelable(Z)V

    .line 885
    iget-object v1, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iget-boolean v1, v1, Landroid/support/v7/a/l;->o:Z

    if-eqz v1, :cond_0

    .line 886
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v7/a/t;->setCanceledOnTouchOutside(Z)V

    .line 888
    :cond_0
    iget-object v1, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iget-object v1, v1, Landroid/support/v7/a/l;->p:Landroid/content/DialogInterface$OnCancelListener;

    invoke-virtual {v0, v1}, Landroid/support/v7/a/t;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 889
    iget-object v1, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iget-object v1, v1, Landroid/support/v7/a/l;->q:Landroid/content/DialogInterface$OnDismissListener;

    invoke-virtual {v0, v1}, Landroid/support/v7/a/t;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 890
    iget-object v1, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iget-object v1, v1, Landroid/support/v7/a/l;->r:Landroid/content/DialogInterface$OnKeyListener;

    if-eqz v1, :cond_1

    .line 891
    iget-object v1, p0, Landroid/support/v7/a/u;->a:Landroid/support/v7/a/l;

    iget-object v1, v1, Landroid/support/v7/a/l;->r:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v0, v1}, Landroid/support/v7/a/t;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 893
    :cond_1
    return-object v0
.end method
