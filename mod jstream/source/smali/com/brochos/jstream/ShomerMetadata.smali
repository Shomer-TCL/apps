.class public final Lcom/brochos/jstream/ShomerMetadata;
.super Ljava/lang/Object;

.method public static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    if-eqz p0, :empty
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 0x200
    if-gt v0, v1, :empty
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    const-string v1, "﻿"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :trimmed
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    :trimmed
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :empty
    const-string v1, "<"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :empty
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v2
    const-string v1, "<!doctype"
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :empty
    const-string v1, "<html"
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :empty
    const-string v1, "<head"
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :empty
    const-string v1, "<body"
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :empty
    const-string v1, "<script"
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :empty
    const-string v1, "&lt;!doctype"
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :empty
    const-string v1, "&lt;html"
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :empty
    const-string v1, "&lt;head"
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :empty
    const-string v1, "&lt;body"
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :empty
    const-string v1, "&lt;script"
    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :empty
    return-object v0
    :empty
    const-string v0, "..."
    return-object v0
.end method

# Read at most limit bytes and always close the entity, including unknown lengths.
.method public static readSmall(Lorg/apache/http/HttpEntity;I)Ljava/lang/String;
    .locals 7
    if-eqz p0, :empty
    invoke-interface {p0}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;
    move-result-object v0
    if-eqz v0, :empty
    :try_start_read
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/16 v2, 0x400
    new-array v2, v2, [B
    const/4 v3, 0x0
    :read
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I
    move-result v4
    if-ltz v4, :read_done
    if-eqz v4, :invalid
    add-int v5, v3, v4
    if-gt v5, p1, :invalid
    const/4 v6, 0x0
    invoke-virtual {v1, v2, v6, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    move v3, v5
    goto :read
    :read_done
    const-string v4, "UTF-8"
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    goto :close
    :invalid
    const-string v3, ""
    :try_end_read
    .catchall {:try_start_read .. :try_end_read} :failed
    :close
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    return-object v3
    :failed
    move-exception v1
    :try_start_close
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_close
    .catch Ljava/io/IOException; {:try_start_close .. :try_end_close} :close_failed
    goto :rethrow
    :close_failed
    move-exception v2
    :rethrow
    throw v1
    :empty
    const-string v0, ""
    return-object v0
.end method
