.class Landroid/support/v7/a/ac;
.super Landroid/support/v7/a/z;
.source "SourceFile"


# instance fields
.field final synthetic b:Landroid/support/v7/a/ab;


# direct methods
.method constructor <init>(Landroid/support/v7/a/ab;Landroid/view/Window$Callback;)V
    .locals 0

    .prologue
    .line 50
    iput-object p1, p0, Landroid/support/v7/a/ac;->b:Landroid/support/v7/a/ab;

    .line 51
    invoke-direct {p0, p1, p2}, Landroid/support/v7/a/z;-><init>(Landroid/support/v7/a/y;Landroid/view/Window$Callback;)V

    .line 52
    return-void
.end method


# virtual methods
.method final a(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .locals 2

    .prologue
    .line 70
    new-instance v0, Landroid/support/v7/view/h;

    iget-object v1, p0, Landroid/support/v7/a/ac;->b:Landroid/support/v7/a/ab;

    iget-object v1, v1, Landroid/support/v7/a/ab;->a:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Landroid/support/v7/view/h;-><init>(Landroid/content/Context;Landroid/view/ActionMode$Callback;)V

    .line 74
    iget-object v1, p0, Landroid/support/v7/a/ac;->b:Landroid/support/v7/a/ab;

    invoke-virtual {v1, v0}, Landroid/support/v7/a/ab;->b(Landroid/support/v7/view/c;)Landroid/support/v7/view/b;

    move-result-object v1

    .line 77
    if-eqz v1, :cond_0

    .line 79
    invoke-virtual {v0, v1}, Landroid/support/v7/view/h;->b(Landroid/support/v7/view/b;)Landroid/view/ActionMode;

    move-result-object v0

    .line 81
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Landroid/support/v7/a/ac;->b:Landroid/support/v7/a/ab;

    invoke-virtual {v0}, Landroid/support/v7/a/ab;->k()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {p0, p1}, Landroid/support/v7/a/ac;->a(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object v0

    .line 61
    :goto_0
    return-object v0

    :cond_0
    invoke-super {p0, p1}, Landroid/support/v7/a/z;->onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object v0

    goto :goto_0
.end method
