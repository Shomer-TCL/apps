.class final Lcom/google/android/a/c/c/p;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lcom/google/android/a/c/c/h;

.field public b:J

.field public c:J

.field public d:I

.field public e:[I

.field public f:[I

.field public g:[J

.field public h:[Z

.field public i:Z

.field public j:[Z

.field public k:I

.field public l:Lcom/google/android/a/f/k;

.field public m:Z


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 91
    iput v0, p0, Lcom/google/android/a/c/c/p;->d:I

    .line 92
    iput-boolean v0, p0, Lcom/google/android/a/c/c/p;->i:Z

    .line 93
    iput-boolean v0, p0, Lcom/google/android/a/c/c/p;->m:Z

    .line 94
    return-void
.end method

.method public a(I)V
    .locals 2

    .prologue
    .line 105
    iput p1, p0, Lcom/google/android/a/c/c/p;->d:I

    .line 106
    iget-object v0, p0, Lcom/google/android/a/c/c/p;->e:[I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/a/c/c/p;->e:[I

    array-length v0, v0

    iget v1, p0, Lcom/google/android/a/c/c/p;->d:I

    if-ge v0, v1, :cond_1

    .line 109
    :cond_0
    mul-int/lit8 v0, p1, 0x7d

    div-int/lit8 v0, v0, 0x64

    .line 110
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/google/android/a/c/c/p;->e:[I

    .line 111
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/google/android/a/c/c/p;->f:[I

    .line 112
    new-array v1, v0, [J

    iput-object v1, p0, Lcom/google/android/a/c/c/p;->g:[J

    .line 113
    new-array v1, v0, [Z

    iput-object v1, p0, Lcom/google/android/a/c/c/p;->h:[Z

    .line 114
    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/google/android/a/c/c/p;->j:[Z

    .line 116
    :cond_1
    return-void
.end method

.method public a(Lcom/google/android/a/c/f;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 142
    iget-object v0, p0, Lcom/google/android/a/c/c/p;->l:Lcom/google/android/a/f/k;

    iget-object v0, v0, Lcom/google/android/a/f/k;->a:[B

    iget v1, p0, Lcom/google/android/a/c/c/p;->k:I

    invoke-interface {p1, v0, v2, v1}, Lcom/google/android/a/c/f;->b([BII)V

    .line 143
    iget-object v0, p0, Lcom/google/android/a/c/c/p;->l:Lcom/google/android/a/f/k;

    invoke-virtual {v0, v2}, Lcom/google/android/a/f/k;->b(I)V

    .line 144
    iput-boolean v2, p0, Lcom/google/android/a/c/c/p;->m:Z

    .line 145
    return-void
.end method

.method public a(Lcom/google/android/a/f/k;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 153
    iget-object v0, p0, Lcom/google/android/a/c/c/p;->l:Lcom/google/android/a/f/k;

    iget-object v0, v0, Lcom/google/android/a/f/k;->a:[B

    iget v1, p0, Lcom/google/android/a/c/c/p;->k:I

    invoke-virtual {p1, v0, v2, v1}, Lcom/google/android/a/f/k;->a([BII)V

    .line 154
    iget-object v0, p0, Lcom/google/android/a/c/c/p;->l:Lcom/google/android/a/f/k;

    invoke-virtual {v0, v2}, Lcom/google/android/a/f/k;->b(I)V

    .line 155
    iput-boolean v2, p0, Lcom/google/android/a/c/c/p;->m:Z

    .line 156
    return-void
.end method

.method public b(I)V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 128
    iget-object v0, p0, Lcom/google/android/a/c/c/p;->l:Lcom/google/android/a/f/k;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/a/c/c/p;->l:Lcom/google/android/a/f/k;

    invoke-virtual {v0}, Lcom/google/android/a/f/k;->c()I

    move-result v0

    if-ge v0, p1, :cond_1

    .line 129
    :cond_0
    new-instance v0, Lcom/google/android/a/f/k;

    invoke-direct {v0, p1}, Lcom/google/android/a/f/k;-><init>(I)V

    iput-object v0, p0, Lcom/google/android/a/c/c/p;->l:Lcom/google/android/a/f/k;

    .line 131
    :cond_1
    iput p1, p0, Lcom/google/android/a/c/c/p;->k:I

    .line 132
    iput-boolean v1, p0, Lcom/google/android/a/c/c/p;->i:Z

    .line 133
    iput-boolean v1, p0, Lcom/google/android/a/c/c/p;->m:Z

    .line 134
    return-void
.end method

.method public c(I)J
    .locals 4

    .prologue
    .line 159
    iget-object v0, p0, Lcom/google/android/a/c/c/p;->g:[J

    aget-wide v0, v0, p1

    iget-object v2, p0, Lcom/google/android/a/c/c/p;->f:[I

    aget v2, v2, p1

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method
