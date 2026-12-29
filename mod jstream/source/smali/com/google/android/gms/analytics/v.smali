.class public Lcom/google/android/gms/analytics/v;
.super Lcom/google/android/gms/d/f;


# instance fields
.field private final b:Lcom/google/android/gms/analytics/internal/af;

.field private c:Z


# direct methods
.method public constructor <init>(Lcom/google/android/gms/analytics/internal/af;)V
    .locals 2

    invoke-virtual {p1}, Lcom/google/android/gms/analytics/internal/af;->h()Lcom/google/android/gms/d/g;

    move-result-object v0

    invoke-virtual {p1}, Lcom/google/android/gms/analytics/internal/af;->d()Lcom/google/android/gms/c/p;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/google/android/gms/d/f;-><init>(Lcom/google/android/gms/d/g;Lcom/google/android/gms/c/p;)V

    iput-object p1, p0, Lcom/google/android/gms/analytics/v;->b:Lcom/google/android/gms/analytics/internal/af;

    return-void
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/d/c;)V
    .locals 3

    const-class v0, Lcom/google/android/gms/c/g;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/d/c;->b(Ljava/lang/Class;)Lcom/google/android/gms/d/e;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/c/g;

    invoke-virtual {v0}, Lcom/google/android/gms/c/g;->b()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/google/android/gms/analytics/v;->b:Lcom/google/android/gms/analytics/internal/af;

    invoke-virtual {v1}, Lcom/google/android/gms/analytics/internal/af;->p()Lcom/google/android/gms/analytics/internal/ay;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/analytics/internal/ay;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/c/g;->b(Ljava/lang/String;)V

    :cond_0
    iget-boolean v1, p0, Lcom/google/android/gms/analytics/v;->c:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/google/android/gms/c/g;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/google/android/gms/analytics/v;->b:Lcom/google/android/gms/analytics/internal/af;

    invoke-virtual {v1}, Lcom/google/android/gms/analytics/internal/af;->o()Lcom/google/android/gms/analytics/internal/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/analytics/internal/b;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/google/android/gms/c/g;->d(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/google/android/gms/analytics/internal/b;->b()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/c/g;->a(Z)V

    :cond_1
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 3

    invoke-static {p1}, Lcom/google/android/gms/common/internal/o;->a(Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/analytics/v;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/google/android/gms/analytics/v;->n()Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/analytics/w;

    iget-object v2, p0, Lcom/google/android/gms/analytics/v;->b:Lcom/google/android/gms/analytics/internal/af;

    invoke-direct {v1, v2, p1}, Lcom/google/android/gms/analytics/w;-><init>(Lcom/google/android/gms/analytics/internal/af;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 3

    invoke-static {p1}, Lcom/google/android/gms/analytics/w;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p0}, Lcom/google/android/gms/analytics/v;->n()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/ListIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/d/n;

    invoke-interface {v0}, Lcom/google/android/gms/d/n;->a()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/ListIterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/google/android/gms/analytics/v;->c:Z

    return-void
.end method

.method k()Lcom/google/android/gms/analytics/internal/af;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/analytics/v;->b:Lcom/google/android/gms/analytics/internal/af;

    return-object v0
.end method

.method public l()Lcom/google/android/gms/d/c;
    .locals 2

    invoke-virtual {p0}, Lcom/google/android/gms/analytics/v;->m()Lcom/google/android/gms/d/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/d/c;->a()Lcom/google/android/gms/d/c;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/analytics/v;->b:Lcom/google/android/gms/analytics/internal/af;

    invoke-virtual {v1}, Lcom/google/android/gms/analytics/internal/af;->q()Lcom/google/android/gms/analytics/internal/aq;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/analytics/internal/aq;->c()Lcom/google/android/gms/c/ad;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/d/c;->a(Lcom/google/android/gms/d/e;)V

    iget-object v1, p0, Lcom/google/android/gms/analytics/v;->b:Lcom/google/android/gms/analytics/internal/af;

    invoke-virtual {v1}, Lcom/google/android/gms/analytics/internal/af;->r()Lcom/google/android/gms/analytics/internal/bj;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/analytics/internal/bj;->b()Lcom/google/android/gms/c/af;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/d/c;->a(Lcom/google/android/gms/d/e;)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/analytics/v;->b(Lcom/google/android/gms/d/c;)V

    return-object v0
.end method
