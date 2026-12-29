.class public abstract Lcom/google/android/a/an;
.super Lcom/google/android/a/ap;
.source "SourceFile"


# instance fields
.field private final a:[Lcom/google/android/a/am;

.field private b:[I

.field private c:[I

.field private d:Lcom/google/android/a/am;

.field private e:I

.field private f:J


# direct methods
.method public varargs constructor <init>([Lcom/google/android/a/al;)V
    .locals 3

    .prologue
    .line 43
    invoke-direct {p0}, Lcom/google/android/a/ap;-><init>()V

    .line 44
    array-length v0, p1

    new-array v0, v0, [Lcom/google/android/a/am;

    iput-object v0, p0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    .line 45
    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 46
    iget-object v1, p0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    aget-object v2, p1, v0

    invoke-interface {v2}, Lcom/google/android/a/al;->a()Lcom/google/android/a/am;

    move-result-object v2

    aput-object v2, v1, v0

    .line 45
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 48
    :cond_0
    return-void
.end method

.method private a(Lcom/google/android/a/am;)V
    .locals 2

    .prologue
    .line 261
    :try_start_0
    invoke-interface {p1}, Lcom/google/android/a/am;->b()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 265
    return-void

    .line 262
    :catch_0
    move-exception v0

    .line 263
    new-instance v1, Lcom/google/android/a/e;

    invoke-direct {v1, v0}, Lcom/google/android/a/e;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private b(J)J
    .locals 5

    .prologue
    .line 251
    iget-object v0, p0, Lcom/google/android/a/an;->d:Lcom/google/android/a/am;

    iget v1, p0, Lcom/google/android/a/an;->e:I

    invoke-interface {v0, v1}, Lcom/google/android/a/am;->b(I)J

    move-result-wide v0

    .line 252
    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 253
    invoke-virtual {p0, v0, v1}, Lcom/google/android/a/an;->a(J)V

    move-wide p1, v0

    .line 256
    :cond_0
    return-wide p1
.end method


# virtual methods
.method protected final a(JLcom/google/android/a/ai;Lcom/google/android/a/ak;)I
    .locals 7

    .prologue
    .line 209
    iget-object v0, p0, Lcom/google/android/a/an;->d:Lcom/google/android/a/am;

    iget v1, p0, Lcom/google/android/a/an;->e:I

    move-wide v2, p1

    move-object v4, p3

    move-object v5, p4

    invoke-interface/range {v0 .. v5}, Lcom/google/android/a/am;->a(IJLcom/google/android/a/ai;Lcom/google/android/a/ak;)I

    move-result v0

    return v0
.end method

.method protected a(IJZ)V
    .locals 4

    .prologue
    .line 109
    invoke-virtual {p0, p2, p3}, Lcom/google/android/a/an;->f(J)J

    move-result-wide v0

    .line 110
    iget-object v2, p0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    iget-object v3, p0, Lcom/google/android/a/an;->b:[I

    aget v3, v3, p1

    aget-object v2, v2, v3

    iput-object v2, p0, Lcom/google/android/a/an;->d:Lcom/google/android/a/am;

    .line 111
    iget-object v2, p0, Lcom/google/android/a/an;->c:[I

    aget v2, v2, p1

    iput v2, p0, Lcom/google/android/a/an;->e:I

    .line 112
    iget-object v2, p0, Lcom/google/android/a/an;->d:Lcom/google/android/a/am;

    iget v3, p0, Lcom/google/android/a/an;->e:I

    invoke-interface {v2, v3, v0, v1}, Lcom/google/android/a/am;->a(IJ)V

    .line 113
    invoke-virtual {p0, v0, v1}, Lcom/google/android/a/an;->a(J)V

    .line 114
    return-void
.end method

.method protected abstract a(J)V
.end method

.method protected final a(JJ)V
    .locals 7

    .prologue
    .line 126
    invoke-virtual {p0, p1, p2}, Lcom/google/android/a/an;->f(J)J

    move-result-wide v0

    .line 127
    iget-object v2, p0, Lcom/google/android/a/an;->d:Lcom/google/android/a/am;

    iget v3, p0, Lcom/google/android/a/an;->e:I

    invoke-interface {v2, v3, v0, v1}, Lcom/google/android/a/am;->b(IJ)Z

    move-result v6

    .line 128
    invoke-direct {p0, v0, v1}, Lcom/google/android/a/an;->b(J)J

    move-result-wide v2

    move-object v1, p0

    move-wide v4, p3

    .line 129
    invoke-virtual/range {v1 .. v6}, Lcom/google/android/a/an;->a(JJZ)V

    .line 130
    return-void
.end method

.method protected abstract a(JJZ)V
.end method

.method protected abstract a(Lcom/google/android/a/ah;)Z
.end method

.method protected final b(I)Lcom/google/android/a/ah;
    .locals 2

    .prologue
    .line 175
    iget-object v0, p0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    iget-object v1, p0, Lcom/google/android/a/an;->b:[I

    aget v1, v1, p1

    aget-object v0, v0, v1

    .line 176
    iget-object v1, p0, Lcom/google/android/a/an;->c:[I

    aget v1, v1, p1

    invoke-interface {v0, v1}, Lcom/google/android/a/am;->a(I)Lcom/google/android/a/ah;

    move-result-object v0

    return-object v0
.end method

.method protected final d(J)Z
    .locals 17

    .prologue
    .line 52
    const/4 v3, 0x1

    .line 53
    const/4 v2, 0x0

    :goto_0
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    array-length v4, v4

    if-ge v2, v4, :cond_0

    .line 54
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    aget-object v4, v4, v2

    move-wide/from16 v0, p1

    invoke-interface {v4, v0, v1}, Lcom/google/android/a/am;->a(J)Z

    move-result v4

    and-int/2addr v3, v4

    .line 53
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 56
    :cond_0
    if-nez v3, :cond_1

    .line 57
    const/4 v2, 0x0

    .line 103
    :goto_1
    return v2

    .line 60
    :cond_1
    const/4 v3, 0x0

    .line 61
    const/4 v2, 0x0

    :goto_2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    array-length v4, v4

    if-ge v2, v4, :cond_2

    .line 62
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    aget-object v4, v4, v2

    invoke-interface {v4}, Lcom/google/android/a/am;->c()I

    move-result v4

    add-int/2addr v3, v4

    .line 61
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 64
    :cond_2
    const-wide/16 v6, 0x0

    .line 65
    const/4 v4, 0x0

    .line 66
    new-array v8, v3, [I

    .line 67
    new-array v9, v3, [I

    .line 68
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    array-length v10, v2

    .line 69
    const/4 v2, 0x0

    move v3, v4

    move-wide v4, v6

    move v6, v2

    :goto_3
    if-ge v6, v10, :cond_7

    .line 70
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    aget-object v7, v2, v6

    .line 71
    invoke-interface {v7}, Lcom/google/android/a/am;->c()I

    move-result v11

    .line 72
    const/4 v2, 0x0

    move/from16 v16, v2

    move v2, v3

    move/from16 v3, v16

    :goto_4
    if-ge v3, v11, :cond_6

    .line 73
    invoke-interface {v7, v3}, Lcom/google/android/a/am;->a(I)Lcom/google/android/a/ah;

    move-result-object v12

    .line 76
    :try_start_0
    move-object/from16 v0, p0

    invoke-virtual {v0, v12}, Lcom/google/android/a/an;->a(Lcom/google/android/a/ah;)Z
    :try_end_0
    .catch Lcom/google/android/a/ad; {:try_start_0 .. :try_end_0} :catch_0

    move-result v13

    .line 80
    if-eqz v13, :cond_3

    .line 81
    aput v6, v8, v2

    .line 82
    aput v3, v9, v2

    .line 83
    add-int/lit8 v2, v2, 0x1

    .line 84
    const-wide/16 v14, -0x1

    cmp-long v13, v4, v14

    if-nez v13, :cond_4

    .line 72
    :cond_3
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 77
    :catch_0
    move-exception v2

    .line 78
    new-instance v3, Lcom/google/android/a/e;

    invoke-direct {v3, v2}, Lcom/google/android/a/e;-><init>(Ljava/lang/Throwable;)V

    throw v3

    .line 88
    :cond_4
    iget-wide v12, v12, Lcom/google/android/a/ah;->e:J

    .line 89
    const-wide/16 v14, -0x1

    cmp-long v14, v12, v14

    if-nez v14, :cond_5

    .line 90
    const-wide/16 v4, -0x1

    goto :goto_5

    .line 91
    :cond_5
    const-wide/16 v14, -0x2

    cmp-long v14, v12, v14

    if-eqz v14, :cond_3

    .line 94
    invoke-static {v4, v5, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    goto :goto_5

    .line 69
    :cond_6
    add-int/lit8 v3, v6, 0x1

    move v6, v3

    move v3, v2

    goto :goto_3

    .line 100
    :cond_7
    move-object/from16 v0, p0

    iput-wide v4, v0, Lcom/google/android/a/an;->f:J

    .line 101
    invoke-static {v8, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/google/android/a/an;->b:[I

    .line 102
    invoke-static {v9, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/google/android/a/an;->c:[I

    .line 103
    const/4 v2, 0x1

    goto/16 :goto_1
.end method

.method protected final e(J)V
    .locals 3

    .prologue
    .line 118
    invoke-virtual {p0, p1, p2}, Lcom/google/android/a/an;->f(J)J

    move-result-wide v0

    .line 119
    iget-object v2, p0, Lcom/google/android/a/an;->d:Lcom/google/android/a/am;

    invoke-interface {v2, v0, v1}, Lcom/google/android/a/am;->b(J)V

    .line 120
    invoke-direct {p0, v0, v1}, Lcom/google/android/a/an;->b(J)J

    .line 121
    return-void
.end method

.method protected f(J)J
    .locals 1

    .prologue
    .line 190
    return-wide p1
.end method

.method protected g()V
    .locals 2

    .prologue
    .line 156
    iget-object v0, p0, Lcom/google/android/a/an;->d:Lcom/google/android/a/am;

    iget v1, p0, Lcom/google/android/a/an;->e:I

    invoke-interface {v0, v1}, Lcom/google/android/a/am;->c(I)V

    .line 157
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/a/an;->d:Lcom/google/android/a/am;

    .line 158
    return-void
.end method

.method protected n()J
    .locals 2

    .prologue
    .line 134
    iget-object v0, p0, Lcom/google/android/a/an;->d:Lcom/google/android/a/am;

    invoke-interface {v0}, Lcom/google/android/a/am;->d()J

    move-result-wide v0

    return-wide v0
.end method

.method protected o()J
    .locals 2

    .prologue
    .line 139
    iget-wide v0, p0, Lcom/google/android/a/an;->f:J

    return-wide v0
.end method

.method protected p()V
    .locals 3

    .prologue
    .line 144
    iget-object v0, p0, Lcom/google/android/a/an;->d:Lcom/google/android/a/am;

    if-eqz v0, :cond_1

    .line 145
    iget-object v0, p0, Lcom/google/android/a/an;->d:Lcom/google/android/a/am;

    invoke-direct {p0, v0}, Lcom/google/android/a/an;->a(Lcom/google/android/a/am;)V

    .line 152
    :cond_0
    return-void

    .line 147
    :cond_1
    iget-object v0, p0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    array-length v1, v0

    .line 148
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    .line 149
    iget-object v2, p0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    aget-object v2, v2, v0

    invoke-direct {p0, v2}, Lcom/google/android/a/an;->a(Lcom/google/android/a/am;)V

    .line 148
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method protected q()V
    .locals 3

    .prologue
    .line 162
    iget-object v0, p0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    array-length v1, v0

    .line 163
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    .line 164
    iget-object v2, p0, Lcom/google/android/a/an;->a:[Lcom/google/android/a/am;

    aget-object v2, v2, v0

    invoke-interface {v2}, Lcom/google/android/a/am;->e()V

    .line 163
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 166
    :cond_0
    return-void
.end method

.method protected final r()I
    .locals 1

    .prologue
    .line 170
    iget-object v0, p0, Lcom/google/android/a/an;->c:[I

    array-length v0, v0

    return v0
.end method
