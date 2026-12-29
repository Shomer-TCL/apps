#!/usr/bin/env python3
"""Repair exact old JStream transport without changing station selection or adding a player."""
from pathlib import Path
import json
root=Path('mod')
def edit(path, replacements):
 p=root/path; s=p.read_text()
 for old,new,count in replacements:
  assert s.count(old)==count,(str(path),old[:80],s.count(old))
  s=s.replace(old,new)
 p.write_text(s)
d=Path('smali/com/brochos/jstream/streamer/d.smali')
p=root/d; t=p.read_text()
helper="""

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
"""
assert t.count('# virtual methods')==1
t=t.replace('# virtual methods',helper+'\n# virtual methods')
# Preserve known header map shape, use normalized header keys for case insensitive lookup.
old='''    move-result-object v2

    .line 257
    add-int/2addr v0, v1'''
new='''    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2

    .line 257
    add-int/2addr v0, v1'''
assert t.count(old)==1;t=t.replace(old,new)
old='''    move-result-object v1

    .line 259
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->e:Ljava/util/HashMap;'''
new='''    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {v2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v2

    .line 259
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->e:Ljava/util/HashMap;'''
assert t.count(old)==1;t=t.replace(old,new)
old='''    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 157'''
new='''    if-nez p1, :shomer_named
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->f:Ljava/lang/String;
    return-object v0
    :shomer_named
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 157'''
assert t.count(old)==1;t=t.replace(old,new)
old='''    invoke-virtual {v1, v2, v0}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 107'''
new='''    invoke-virtual {v1, v2, v0}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    invoke-virtual {p0}, Lcom/brochos/jstream/streamer/d;->getReadTimeout()I
    move-result v0
    invoke-virtual {v1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 107'''
assert t.count(old)==1;t=t.replace(old,new)
# Replace both legacy path-only branches with one exact origin-form target.
start=t.index('    const-string v0, ""\n\n    iget-object v3, p0, Lcom/brochos/jstream/streamer/d;->url')
end=t.index('    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;',start)
t=t[:start]+'''    iget-object v3, p0, Lcom/brochos/jstream/streamer/d;->url:Ljava/net/URL;
    invoke-static {v3}, Lcom/brochos/jstream/streamer/d;->shomerTarget(Ljava/net/URL;)Ljava/lang/String;
    move-result-object v0

'''+t[end:]
old='''    .line 116
    :cond_4
    iget-object v0, p0, Lcom/brochos/jstream/streamer/d;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

'''
assert t.count(old)==1;t=t.replace(old,'')
# Legacy raw ICY parser has no HTTP chunk decoder; HTTP/1.0 requests close-delimited body.
assert t.count('const-string v2, " HTTP/1.1"')==1
t=t.replace('const-string v2, " HTTP/1.1"','const-string v2, " HTTP/1.0"')
old='''    iget-object v2, p0, Lcom/brochos/jstream/streamer/d;->url:Ljava/net/URL;

    invoke-virtual {v2}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v2'''
new='''    iget-object v2, p0, Lcom/brochos/jstream/streamer/d;->url:Ljava/net/URL;

    invoke-static {v2}, Lcom/brochos/jstream/streamer/d;->shomerHost(Ljava/net/URL;)Ljava/lang/String;

    move-result-object v2'''
assert t.count(old)==1;t=t.replace(old,new)
# Do not leave an orphan socket when a header read throws.
old='''    .line 99
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0'''
new='''    .line 99
    :catchall_0
    move-exception v0
    invoke-direct {p0}, Lcom/brochos/jstream/streamer/d;->shomerCloseFailed()V

    monitor-exit p0

    throw v0'''
assert t.count(old)==1;t=t.replace(old,new)
# Reset connection state on disconnect, including the connected bit.
old='''    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->f:Ljava/lang/String;
    :try_end_3'''
new='''    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->f:Ljava/lang/String;
    iput-boolean v0, p0, Lcom/brochos/jstream/streamer/d;->connected:Z
    const/4 v0, -0x1
    iput v0, p0, Lcom/brochos/jstream/streamer/d;->responseCode:I
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/brochos/jstream/streamer/d;->responseMessage:Ljava/lang/String;
    :try_end_3'''
assert t.count(old)==1;t=t.replace(old,new)
p.write_text(t)

# Enable Exo's existing finite redirect loop for the dedicated JStream player,
# not arbitrary external navigation. Keep legacy ICY same-origin relative redirects.
f=Path('smali/com/google/android/a/e/f.smali')
old='''    const-string v2, "http"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 436'''
new='''    const-string v2, "http"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :check_icy
    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;
    move-result-object v2
    const-string v3, "https"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :cond_1
    goto :reject_redirect
    :check_icy
    const-string v2, "icy"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :reject_redirect
    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :reject_redirect
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :reject_redirect
    invoke-virtual {p0}, Ljava/net/URL;->getPort()I
    move-result v2
    invoke-virtual {v0}, Ljava/net/URL;->getPort()I
    move-result v3
    if-eq v2, v3, :cond_1
    :reject_redirect

    .line 436'''
edit(f,[(old,new,1)])
a=Path('smali/com/brochos/jstream/streamer/a.smali')
old='''    .line 89
    new-instance v2, Lcom/google/android/a/e/f;

    const-string v0, "JStream"

    const/4 v4, 0x0

    invoke-direct {v2, v0, v4}, Lcom/google/android/a/e/f;-><init>(Ljava/lang/String;Lcom/google/android/a/f/l;)V'''
new='''    .line 89
    invoke-static {}, Lcom/brochos/jstream/streamer/a;->shomerTransport()Lcom/google/android/a/e/f;
    move-result-object v2'''
edit(a,[(old,new,1)])
p=root/a;t=p.read_text()
helper="""
.method private static shomerTransport()Lcom/google/android/a/e/f;
    .locals 7
    new-instance v0, Lcom/google/android/a/e/f;
    const-string v1, "JStream"
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/16 v4, 0x1f40
    const/16 v5, 0x1f40
    const/4 v6, 0x1
    invoke-direct/range {v0 .. v6}, Lcom/google/android/a/e/f;-><init>(Ljava/lang/String;Lcom/google/android/a/f/l;Lcom/google/android/a/e/q;IIZ)V
    return-object v0
.end method

"""
assert t.count('# direct methods')==1;t=t.replace('# direct methods','# direct methods\n'+helper)
p.write_text(t)

# Two exact current URLs from JStream's own /alla catalog metadata; leave
# every other bundled station record and future upstream refresh intact.
p=root/'res/raw/stations.json'
s=p.read_text();j=json.loads(s)
for key,oldurl,newurl,oldlv,newlv in [
 ('gula','http://178.33.191.197:8010/','http://cast-s2.adpronet.com:8010/',12,15),
 ('hdb','http://108.163.223.242:8053/','http://jrootradio.kosherstreams.com:8001/live',6,10)]:
 v=j['content'][key]
 assert v['url']==oldurl and v['lv']==oldlv and v['active'] is True
 v['url']=newurl;v['lv']=newlv
p.write_text(json.dumps(j,ensure_ascii=False,separators=(',',':'))+'\n')
print('PASS: repaired legacy station transport and exactly two vendor catalog seeds.')
