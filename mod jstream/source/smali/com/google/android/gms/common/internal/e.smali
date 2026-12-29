.class final Lcom/google/android/gms/common/internal/e;
.super Lcom/google/android/gms/common/internal/b;


# instance fields
.field final synthetic p:C


# direct methods
.method constructor <init>(C)V
    .locals 0

    iput-char p1, p0, Lcom/google/android/gms/common/internal/e;->p:C

    invoke-direct {p0}, Lcom/google/android/gms/common/internal/b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/gms/common/internal/b;)Lcom/google/android/gms/common/internal/b;
    .locals 1

    iget-char v0, p0, Lcom/google/android/gms/common/internal/e;->p:C

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/internal/b;->b(C)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-object p1

    :cond_0
    invoke-super {p0, p1}, Lcom/google/android/gms/common/internal/b;->a(Lcom/google/android/gms/common/internal/b;)Lcom/google/android/gms/common/internal/b;

    move-result-object p1

    goto :goto_0
.end method

.method public b(C)Z
    .locals 1

    iget-char v0, p0, Lcom/google/android/gms/common/internal/e;->p:C

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
