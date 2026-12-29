"""Selected publisher stations' initial direct playback and terminal document guard."""
from pathlib import Path
R=Path('mod');SM=Path('smali/com/brochos/jstream/streamer')
def read(p):return (R/p).read_text()
def write(p,s):(R/p).write_text(s)
def once(s,a,b):
 assert s.count(a)==1,(a,s.count(a))
 return s.replace(a,b)
def edit(p,a,b):write(p,once(read(p),a,b))
# Override only the default type3 engine for these two exact station IDs.
# Manual type2 preference and all other stations retain their original selection.
p=SM/'Streamer.smali';s=read(p)
anchor='''    invoke-static {v0}, Lcom/brochos/jstream/streamer/g;->a(Landroid/content/SharedPreferences;)I
    move-result v0
    invoke-direct {p0, p1, v0}, Lcom/brochos/jstream/streamer/Streamer;->shomerStartAttempt(Lcom/brochos/jstream/Station;I)V'''
s=once(s,anchor,'''    invoke-static {v0}, Lcom/brochos/jstream/streamer/g;->a(Landroid/content/SharedPreferences;)I
    move-result v0
    invoke-static {p1, v0}, Lcom/brochos/jstream/streamer/ShomerFailure;->initialEngine(Lcom/brochos/jstream/Station;I)I
    move-result v0
    invoke-direct {p0, p1, v0}, Lcom/brochos/jstream/streamer/Streamer;->shomerStartAttempt(Lcom/brochos/jstream/Station;I)V''')
anchor='''    const/16 v0, 0x5348
    if-eq p2, v0, :terminal'''
s=once(s,anchor,anchor+'''
    const/16 v0, 0x534d
    if-eq p2, v0, :terminal''')
anchor='''    :tls
    const/16 v0, 0x5354'''
s=once(s,anchor,'''    :tls
    const/16 v0, 0x534d
    if-ne p1, v0, :tls_actual
    const-string v0, "Station returned a non-audio document"
    goto :notify
    :tls_actual
    const/16 v0, 0x5354''')
write(p,s)
# Detect explicit document MIME types only (not audio, streaming playlists, or
# unknown MIME). Do not parse or follow HTML or another document as a media page.
p=SM/'ShomerFailure.smali';s=read(p)
anchor='''    instance-of v1, p0, Lcom/google/android/a/e/k;'''
s=once(s,anchor,'''    instance-of v1, p0, Lcom/google/android/a/e/j;
    if-nez v1, :blocked
'''+anchor)
s+='''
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
'''
write(p,s)
# Existing error type j carries a rejected Content-Type. It is terminal and
# mapped to a safe category; no raw content/headers are displayed.
p=SM/'a.smali';s=read(p)
anchor='''    instance-of v3, v1, Lcom/google/android/a/e/k;'''
s=once(s,anchor,'''    instance-of v3, v1, Lcom/google/android/a/e/j;
    if-eqz v3, :shomer_http
    const/16 v3, 0x534d
    const/4 v4, 0x0
    goto :report
    :shomer_http
'''+anchor);write(p,s)
# Old Exo DataSource checks MIME before any body read. Its original custom
# predicate remains intact for anything else; document exception is fatal by
# ShomerFailure.blockRetry and never passed to direct fallback.
p=Path('smali/com/google/android/a/e/f.smali');s=read(p)
anchor='''    .line 215
    iget-object v6, p0, Lcom/google/android/a/e/f;->h:Lcom/google/android/a/f/l;'''
s=once(s,anchor,'''    invoke-static {v5}, Lcom/brochos/jstream/streamer/ShomerFailure;->isDocumentMime(Ljava/lang/String;)Z
    move-result v6
    if-nez v6, :shomer_document
'''+anchor)
anchor='''    .line 216
    invoke-direct {p0}, Lcom/google/android/a/e/f;->d()V'''
s=once(s,anchor,'''    :shomer_document
'''+anchor)
write(p,s)
# Explicit low-level/native-is-proxy choice: reject HTTP refusals and document
# content before any response bytes are forwarded to MediaPlayer. Post a typed
# terminal callback through the proxy's existing owner handler before aborting.
# Its attempt-aware receiver prevents an old request affecting another station.
p=Path('smali/com/brochos/jstream/e/b.smali');s=read(p)
anchor='''    .line 233
    :cond_3
    const-string v0, "icy-metaint"'''
s=once(s,anchor,'''    .line 233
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
    const-string v0, "icy-metaint"''')
write(p,s)
print('PASS: default legacy exact IDs hdb/rkhmusic start native direct; HTTP and explicit document response terminal before body forwarding')
