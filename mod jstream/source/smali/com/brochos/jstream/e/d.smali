.class Lcom/brochos/jstream/e/d;
.super Lorg/apache/http/message/BasicLineParser;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/brochos/jstream/e/b;


# direct methods
.method private constructor <init>(Lcom/brochos/jstream/e/b;)V
    .locals 0

    .prologue
    .line 358
    iput-object p1, p0, Lcom/brochos/jstream/e/d;->a:Lcom/brochos/jstream/e/b;

    .line 359
    invoke-direct {p0}, Lorg/apache/http/message/BasicLineParser;-><init>()V

    .line 360
    return-void
.end method

.method synthetic constructor <init>(Lcom/brochos/jstream/e/b;Lcom/brochos/jstream/e/c;)V
    .locals 0

    .prologue
    .line 356
    invoke-direct {p0, p1}, Lcom/brochos/jstream/e/d;-><init>(Lcom/brochos/jstream/e/b;)V

    return-void
.end method


# virtual methods
.method public hasProtocolVersion(Lorg/apache/http/util/CharArrayBuffer;Lorg/apache/http/message/ParserCursor;)Z
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 365
    invoke-super {p0, p1, p2}, Lorg/apache/http/message/BasicLineParser;->hasProtocolVersion(Lorg/apache/http/util/CharArrayBuffer;Lorg/apache/http/message/ParserCursor;)Z

    move-result v0

    .line 366
    if-eqz v0, :cond_0

    .line 390
    :goto_0
    return v1

    .line 369
    :cond_0
    invoke-virtual {p2}, Lorg/apache/http/message/ParserCursor;->getPos()I

    move-result v0

    .line 371
    const-string v3, "ICY"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    .line 373
    invoke-virtual {p1}, Lorg/apache/http/util/CharArrayBuffer;->length()I

    move-result v4

    if-ge v4, v3, :cond_1

    move v1, v2

    .line 375
    goto :goto_0

    .line 378
    :cond_1
    if-gez v0, :cond_3

    .line 381
    invoke-virtual {p1}, Lorg/apache/http/util/CharArrayBuffer;->length()I

    move-result v0

    sub-int/2addr v0, v3

    .line 390
    :cond_2
    add-int v4, v0, v3

    invoke-virtual {p1}, Lorg/apache/http/util/CharArrayBuffer;->length()I

    move-result v5

    if-gt v4, v5, :cond_4

    add-int/2addr v3, v0

    invoke-virtual {p1, v0, v3}, Lorg/apache/http/util/CharArrayBuffer;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v3, "ICY"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    move v0, v1

    :goto_1
    move v1, v0

    goto :goto_0

    .line 382
    :cond_3
    if-nez v0, :cond_2

    .line 384
    :goto_2
    invoke-virtual {p1}, Lorg/apache/http/util/CharArrayBuffer;->length()I

    move-result v4

    if-ge v0, v4, :cond_2

    invoke-virtual {p1, v0}, Lorg/apache/http/util/CharArrayBuffer;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lorg/apache/http/protocol/HTTP;->isWhitespace(C)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 386
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    move v0, v2

    .line 390
    goto :goto_1
.end method

.method public parseProtocolVersion(Lorg/apache/http/util/CharArrayBuffer;Lorg/apache/http/message/ParserCursor;)Lorg/apache/http/ProtocolVersion;
    .locals 5

    .prologue
    .line 398
    if-nez p1, :cond_0

    .line 399
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Char array buffer may not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 401
    :cond_0
    if-nez p2, :cond_1

    .line 402
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Parser cursor may not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 405
    :cond_1
    const-string v0, "ICY"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 407
    invoke-virtual {p2}, Lorg/apache/http/message/ParserCursor;->getPos()I

    move-result v1

    .line 408
    invoke-virtual {p2}, Lorg/apache/http/message/ParserCursor;->getUpperBound()I

    move-result v2

    .line 410
    invoke-virtual {p0, p1, p2}, Lcom/brochos/jstream/e/d;->skipWhitespace(Lorg/apache/http/util/CharArrayBuffer;Lorg/apache/http/message/ParserCursor;)V

    .line 412
    invoke-virtual {p2}, Lorg/apache/http/message/ParserCursor;->getPos()I

    move-result v3

    .line 415
    add-int v4, v3, v0

    add-int/lit8 v4, v4, 0x4

    if-le v4, v2, :cond_2

    .line 417
    new-instance v0, Lorg/apache/http/ParseException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Not a valid protocol version: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1, v1, v2}, Lorg/apache/http/util/CharArrayBuffer;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/http/ParseException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 423
    :cond_2
    add-int v1, v3, v0

    invoke-virtual {p1, v3, v1}, Lorg/apache/http/util/CharArrayBuffer;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ICY"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 424
    invoke-super {p0, p1, p2}, Lorg/apache/http/message/BasicLineParser;->parseProtocolVersion(Lorg/apache/http/util/CharArrayBuffer;Lorg/apache/http/message/ParserCursor;)Lorg/apache/http/ProtocolVersion;

    move-result-object v0

    .line 429
    :goto_0
    return-object v0

    .line 427
    :cond_3
    add-int/2addr v0, v3

    invoke-virtual {p2, v0}, Lorg/apache/http/message/ParserCursor;->updatePos(I)V

    .line 429
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/brochos/jstream/e/d;->createProtocolVersion(II)Lorg/apache/http/ProtocolVersion;

    move-result-object v0

    goto :goto_0
.end method

.method public parseStatusLine(Lorg/apache/http/util/CharArrayBuffer;Lorg/apache/http/message/ParserCursor;)Lorg/apache/http/StatusLine;
    .locals 1

    .prologue
    .line 435
    invoke-super {p0, p1, p2}, Lorg/apache/http/message/BasicLineParser;->parseStatusLine(Lorg/apache/http/util/CharArrayBuffer;Lorg/apache/http/message/ParserCursor;)Lorg/apache/http/StatusLine;

    move-result-object v0

    return-object v0
.end method
