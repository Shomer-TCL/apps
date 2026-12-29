.class public Lcom/brochos/jstream/streamer/c;
.super Ljava/io/BufferedInputStream;
.source "SourceFile"


# instance fields
.field protected a:I

.field protected b:I

.field private c:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;ILandroid/os/Handler;)V
    .locals 2

    .prologue
    const/4 v1, -0x1

    .line 28
    const v0, 0xc800

    invoke-direct {p0, p1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 22
    iput v1, p0, Lcom/brochos/jstream/streamer/c;->a:I

    .line 23
    iput v1, p0, Lcom/brochos/jstream/streamer/c;->b:I

    .line 29
    iput-object p3, p0, Lcom/brochos/jstream/streamer/c;->c:Landroid/os/Handler;

    .line 30
    iput p2, p0, Lcom/brochos/jstream/streamer/c;->a:I

    .line 31
    iget v0, p0, Lcom/brochos/jstream/streamer/c;->a:I

    iput v0, p0, Lcom/brochos/jstream/streamer/c;->b:I

    .line 32
    return-void
.end method


# virtual methods
.method protected a()V
    .locals 5

    .prologue
    .line 77
    invoke-super {p0}, Ljava/io/BufferedInputStream;->read()I

    move-result v2

    .line 78
    mul-int/lit8 v1, v2, 0x10

    .line 79
    if-gez v1, :cond_1

    .line 109
    :cond_0
    :goto_0
    return-void

    .line 88
    :cond_1
    new-array v3, v1, [B

    .line 90
    const/4 v0, 0x0

    .line 97
    :goto_1
    if-lez v1, :cond_2

    .line 98
    invoke-super {p0, v3, v0, v1}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v4

    .line 99
    add-int/2addr v0, v4

    .line 100
    sub-int/2addr v1, v4

    .line 101
    goto :goto_1

    .line 104
    :cond_2
    if-lez v2, :cond_0

    .line 105
    invoke-virtual {p0, v3}, Lcom/brochos/jstream/streamer/c;->a([B)V

    goto :goto_0
.end method

.method protected a([B)V
    .locals 7

    .prologue
    const/16 v6, 0x27

    .line 116
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "ISO-8859-8"

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 120
    :goto_0
    new-instance v2, Ljava/util/StringTokenizer;

    const-string v1, ";\u0000"

    invoke-direct {v2, v0, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    :cond_0
    :goto_1
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 122
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v3

    .line 123
    const/16 v0, 0x3d

    invoke-virtual {v3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 124
    const/4 v0, -0x1

    if-eq v4, v0, :cond_0

    .line 126
    add-int/lit8 v0, v4, 0x1

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v6, :cond_1

    add-int/lit8 v0, v4, 0x2

    .line 130
    :goto_2
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v6, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 133
    :goto_3
    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 134
    invoke-virtual {v3, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 135
    const-string v1, "StreamTitle"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/brochos/jstream/streamer/c;->c:Landroid/os/Handler;

    if-eqz v1, :cond_0

    .line 136
    iget-object v1, p0, Lcom/brochos/jstream/streamer/c;->c:Landroid/os/Handler;

    const v3, 0x95a89

    invoke-virtual {v1, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 137
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 138
    iget-object v0, p0, Lcom/brochos/jstream/streamer/c;->c:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    .line 117
    :catch_0
    move-exception v0

    .line 118
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    goto :goto_0

    .line 126
    :cond_1
    add-int/lit8 v0, v4, 0x1

    goto :goto_2

    .line 130
    :cond_2
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    goto :goto_3

    .line 141
    :cond_3
    return-void
.end method

.method public read([BII)I
    .locals 2

    .prologue
    .line 46
    iget v0, p0, Lcom/brochos/jstream/streamer/c;->b:I

    if-lez v0, :cond_0

    .line 47
    iget v0, p0, Lcom/brochos/jstream/streamer/c;->b:I

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 49
    invoke-super {p0, p1, p2, v0}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v0

    .line 51
    iget v1, p0, Lcom/brochos/jstream/streamer/c;->b:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/brochos/jstream/streamer/c;->b:I

    .line 66
    :goto_0
    return v0

    .line 53
    :cond_0
    iget v0, p0, Lcom/brochos/jstream/streamer/c;->b:I

    if-nez v0, :cond_1

    .line 55
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/c;->a()V

    .line 58
    iget v0, p0, Lcom/brochos/jstream/streamer/c;->b:I

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 60
    invoke-super {p0, p1, p2, v0}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v0

    .line 62
    iget v1, p0, Lcom/brochos/jstream/streamer/c;->a:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/brochos/jstream/streamer/c;->b:I

    goto :goto_0

    .line 66
    :cond_1
    invoke-super {p0, p1, p2, p3}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v0

    goto :goto_0
.end method
