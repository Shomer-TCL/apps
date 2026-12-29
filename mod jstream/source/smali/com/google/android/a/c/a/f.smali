.class final Lcom/google/android/a/c/a/f;
.super Lcom/google/android/a/c/a/d;
.source "SourceFile"


# instance fields
.field private final b:Lcom/google/android/a/f/k;

.field private final c:Lcom/google/android/a/f/k;

.field private d:I

.field private e:Z

.field private f:I


# direct methods
.method public constructor <init>(Lcom/google/android/a/c/u;)V
    .locals 2

    .prologue
    .line 61
    invoke-direct {p0, p1}, Lcom/google/android/a/c/a/d;-><init>(Lcom/google/android/a/c/u;)V

    .line 62
    new-instance v0, Lcom/google/android/a/f/k;

    sget-object v1, Lcom/google/android/a/f/i;->a:[B

    invoke-direct {v0, v1}, Lcom/google/android/a/f/k;-><init>([B)V

    iput-object v0, p0, Lcom/google/android/a/c/a/f;->b:Lcom/google/android/a/f/k;

    .line 63
    new-instance v0, Lcom/google/android/a/f/k;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lcom/google/android/a/f/k;-><init>(I)V

    iput-object v0, p0, Lcom/google/android/a/c/a/f;->c:Lcom/google/android/a/f/k;

    .line 64
    return-void
.end method

.method private b(Lcom/google/android/a/f/k;)Lcom/google/android/a/c/a/g;
    .locals 8

    .prologue
    const/4 v4, -0x1

    const/4 v3, 0x0

    .line 147
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/google/android/a/f/k;->b(I)V

    .line 148
    invoke-virtual {p1}, Lcom/google/android/a/f/k;->f()I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    add-int/lit8 v2, v0, 0x1

    .line 149
    const/4 v0, 0x3

    if-eq v2, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v0}, Lcom/google/android/a/f/b;->b(Z)V

    .line 150
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 151
    invoke-virtual {p1}, Lcom/google/android/a/f/k;->f()I

    move-result v0

    and-int/lit8 v6, v0, 0x1f

    move v0, v3

    .line 152
    :goto_1
    if-ge v0, v6, :cond_1

    .line 153
    invoke-static {p1}, Lcom/google/android/a/f/i;->a(Lcom/google/android/a/f/k;)[B

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_0
    move v0, v3

    .line 149
    goto :goto_0

    .line 155
    :cond_1
    invoke-virtual {p1}, Lcom/google/android/a/f/k;->f()I

    move-result v5

    move v0, v3

    .line 156
    :goto_2
    if-ge v0, v5, :cond_2

    .line 157
    invoke-static {p1}, Lcom/google/android/a/f/i;->a(Lcom/google/android/a/f/k;)[B

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 160
    :cond_2
    const/high16 v5, 0x3f800000    # 1.0f

    .line 163
    if-lez v6, :cond_3

    .line 165
    new-instance v4, Lcom/google/android/a/f/j;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-direct {v4, v0}, Lcom/google/android/a/f/j;-><init>([B)V

    .line 167
    add-int/lit8 v0, v2, 0x1

    mul-int/lit8 v0, v0, 0x8

    invoke-virtual {v4, v0}, Lcom/google/android/a/f/j;->a(I)V

    .line 168
    invoke-static {v4}, Lcom/google/android/a/f/c;->a(Lcom/google/android/a/f/j;)Lcom/google/android/a/f/d;

    move-result-object v0

    .line 169
    iget v3, v0, Lcom/google/android/a/f/d;->a:I

    .line 170
    iget v4, v0, Lcom/google/android/a/f/d;->b:I

    .line 171
    iget v5, v0, Lcom/google/android/a/f/d;->c:F

    .line 174
    :goto_3
    new-instance v0, Lcom/google/android/a/c/a/g;

    invoke-direct/range {v0 .. v5}, Lcom/google/android/a/c/a/g;-><init>(Ljava/util/List;IIIF)V

    return-object v0

    :cond_3
    move v3, v4

    goto :goto_3
.end method


# virtual methods
.method protected a(Lcom/google/android/a/f/k;J)V
    .locals 12

    .prologue
    const/4 v0, 0x0

    const/4 v2, -0x1

    const/4 v11, 0x1

    const/4 v6, 0x0

    .line 86
    invoke-virtual {p1}, Lcom/google/android/a/f/k;->f()I

    move-result v1

    .line 87
    invoke-virtual {p1}, Lcom/google/android/a/f/k;->i()I

    move-result v3

    .line 88
    int-to-long v4, v3

    const-wide/16 v8, 0x3e8

    mul-long/2addr v4, v8

    add-long v8, p2, v4

    .line 90
    if-nez v1, :cond_1

    iget-boolean v3, p0, Lcom/google/android/a/c/a/f;->e:Z

    if-nez v3, :cond_1

    .line 91
    new-instance v1, Lcom/google/android/a/f/k;

    invoke-virtual {p1}, Lcom/google/android/a/f/k;->b()I

    move-result v3

    new-array v3, v3, [B

    invoke-direct {v1, v3}, Lcom/google/android/a/f/k;-><init>([B)V

    .line 92
    iget-object v3, v1, Lcom/google/android/a/f/k;->a:[B

    invoke-virtual {p1}, Lcom/google/android/a/f/k;->b()I

    move-result v4

    invoke-virtual {p1, v3, v6, v4}, Lcom/google/android/a/f/k;->a([BII)V

    .line 94
    invoke-direct {p0, v1}, Lcom/google/android/a/c/a/f;->b(Lcom/google/android/a/f/k;)Lcom/google/android/a/c/a/g;

    move-result-object v3

    .line 95
    iget v1, v3, Lcom/google/android/a/c/a/g;->b:I

    iput v1, p0, Lcom/google/android/a/c/a/f;->d:I

    .line 98
    const-string v1, "video/avc"

    invoke-virtual {p0}, Lcom/google/android/a/c/a/f;->a()J

    move-result-wide v4

    iget v6, v3, Lcom/google/android/a/c/a/g;->d:I

    iget v7, v3, Lcom/google/android/a/c/a/g;->e:I

    iget-object v8, v3, Lcom/google/android/a/c/a/g;->a:Ljava/util/List;

    iget v10, v3, Lcom/google/android/a/c/a/g;->c:F

    move v3, v2

    move v9, v2

    invoke-static/range {v0 .. v10}, Lcom/google/android/a/ah;->a(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;IF)Lcom/google/android/a/ah;

    move-result-object v0

    .line 102
    iget-object v1, p0, Lcom/google/android/a/c/a/f;->a:Lcom/google/android/a/c/u;

    invoke-interface {v1, v0}, Lcom/google/android/a/c/u;->a(Lcom/google/android/a/ah;)V

    .line 103
    iput-boolean v11, p0, Lcom/google/android/a/c/a/f;->e:Z

    .line 136
    :cond_0
    :goto_0
    return-void

    .line 104
    :cond_1
    if-ne v1, v11, :cond_0

    .line 108
    iget-object v1, p0, Lcom/google/android/a/c/a/f;->c:Lcom/google/android/a/f/k;

    iget-object v1, v1, Lcom/google/android/a/f/k;->a:[B

    .line 109
    aput-byte v6, v1, v6

    .line 110
    aput-byte v6, v1, v11

    .line 111
    const/4 v2, 0x2

    aput-byte v6, v1, v2

    .line 112
    iget v1, p0, Lcom/google/android/a/c/a/f;->d:I

    rsub-int/lit8 v1, v1, 0x4

    move v5, v6

    .line 118
    :goto_1
    invoke-virtual {p1}, Lcom/google/android/a/f/k;->b()I

    move-result v2

    if-lez v2, :cond_2

    .line 120
    iget-object v2, p0, Lcom/google/android/a/c/a/f;->c:Lcom/google/android/a/f/k;

    iget-object v2, v2, Lcom/google/android/a/f/k;->a:[B

    iget v3, p0, Lcom/google/android/a/c/a/f;->d:I

    invoke-virtual {p1, v2, v1, v3}, Lcom/google/android/a/f/k;->a([BII)V

    .line 121
    iget-object v2, p0, Lcom/google/android/a/c/a/f;->c:Lcom/google/android/a/f/k;

    invoke-virtual {v2, v6}, Lcom/google/android/a/f/k;->b(I)V

    .line 122
    iget-object v2, p0, Lcom/google/android/a/c/a/f;->c:Lcom/google/android/a/f/k;

    invoke-virtual {v2}, Lcom/google/android/a/f/k;->o()I

    move-result v2

    .line 125
    iget-object v3, p0, Lcom/google/android/a/c/a/f;->b:Lcom/google/android/a/f/k;

    invoke-virtual {v3, v6}, Lcom/google/android/a/f/k;->b(I)V

    .line 126
    iget-object v3, p0, Lcom/google/android/a/c/a/f;->a:Lcom/google/android/a/c/u;

    iget-object v4, p0, Lcom/google/android/a/c/a/f;->b:Lcom/google/android/a/f/k;

    const/4 v7, 0x4

    invoke-interface {v3, v4, v7}, Lcom/google/android/a/c/u;->a(Lcom/google/android/a/f/k;I)V

    .line 127
    add-int/lit8 v3, v5, 0x4

    .line 130
    iget-object v4, p0, Lcom/google/android/a/c/a/f;->a:Lcom/google/android/a/c/u;

    invoke-interface {v4, p1, v2}, Lcom/google/android/a/c/u;->a(Lcom/google/android/a/f/k;I)V

    .line 131
    add-int v5, v3, v2

    goto :goto_1

    .line 133
    :cond_2
    iget-object v1, p0, Lcom/google/android/a/c/a/f;->a:Lcom/google/android/a/c/u;

    iget v2, p0, Lcom/google/android/a/c/a/f;->f:I

    if-ne v2, v11, :cond_3

    move v4, v11

    :goto_2
    move-wide v2, v8

    move-object v7, v0

    invoke-interface/range {v1 .. v7}, Lcom/google/android/a/c/u;->a(JIII[B)V

    goto :goto_0

    :cond_3
    move v4, v6

    goto :goto_2
.end method

.method protected a(Lcom/google/android/a/f/k;)Z
    .locals 4

    .prologue
    .line 73
    invoke-virtual {p1}, Lcom/google/android/a/f/k;->f()I

    move-result v0

    .line 74
    shr-int/lit8 v1, v0, 0x4

    and-int/lit8 v1, v1, 0xf

    .line 75
    and-int/lit8 v0, v0, 0xf

    .line 77
    const/4 v2, 0x7

    if-eq v0, v2, :cond_0

    .line 78
    new-instance v1, Lcom/google/android/a/c/a/e;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Video format not supported: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/google/android/a/c/a/e;-><init>(Ljava/lang/String;)V

    throw v1

    .line 80
    :cond_0
    iput v1, p0, Lcom/google/android/a/c/a/f;->f:I

    .line 81
    const/4 v0, 0x5

    if-eq v1, v0, :cond_1

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
