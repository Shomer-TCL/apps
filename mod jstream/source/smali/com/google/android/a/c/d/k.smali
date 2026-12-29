.class final Lcom/google/android/a/c/d/k;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:Lcom/google/android/a/c/u;

.field private b:J

.field private c:Z

.field private d:I

.field private e:J

.field private f:Z

.field private g:Z

.field private h:Z

.field private i:J

.field private j:J

.field private k:Z


# direct methods
.method public constructor <init>(Lcom/google/android/a/c/u;)V
    .locals 0

    .prologue
    .line 398
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 399
    iput-object p1, p0, Lcom/google/android/a/c/d/k;->a:Lcom/google/android/a/c/u;

    .line 400
    return-void
.end method

.method private a(I)V
    .locals 8

    .prologue
    .line 450
    iget-boolean v0, p0, Lcom/google/android/a/c/d/k;->k:Z

    if-eqz v0, :cond_0

    const/4 v4, 0x1

    .line 451
    :goto_0
    iget-wide v0, p0, Lcom/google/android/a/c/d/k;->b:J

    iget-wide v2, p0, Lcom/google/android/a/c/d/k;->i:J

    sub-long/2addr v0, v2

    long-to-int v5, v0

    .line 452
    iget-object v1, p0, Lcom/google/android/a/c/d/k;->a:Lcom/google/android/a/c/u;

    iget-wide v2, p0, Lcom/google/android/a/c/d/k;->j:J

    const/4 v7, 0x0

    move v6, p1

    invoke-interface/range {v1 .. v7}, Lcom/google/android/a/c/u;->a(JIII[B)V

    .line 453
    return-void

    .line 450
    :cond_0
    const/4 v4, 0x0

    goto :goto_0
.end method


# virtual methods
.method public a()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 403
    iput-boolean v0, p0, Lcom/google/android/a/c/d/k;->f:Z

    .line 404
    iput-boolean v0, p0, Lcom/google/android/a/c/d/k;->g:Z

    .line 405
    iput-boolean v0, p0, Lcom/google/android/a/c/d/k;->h:Z

    .line 406
    return-void
.end method

.method public a(JI)V
    .locals 3

    .prologue
    .line 436
    iget-boolean v0, p0, Lcom/google/android/a/c/d/k;->g:Z

    if-eqz v0, :cond_1

    .line 438
    iget-boolean v0, p0, Lcom/google/android/a/c/d/k;->h:Z

    if-eqz v0, :cond_0

    .line 439
    iget-wide v0, p0, Lcom/google/android/a/c/d/k;->b:J

    sub-long v0, p1, v0

    long-to-int v0, v0

    .line 440
    add-int/2addr v0, p3

    invoke-direct {p0, v0}, Lcom/google/android/a/c/d/k;->a(I)V

    .line 442
    :cond_0
    iget-wide v0, p0, Lcom/google/android/a/c/d/k;->b:J

    iput-wide v0, p0, Lcom/google/android/a/c/d/k;->i:J

    .line 443
    iget-wide v0, p0, Lcom/google/android/a/c/d/k;->e:J

    iput-wide v0, p0, Lcom/google/android/a/c/d/k;->j:J

    .line 444
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/a/c/d/k;->h:Z

    .line 445
    iget-boolean v0, p0, Lcom/google/android/a/c/d/k;->c:Z

    iput-boolean v0, p0, Lcom/google/android/a/c/d/k;->k:Z

    .line 447
    :cond_1
    return-void
.end method

.method public a(JIIJ)V
    .locals 3

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 409
    iput-boolean v2, p0, Lcom/google/android/a/c/d/k;->g:Z

    .line 410
    iput-wide p5, p0, Lcom/google/android/a/c/d/k;->e:J

    .line 411
    iput v2, p0, Lcom/google/android/a/c/d/k;->d:I

    .line 412
    iput-wide p1, p0, Lcom/google/android/a/c/d/k;->b:J

    .line 414
    const/16 v0, 0x20

    if-lt p4, v0, :cond_0

    iget-boolean v0, p0, Lcom/google/android/a/c/d/k;->h:Z

    if-eqz v0, :cond_0

    .line 415
    invoke-direct {p0, p3}, Lcom/google/android/a/c/d/k;->a(I)V

    .line 416
    iput-boolean v2, p0, Lcom/google/android/a/c/d/k;->h:Z

    .line 419
    :cond_0
    const/16 v0, 0x10

    if-lt p4, v0, :cond_3

    const/16 v0, 0x15

    if-gt p4, v0, :cond_3

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/google/android/a/c/d/k;->c:Z

    .line 420
    iget-boolean v0, p0, Lcom/google/android/a/c/d/k;->c:Z

    if-nez v0, :cond_1

    const/16 v0, 0x9

    if-gt p4, v0, :cond_2

    :cond_1
    move v2, v1

    :cond_2
    iput-boolean v2, p0, Lcom/google/android/a/c/d/k;->f:Z

    .line 421
    return-void

    :cond_3
    move v0, v2

    .line 419
    goto :goto_0
.end method

.method public a([BII)V
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 424
    iget-boolean v0, p0, Lcom/google/android/a/c/d/k;->f:Z

    if-eqz v0, :cond_0

    .line 425
    add-int/lit8 v0, p2, 0x2

    iget v2, p0, Lcom/google/android/a/c/d/k;->d:I

    sub-int/2addr v0, v2

    .line 426
    if-ge v0, p3, :cond_2

    .line 427
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/google/android/a/c/d/k;->g:Z

    .line 428
    iput-boolean v1, p0, Lcom/google/android/a/c/d/k;->f:Z

    .line 433
    :cond_0
    :goto_1
    return-void

    :cond_1
    move v0, v1

    .line 427
    goto :goto_0

    .line 430
    :cond_2
    iget v0, p0, Lcom/google/android/a/c/d/k;->d:I

    sub-int v1, p3, p2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/google/android/a/c/d/k;->d:I

    goto :goto_1
.end method
