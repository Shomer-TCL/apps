.class public abstract Lcom/brochos/jstream/d/a;
.super Landroid/support/v4/a/a;
.source "SourceFile"


# instance fields
.field private o:Landroid/database/Cursor;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0, p1}, Landroid/support/v4/a/a;-><init>(Landroid/content/Context;)V

    .line 20
    return-void
.end method


# virtual methods
.method public a(Landroid/database/Cursor;)V
    .locals 2

    .prologue
    .line 29
    invoke-virtual {p0}, Lcom/brochos/jstream/d/a;->j()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 31
    if-eqz p1, :cond_0

    .line 32
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 46
    :cond_0
    :goto_0
    return-void

    .line 36
    :cond_1
    iget-object v0, p0, Lcom/brochos/jstream/d/a;->o:Landroid/database/Cursor;

    .line 37
    iput-object p1, p0, Lcom/brochos/jstream/d/a;->o:Landroid/database/Cursor;

    .line 39
    invoke-virtual {p0}, Lcom/brochos/jstream/d/a;->h()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 40
    invoke-super {p0, p1}, Landroid/support/v4/a/a;->b(Ljava/lang/Object;)V

    .line 43
    :cond_2
    if-eqz v0, :cond_0

    if-eq v0, p1, :cond_0

    invoke-interface {v0}, Landroid/database/Cursor;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    .line 44
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    goto :goto_0
.end method

.method public synthetic a(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 15
    check-cast p1, Landroid/database/Cursor;

    invoke-virtual {p0, p1}, Lcom/brochos/jstream/d/a;->b(Landroid/database/Cursor;)V

    return-void
.end method

.method public b(Landroid/database/Cursor;)V
    .locals 1

    .prologue
    .line 76
    if-eqz p1, :cond_0

    invoke-interface {p1}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 77
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 79
    :cond_0
    return-void
.end method

.method public synthetic b(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 15
    check-cast p1, Landroid/database/Cursor;

    invoke-virtual {p0, p1}, Lcom/brochos/jstream/d/a;->a(Landroid/database/Cursor;)V

    return-void
.end method

.method public synthetic d()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 15
    invoke-virtual {p0}, Lcom/brochos/jstream/d/a;->v()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method protected l()V
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lcom/brochos/jstream/d/a;->o:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/brochos/jstream/d/a;->o:Landroid/database/Cursor;

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/d/a;->a(Landroid/database/Cursor;)V

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/brochos/jstream/d/a;->s()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/brochos/jstream/d/a;->o:Landroid/database/Cursor;

    if-nez v0, :cond_2

    .line 61
    :cond_1
    invoke-virtual {p0}, Lcom/brochos/jstream/d/a;->n()V

    .line 63
    :cond_2
    return-void
.end method

.method protected p()V
    .locals 0

    .prologue
    .line 71
    invoke-virtual {p0}, Lcom/brochos/jstream/d/a;->m()Z

    .line 72
    return-void
.end method

.method protected r()V
    .locals 1

    .prologue
    .line 83
    invoke-super {p0}, Landroid/support/v4/a/a;->r()V

    .line 86
    invoke-virtual {p0}, Lcom/brochos/jstream/d/a;->p()V

    .line 88
    iget-object v0, p0, Lcom/brochos/jstream/d/a;->o:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/d/a;->o:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/brochos/jstream/d/a;->o:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 91
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/d/a;->o:Landroid/database/Cursor;

    .line 92
    return-void
.end method

.method public abstract v()Landroid/database/Cursor;
.end method
