.class public final Lcom/brochos/jstream/streamer/ShomerFailure;
.super Ljava/lang/Object;

.method public static blockRetry(Ljava/lang/Throwable;)Z
    .locals 5
    const/16 v0, 0x8
    :loop
    if-eqz p0, :ordinary
    if-lez v0, :ordinary
    instance-of v1, p0, Lcom/google/android/a/e/j;
    if-nez v1, :blocked
    instance-of v1, p0, Lcom/google/android/a/e/k;
    if-eqz v1, :tls
    move-object v1, p0
    check-cast v1, Lcom/google/android/a/e/k;
    iget v1, v1, Lcom/google/android/a/e/k;->b:I
    const/16 v2, 0x64
    if-lt v1, v2, :next
    const/16 v2, 0x257
    if-le v1, v2, :blocked
    goto :next
    :tls
    instance-of v1, p0, Ljavax/net/ssl/SSLException;
    if-nez v1, :blocked
    instance-of v1, p0, Ljava/security/cert/CertificateException;
    if-nez v1, :blocked
    instance-of v1, p0, Ljava/lang/SecurityException;
    if-nez v1, :blocked
    instance-of v1, p0, Landroid/media/MediaCodec$CryptoException;
    if-nez v1, :blocked
    instance-of v1, p0, Ljava/net/UnknownHostException;
    if-nez v1, :blocked
    instance-of v1, p0, Ljava/net/ProtocolException;
    if-nez v1, :redirect
    instance-of v1, p0, Ljava/net/NoRouteToHostException;
    if-eqz v1, :next
    :redirect
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :next
    const-string v2, "Unsupported protocol redirect"
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :blocked
    const-string v2, "Null location redirect"
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :blocked
    const-string v2, "Too many redirects"
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :blocked
    :next
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object p0
    add-int/lit8 v0, v0, -0x1
    goto :loop
    :ordinary
    const/4 v0, 0x0
    return v0
    :blocked
    const/4 v0, 0x1
    return v0
.end method

.method public static initialEngine(Lcom/brochos/jstream/Station;I)I
    .locals 2
    const/4 v0, 0x3
    if-ne p1, v0, :unchanged
    if-eqz p0, :unchanged
    invoke-virtual {p0}, Lcom/brochos/jstream/Station;->b()Ljava/lang/String;
    move-result-object v0
    const-string v1, "hdb"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :direct
    const-string v1, "rkhmusic"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :unchanged
    :direct
    const-string v0, "JStreamPlayback"
    const-string v1, "Direct native first for selected known station"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 0x1
    return v0
    :unchanged
    return p1
.end method

.method public static isDocumentMime(Ljava/lang/String;)Z
    .locals 3
    if-eqz p0, :no
    const/16 v0, 0x3b
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I
    move-result v0
    if-ltz v0, :normalize
    const/4 v1, 0x0
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    :normalize
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "text/html"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v0, "application/xhtml+xml"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v0, "application/xml"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v0, "text/xml"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v0, "application/json"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v0, "text/json"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes
    const-string v0, "+xml"
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :yes
    const-string v0, "+json"
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :yes
    :no
    const/4 v0, 0x0
    return v0
    :yes
    const/4 v0, 0x1
    return v0
.end method
