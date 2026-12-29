.class public Lcom/brochos/jstream/e/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private a:Ljava/lang/Thread;

.field private b:Ljava/net/Socket;

.field private c:Ljava/io/InputStream;

.field private d:[B

.field private e:I

.field private f:Landroid/os/Handler;
.field private g:Lcom/brochos/jstream/e/h;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 460
    return-void
.end method

.method private final a()Lcom/brochos/jstream/e/a;
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 308
    iget-object v0, p0, Lcom/brochos/jstream/e/b;->c:Ljava/io/InputStream;

    iget-object v1, p0, Lcom/brochos/jstream/e/b;->d:[B

    invoke-static {v0, v1}, Lcom/brochos/jstream/e/b;->a(Ljava/io/InputStream;[B)Ljava/lang/String;

    move-result-object v0

    .line 310
    new-instance v1, Ljava/util/StringTokenizer;

    invoke-direct {v1, v0}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 311
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v0

    const/4 v2, 0x3

    if-ge v0, v2, :cond_1

    const/4 v0, 0x0

    .line 353
    :cond_0
    return-object v0

    .line 312
    :cond_1
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    .line 313
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v3

    .line 314
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v1

    .line 316
    new-instance v0, Lcom/brochos/jstream/e/a;

    invoke-direct {v0, v2, v3, v1}, Lcom/brochos/jstream/e/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    const-string v1, ": *"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 320
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/brochos/jstream/e/b;->c:Ljava/io/InputStream;

    iget-object v3, p0, Lcom/brochos/jstream/e/b;->d:[B

    invoke-static {v2, v3}, Lcom/brochos/jstream/e/b;->a(Ljava/io/InputStream;[B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_0

    .line 321
    const/4 v3, 0x2

    invoke-virtual {v1, v2, v3}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;I)[Ljava/lang/String;

    move-result-object v2

    .line 322
    array-length v3, v2

    if-le v3, v4, :cond_2

    .line 323
    const/4 v3, 0x0

    aget-object v3, v2, v3

    aget-object v2, v2, v4

    invoke-virtual {v0, v3, v2}, Lcom/brochos/jstream/e/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method private static final a(Ljava/io/InputStream;[B)Ljava/lang/String;
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 61
    move v0, v1

    .line 66
    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_2

    .line 67
    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    new-instance v0, Ljava/io/IOException;

    const-string v1, "ForwardSock - ConnectClosed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 69
    :cond_1
    const/16 v3, 0xd

    if-eq v2, v3, :cond_0

    .line 70
    int-to-byte v2, v2

    aput-byte v2, p1, v0

    .line 71
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 75
    :cond_2
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p1, v1, v0}, Ljava/lang/String;-><init>([BII)V

    .line 79
    return-object v2
.end method

.method private a(Lcom/brochos/jstream/e/a;)Z
    .locals 13

    .prologue
    const/4 v3, -0x1

    const/4 v5, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 141
    :try_start_0
    iget-object v0, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v7

    .line 147
    invoke-virtual {p1}, Lcom/brochos/jstream/e/a;->a()Ljava/lang/String;

    move-result-object v0
    iget-object v1, p0, Lcom/brochos/jstream/e/b;->g:Lcom/brochos/jstream/e/h;
    if-eqz v1, :reject_flip
    iget-object v6, v1, Lcom/brochos/jstream/e/h;->f:Ljava/lang/String;
    if-eqz v6, :reject_flip
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "/"
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, "/1.mp3"
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :allow_flip
    :reject_flip
    const/4 v0, 0x1
    return v0
    :allow_flip


    .line 148
    const/16 v1, 0x2f

    invoke-virtual {v0, v1, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 149
    if-gt v1, v5, :cond_0

    move v0, v4

    .line 300
    :goto_0
    return v0

    .line 142
    :catch_0
    move-exception v0

    move v0, v5

    .line 144
    goto :goto_0

    .line 151
    :cond_0
    invoke-virtual {v0, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 152
    const-string v8, ""

    .line 153
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    if-le v8, v1, :cond_1

    .line 154
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 159
    :cond_1
    :try_start_1
    new-instance v0, Ljava/lang/String;

    const/16 v1, 0xa

    invoke-static {v6, v1}, Lcom/brochos/jstream/f/b;->a(Ljava/lang/String;I)[B

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 173
    :goto_1
    new-instance v1, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v1}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>()V

    .line 174
    new-instance v6, Lorg/apache/http/conn/scheme/SchemeRegistry;

    invoke-direct {v6}, Lorg/apache/http/conn/scheme/SchemeRegistry;-><init>()V

    .line 175
    new-instance v8, Lorg/apache/http/conn/scheme/Scheme;

    const-string v9, "http"

    invoke-static {}, Lorg/apache/http/conn/scheme/PlainSocketFactory;->getSocketFactory()Lorg/apache/http/conn/scheme/PlainSocketFactory;

    move-result-object v10

    const/16 v11, 0x50

    invoke-direct {v8, v9, v10, v11}, Lorg/apache/http/conn/scheme/Scheme;-><init>(Ljava/lang/String;Lorg/apache/http/conn/scheme/SocketFactory;I)V

    invoke-virtual {v6, v8}, Lorg/apache/http/conn/scheme/SchemeRegistry;->register(Lorg/apache/http/conn/scheme/Scheme;)Lorg/apache/http/conn/scheme/Scheme;

    .line 176
    new-instance v8, Lcom/brochos/jstream/e/e;

    invoke-virtual {v1}, Lorg/apache/http/impl/client/DefaultHttpClient;->getParams()Lorg/apache/http/params/HttpParams;

    move-result-object v9

    invoke-direct {v8, p0, v9, v6, v2}, Lcom/brochos/jstream/e/e;-><init>(Lcom/brochos/jstream/e/b;Lorg/apache/http/params/HttpParams;Lorg/apache/http/conn/scheme/SchemeRegistry;Lcom/brochos/jstream/e/c;)V

    .line 177
    new-instance v6, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-virtual {v1}, Lorg/apache/http/impl/client/DefaultHttpClient;->getParams()Lorg/apache/http/params/HttpParams;

    move-result-object v1

    invoke-direct {v6, v8, v1}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/conn/ClientConnectionManager;Lorg/apache/http/params/HttpParams;)V

    .line 182
    :try_start_2
    new-instance v8, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v8, v0}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    .line 190
    invoke-virtual {p1}, Lcom/brochos/jstream/e/a;->b()Ljava/util/HashMap;

    move-result-object v0

    .line 191
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 192
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 193
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v8, v1, v0}, Lorg/apache/http/client/methods/HttpGet;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 160
    :catch_1
    move-exception v0

    move-object v0, v2

    .line 161
    goto :goto_1

    .line 183
    :catch_2
    move-exception v0

    move v0, v5

    .line 187
    goto :goto_0

    .line 196
    :cond_2
    const-string v0, "Icy-MetaData"

    const-string v1, "1"

    invoke-virtual {v8, v0, v1}, Lorg/apache/http/client/methods/HttpGet;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    :try_start_3
    invoke-virtual {v6, v8}, Lorg/apache/http/impl/client/DefaultHttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v1

    .line 207
    invoke-interface {v1}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/StatusLine;->getStatusCode()I

    .line 208
    invoke-interface {v1}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;
    :try_end_3
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_6

    move-result-object v0

    move-object v6, v0

    .line 228
    :goto_3
    if-nez v1, :cond_3

    move v0, v5

    .line 230
    goto/16 :goto_0

    .line 210
    :catch_3
    move-exception v0

    move-object v6, v2

    move-object v1, v2

    .line 225
    goto :goto_3

    .line 213
    :catch_4
    move-exception v0

    move-object v6, v2

    move-object v1, v2

    .line 225
    goto :goto_3

    .line 216
    :catch_5
    move-exception v0

    move-object v6, v2

    move-object v1, v2

    .line 225
    goto :goto_3

    .line 220
    :catch_6
    move-exception v0

    move-object v6, v2

    move-object v1, v2

    .line 224
    goto :goto_3

    .line 233
    :cond_3
    invoke-interface {v1}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;
    move-result-object v0
    invoke-interface {v0}, Lorg/apache/http/StatusLine;->getStatusCode()I
    move-result v11
    const/16 v0, 0xc8
    if-lt v11, v0, :shomer_http_reject
    const/16 v0, 0x12b
    if-gt v11, v0, :shomer_http_reject
    const-string v0, "Content-Type"
    invoke-interface {v1, v0}, Lorg/apache/http/HttpResponse;->getLastHeader(Ljava/lang/String;)Lorg/apache/http/Header;
    move-result-object v0
    if-eqz v0, :shomer_audio
    invoke-interface {v0}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lcom/brochos/jstream/streamer/ShomerFailure;->isDocumentMime(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :shomer_audio
    const/16 v0, 0x534d
    const/4 v11, 0x0
    goto :shomer_reject
    :shomer_http_reject
    const/16 v0, 0x5348
    :shomer_reject
    iget-object v9, p0, Lcom/brochos/jstream/e/b;->f:Landroid/os/Handler;
    if-eqz v9, :shomer_abort
    const/16 v10, 0xc
    invoke-virtual {v9, v10, v0, v11}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;
    move-result-object v9
    invoke-virtual {v9}, Landroid/os/Message;->sendToTarget()V
    :shomer_abort
    invoke-virtual {v8}, Lorg/apache/http/client/methods/HttpGet;->abort()V
    const/4 v0, 0x1
    return v0
    :shomer_audio
    const-string v0, "icy-metaint"

    invoke-interface {v1, v0}, Lorg/apache/http/HttpResponse;->getLastHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v0

    .line 235
    if-eqz v0, :cond_d

    .line 237
    :try_start_4
    invoke-interface {v0}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_7

    move-result v0

    .line 241
    :goto_4
    const-string v5, "icy-metaint"

    invoke-interface {v1, v5}, Lorg/apache/http/HttpResponse;->removeHeaders(Ljava/lang/String;)V

    .line 244
    :goto_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-interface {v1}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, "\r\n"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 245
    invoke-interface {v1}, Lorg/apache/http/HttpResponse;->getAllHeaders()[Lorg/apache/http/Header;

    move-result-object v8

    array-length v9, v8

    move v1, v4

    :goto_6
    if-ge v1, v9, :cond_4

    aget-object v10, v8, v1

    .line 246
    invoke-interface {v10}, Lorg/apache/http/Header;->getName()Ljava/lang/String;

    move-result-object v11

    .line 247
    invoke-interface {v10}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v10

    .line 248
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ": "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "\r\n"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 238
    :catch_7
    move-exception v0

    move v0, v3

    goto :goto_4

    .line 251
    :cond_4
    const-string v1, "\r\n"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 257
    const/4 v5, 0x0

    .line 260
    :try_start_5
    invoke-virtual {v7, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_8
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 262
    :try_start_6
    invoke-interface {v6}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;
    :try_end_6
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_6 .. :try_end_6} :catch_9
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_6} :catch_a
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_b
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-result-object v2

    .line 274
    if-le v0, v3, :cond_5

    .line 275
    :try_start_7
    new-instance v1, Lcom/brochos/jstream/streamer/c;

    iget-object v5, p0, Lcom/brochos/jstream/e/b;->f:Landroid/os/Handler;

    invoke-direct {v1, v2, v0, v5}, Lcom/brochos/jstream/streamer/c;-><init>(Ljava/io/InputStream;ILandroid/os/Handler;)V

    move-object v2, v1

    .line 281
    :cond_5
    const v0, 0xc800

    new-array v0, v0, [B

    .line 283
    :goto_7
    const/4 v1, 0x0

    array-length v5, v0

    invoke-virtual {v2, v0, v1, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-eq v1, v3, :cond_a

    .line 284
    const/4 v5, 0x0

    invoke-virtual {v7, v0, v5, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_8
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_7

    .line 286
    :catch_8
    move-exception v0

    .line 291
    if-eqz v2, :cond_6

    .line 293
    :try_start_8
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_10

    :cond_6
    :goto_8
    move v0, v4

    .line 296
    goto/16 :goto_0

    .line 263
    :catch_9
    move-exception v0

    .line 291
    if-eqz v2, :cond_7

    .line 293
    :try_start_9
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_c

    :cond_7
    :goto_9
    move v0, v4

    .line 296
    goto/16 :goto_0

    .line 266
    :catch_a
    move-exception v0

    .line 291
    if-eqz v2, :cond_8

    .line 293
    :try_start_a
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_d

    :cond_8
    :goto_a
    move v0, v4

    .line 296
    goto/16 :goto_0

    .line 269
    :catch_b
    move-exception v0

    .line 291
    if-eqz v2, :cond_9

    .line 293
    :try_start_b
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_e

    :cond_9
    :goto_b
    move v0, v4

    .line 296
    goto/16 :goto_0

    .line 291
    :cond_a
    if-eqz v2, :cond_b

    .line 293
    :try_start_c
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_f

    :cond_b
    :goto_c
    move v0, v4

    .line 300
    goto/16 :goto_0

    .line 291
    :catchall_0
    move-exception v0

    if-eqz v2, :cond_c

    .line 293
    :try_start_d
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_11

    .line 296
    :cond_c
    :goto_d
    throw v0

    .line 294
    :catch_c
    move-exception v0

    goto :goto_9

    :catch_d
    move-exception v0

    goto :goto_a

    :catch_e
    move-exception v0

    goto :goto_b

    :catch_f
    move-exception v0

    goto :goto_c

    :catch_10
    move-exception v0

    goto :goto_8

    :catch_11
    move-exception v1

    goto :goto_d

    :cond_d
    move v0, v3

    goto/16 :goto_5
.end method


# virtual methods
.method public a(Ljava/net/Socket;ILandroid/os/Handler;Lcom/brochos/jstream/e/h;)V
    .locals 1

    .prologue
    .line 83
    iput-object p1, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    .line 84
    iput p2, p0, Lcom/brochos/jstream/e/b;->e:I

    .line 86
    iput-object p3, p0, Lcom/brochos/jstream/e/b;->f:Landroid/os/Handler;
    iput-object p4, p0, Lcom/brochos/jstream/e/b;->g:Lcom/brochos/jstream/e/h;

    .line 88
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/brochos/jstream/e/b;->a:Ljava/lang/Thread;

    .line 89
    iget-object v0, p0, Lcom/brochos/jstream/e/b;->a:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 90
    return-void
.end method

.method public run()V
    .locals 2

    .prologue
    .line 96
    :try_start_0
    new-instance v0, Ljava/io/BufferedInputStream;

    iget-object v1, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lcom/brochos/jstream/e/b;->c:Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4

    .line 104
    const/16 v0, 0x800

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/brochos/jstream/e/b;->d:[B

    .line 108
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/brochos/jstream/e/b;->a()Lcom/brochos/jstream/e/a;

    move-result-object v0

    .line 110
    if-eqz v0, :cond_0

    .line 111
    invoke-direct {p0, v0}, Lcom/brochos/jstream/e/b;->a(Lcom/brochos/jstream/e/a;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v0

    if-eqz v0, :cond_0

    .line 125
    :try_start_2
    iget-object v0, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->shutdownInput()V

    .line 126
    iget-object v0, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->shutdownOutput()V

    .line 129
    iget-object v0, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    .line 136
    :goto_0
    return-void

    .line 119
    :catch_0
    move-exception v0

    .line 125
    :try_start_3
    iget-object v0, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->shutdownInput()V

    .line 126
    iget-object v0, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->shutdownOutput()V

    .line 129
    iget-object v0, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_0

    .line 130
    :catch_1
    move-exception v0

    goto :goto_0

    .line 124
    :catchall_0
    move-exception v0

    .line 125
    :try_start_4
    iget-object v1, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->shutdownInput()V

    .line 126
    iget-object v1, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->shutdownOutput()V

    .line 129
    iget-object v1, p0, Lcom/brochos/jstream/e/b;->b:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 131
    :goto_1
    throw v0

    .line 130
    :catch_2
    move-exception v1

    goto :goto_1

    :catch_3
    move-exception v0

    goto :goto_0

    .line 97
    :catch_4
    move-exception v0

    goto :goto_0
.end method
