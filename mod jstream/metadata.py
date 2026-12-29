#!/usr/bin/env python3
"""Treat provider song-title fields as bounded plain text, never an HTML document."""
from pathlib import Path
root=Path('mod'); app=Path('smali/com/brochos/jstream')
def edit(path, old, new):
 p=root/path;t=p.read_text();assert t.count(old)==1,(str(path),old[:85],t.count(old));p.write_text(t.replace(old,new))
source='''.class public final Lcom/brochos/jstream/ShomerMetadata;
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
    const-string v1, "\ufeff"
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
'''
for token in ('<!doctype','<html','<head','<body','<script','&lt;!doctype','&lt;html','&lt;head','&lt;body','&lt;script'):
 source+='    const-string v1, "'+token+'"\n    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z\n    move-result v1\n    if-nez v1, :empty\n'
source+='''    return-object v0
    :empty
    const-string v0, "..."
    return-object v0
.end method
'''
source+='''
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
'''

(root/app/'ShomerMetadata.smali').write_text(source)
# Official song endpoint returned HTML for Geula even via HTTPS; filter content rather
# than declaring every text/html MIME invalid (legitimate titles use this MIME too).
edit(app/'f.smali','"http://jstream.brochos.com/query?k="','"https://jstream.brochos.com/query?k="')
edit(app/'f.smali','''    invoke-static {v0}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;

    move-result-object v0

    .line 69''','''    const/16 v2, 0x1000
    invoke-static {v0, v2}, Lcom/brochos/jstream/ShomerMetadata;->readSmall(Lorg/apache/http/HttpEntity;I)Ljava/lang/String;

    move-result-object v0
    invoke-static {v0}, Lcom/brochos/jstream/ShomerMetadata;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0

    .line 69''')
edit(app/'f.smali','''    .line 70
    :cond_0
    iget-object v1, p0, Lcom/brochos/jstream/f;->d''','''    .line 70
    :cond_0
    iput-object v0, p0, Lcom/brochos/jstream/f;->c:Ljava/lang/String;
    iget-object v1, p0, Lcom/brochos/jstream/f;->d''')
edit(app/'d/b.smali','"http://jstream.brochos.com/qall"','"https://jstream.brochos.com/qall"')
edit(app/'d/b.smali','    invoke-static {v0}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;','''    const v1, 0x20000
    invoke-static {v0, v1}, Lcom/brochos/jstream/ShomerMetadata;->readSmall(Lorg/apache/http/HttpEntity;I)Ljava/lang/String;''')

edit(app/'d/b.smali','''    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put''','''    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    invoke-static {v3}, Lcom/brochos/jstream/ShomerMetadata;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    invoke-virtual {v4, v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put''')
# Catch metadata from ICY/native pathways as well, at the central service boundary.
edit(app/'streamer/Streamer.smali','''    .line 539
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0''','''    .line 539
    invoke-static {p1}, Lcom/brochos/jstream/ShomerMetadata;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0''')
# Defense for stale/persisted metadata displayed on Home rather than a new callback.
edit(app/'activity/HomeActivity.smali','''    .line 535
    iput-object p1, p0, Lcom/brochos/jstream/activity/HomeActivity;->l:Ljava/lang/String;''','''    .line 535
    if-eqz p1, :shomer_metadata_preserve_null
    invoke-static {p1}, Lcom/brochos/jstream/ShomerMetadata;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    :shomer_metadata_preserve_null
    iput-object p1, p0, Lcom/brochos/jstream/activity/HomeActivity;->l:Ljava/lang/String;''')
print('PASS: bounded plain-text song metadata at poll, station list, service and Home; markup and empty response display placeholder.')
