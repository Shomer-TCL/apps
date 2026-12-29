.class public Lcom/brochos/jstream/streamer/d;
.super Ljava/net/HttpURLConnection;
.source "SourceFile"


# instance fields
.field protected a:Ljava/net/Socket;

.field protected b:Ljava/io/OutputStream;

.field protected c:Ljava/io/InputStream;

.field protected d:Ljava/util/HashMap;

.field protected e:Ljava/util/HashMap;

.field protected f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/net/URL;)V
    .locals 0

    .prologue
    .line 84
    invoke-direct {p0, p1}, Ljava/net/HttpURLConnection;-><init>(Ljava/net/URL;)V

    .line 85
    return-void
.end method




# A failed or timed-out connect/header read must release its socket.
.method private shomerCloseFailed()V
    .locals 2
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->a:Ljava/net/Socket;
    if-eqz v0, :reset_failed
    :try_start_failed
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_failed
    .catch Ljava/io/IOException; {:try_start_failed .. :try_end_failed} :failed_io
    goto :reset_failed
    :failed_io
    move-exception v1
    :reset_failed
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->a:Ljava/net/Socket;
    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->b:Ljava/io/OutputStream;
    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->c:Ljava/io/InputStream;
    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->e:Ljava/util/HashMap;
    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->f:Ljava/lang/String;
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/d;->connected:Z
    return-void
.end method

# Request-target must preserve the query, even when the path is empty.
.method private static shomerTarget(Ljava/net/URL;)Ljava/lang/String;
    .locals 3
    invoke-virtual {p0}, Ljava/net/URL;->getFile()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :check_query
    const-string v0, "/"
    return-object v0
    :check_query
    const-string v1, "?"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :destination
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "/"
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    :destination
    return-object v0
.end method

# RFC Host includes the explicitly specified port; getAuthority would leak user-info.
.method private static shomerHost(Ljava/net/URL;)Ljava/lang/String;
    .locals 3
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p0}, Ljava/net/URL;->getPort()I
    move-result v1
    if-ltz v1, :host_done
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const/16 v0, 0x3a
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    :host_done
    return-object v0
.end method

# virtual methods
.method protected a()Ljava/net/Socket;
    .locals 1

    .prologue
    .line 239
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    return-object v0
.end method

.method protected a(Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v2, -0x1

    .line 247
    const/4 v1, 0x2

    .line 248
    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 250
    if-ne v0, v2, :cond_0

    .line 251
    const/4 v1, 0x1

    .line 252
    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 253
    if-ne v0, v2, :cond_0

    .line 269
    :goto_0
    return-void

    .line 256
    :cond_0
    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2

    .line 257
    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {v2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v2

    .line 259
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->e:Ljava/util/HashMap;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 261
    if-eqz v0, :cond_1

    .line 262
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 265
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 266
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 267
    iget-object v1, p0, Lcom/brochos/jstream/streamer/d;->e:Ljava/util/HashMap;

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public declared-synchronized addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 188
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->d:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->d:Ljava/util/HashMap;

    .line 190
    :cond_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 191
    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 193
    :cond_1
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    iget-object v1, p0, Lcom/brochos/jstream/streamer/d;->d:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 195
    monitor-exit p0

    return-void

    .line 188
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected b()Ljava/lang/String;
    .locals 4

    .prologue
    .line 276
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/d;->c()Ljava/lang/String;

    move-result-object v0

    .line 278
    if-eqz v0, :cond_0

    .line 279
    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 281
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 282
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HTTP/1.0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 286
    :cond_0
    return-object v0
.end method

.method protected b(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 313
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 314
    iget-object v1, p0, Lcom/brochos/jstream/streamer/d;->b:Ljava/io/OutputStream;

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 315
    return-void
.end method

.method protected c()Ljava/lang/String;
    .locals 3

    .prologue
    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 298
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/brochos/jstream/streamer/d;->c:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 299
    const/16 v2, 0xd

    if-eq v1, v2, :cond_0

    .line 300
    const/16 v2, 0xa

    if-ne v1, v2, :cond_2

    .line 304
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 301
    :cond_2
    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method public declared-synchronized connect()V
    .locals 6

    .prologue
    .line 99
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/d;->connected:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 135
    :cond_0
    monitor-exit p0

    return-void

    .line 101
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/d;->a()Ljava/net/Socket;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->a:Ljava/net/Socket;

    .line 103
    iget-object v1, p0, Lcom/brochos/jstream/streamer/d;->a:Ljava/net/Socket;

    new-instance v2, Ljava/net/InetSocketAddress;

    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result v0

    const/4 v4, -0x1

    if-eq v0, v4, :cond_3

    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result v0

    :goto_0
    invoke-direct {v2, v3, v0}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/d;->getConnectTimeout()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/d;->getReadTimeout()I
    move-result v0
    invoke-virtual {v1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 107
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/d;->getRequestProperties()Ljava/util/Map;

    move-result-object v1

    .line 109
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/d;->connected:Z

    .line 111
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->e:Ljava/util/HashMap;

    .line 113
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->a:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->b:Ljava/io/OutputStream;

    .line 114
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->a:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->c:Ljava/io/InputStream;

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GET "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/brochos/jstream/streamer/d;->url:Ljava/net/URL;
    invoke-static {v3}, Lcom/brochos/jstream/streamer/d;->shomerTarget(Ljava/net/URL;)Ljava/lang/String;
    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " HTTP/1.0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/d;->b(Ljava/lang/String;)V

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Host: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/brochos/jstream/streamer/d;->url:Ljava/net/URL;

    invoke-static {v2}, Lcom/brochos/jstream/streamer/d;->shomerHost(Ljava/net/URL;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/d;->b(Ljava/lang/String;)V

    .line 119
    if-eqz v1, :cond_5

    .line 120
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 121
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 122
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ": "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/brochos/jstream/streamer/d;->b(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 99
    :catchall_0
    move-exception v0
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/d;->shomerCloseFailed()V

    monitor-exit p0

    throw v0

    .line 103
    :cond_3
    :try_start_2
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getDefaultPort()I

    move-result v0

    goto/16 :goto_0

    .line 127
    :cond_5
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/d;->b(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/d;->b()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->f:Ljava/lang/String;

    .line 131
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/d;->c()Ljava/lang/String;

    move-result-object v0

    :goto_3
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    .line 132
    invoke-virtual {p0, v0}, Lcom/brochos/jstream/streamer/d;->a(Ljava/lang/String;)V

    .line 133
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/d;->c()Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result-object v0

    goto :goto_3
.end method

.method public declared-synchronized disconnect()V
    .locals 1

    .prologue
    .line 210
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/brochos/jstream/streamer/d;->connected:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 221
    :goto_0
    monitor-exit p0

    return-void

    .line 212
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->a:Ljava/net/Socket;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 213
    :try_start_2
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->a:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 214
    :goto_1
    const/4 v0, 0x0

    :try_start_3
    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->a:Ljava/net/Socket;

    .line 217
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->c:Ljava/io/InputStream;

    .line 218
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->b:Ljava/io/OutputStream;

    .line 219
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->e:Ljava/util/HashMap;

    .line 220
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->f:Ljava/lang/String;
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/d;->connected:Z
    const/4 v0, -0x1
    iput v0, p0, Lcom/brochos/jstream/streamer/d;->responseCode:I
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->responseMessage:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 210
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 213
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method public getHeaderField(I)Ljava/lang/String;
    .locals 1

    .prologue
    .line 166
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->f:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getHeaderField(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 152
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->e:Ljava/util/HashMap;

    .line 154
    if-eqz v0, :cond_0

    .line 155
    if-nez p1, :shomer_named
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->f:Ljava/lang/String;
    return-object v0
    :shomer_named
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 157
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 160
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getHeaderFields()Ljava/util/Map;
    .locals 1

    .prologue
    .line 172
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->e:Ljava/util/HashMap;

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 1

    .prologue
    .line 140
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->c:Ljava/io/InputStream;

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 1

    .prologue
    .line 146
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->b:Ljava/io/OutputStream;

    return-object v0
.end method

.method public getRequestProperties()Ljava/util/Map;
    .locals 1

    .prologue
    .line 200
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->d:Ljava/util/HashMap;

    return-object v0
.end method

.method public declared-synchronized setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 178
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->d:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->d:Ljava/util/HashMap;

    .line 180
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 181
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    iget-object v1, p0, Lcom/brochos/jstream/streamer/d;->d:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    monitor-exit p0

    return-void

    .line 178
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public usingProxy()Z
    .locals 1

    .prologue
    .line 226
    const/4 v0, 0x0

    return v0
.end method
