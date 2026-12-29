#!/usr/bin/env python3
"""Pin the current vendor catalog and preserve existing favorites/forward revisions.
Only exact provider-published same-station URL substitutions; future different
catalog URLs are authoritative and pass through untouched.
"""
import hashlib, json, re
from pathlib import Path
from urllib.parse import urlsplit
root=Path('mod')
b=Path(__file__).with_name('catalog-20261229.json').read_bytes()
assert hashlib.sha256(b).hexdigest()=='892e993b9a1bd1e4a79e4285b7c2b1fcd78886268d6df2769751b699c73e4278'
j=json.loads(b); rows=j['content']
assert j['status']==200 and len(rows)==37 and sum(v['active'] is True for v in rows.values())==10
for key,v in rows.items():
 assert re.fullmatch(r'[a-z0-9]+',key) and v['key']==key
 assert type(v['active']) is bool and type(v['lv']) is int and v['lv']>=0
 assert type(v['kbps']) is int and 0<=v['kbps']<=1000 and isinstance(v['name'],str)
 u=urlsplit(v['url'])
 assert u.scheme in ('http','https') and u.hostname and not u.username and not u.password
p=root/'res/raw/stations.json'
old=json.loads(p.read_bytes())
assert old['status']==200 and len(old['content'])==27
assert old['content']['gula']['url']=='http://cast-s2.adpronet.com:8010/' and old['content']['hdb']['url']=='http://jrootradio.kosherstreams.com:8001/live'
p.write_text(json.dumps(j,ensure_ascii=False,separators=(',',':'))+'\n')
def edit(path, old, new):
 p=root/path;t=p.read_text();assert t.count(old)==1,(str(path),old[:80],t.count(old));p.write_text(t.replace(old,new))
app=Path('smali/com/brochos/jstream')
# Current vendor /alla was verified over HTTPS, preventing a cleartext catalog
# from replacing the selected station address in transit.
edit(app/'i.smali','"http://jstream.brochos.com/alla"','"https://jstream.brochos.com/alla"')
# Update existing databases transactionally inside SQLiteOpenHelper's upgrade.
# No schema or favorite changes; future rows with greater version are never reverted.
edit(app/'b.smali','''    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>''','''    const/4 v2, 0x3

    invoke-direct {p0, p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>''')
edit(app/'b.smali','''    .line 119
    return-void
.end method''','''    .line 119
    const/4 v0, 0x2
    if-ge p2, v0, :restore_gate
    if-lt p3, v0, :done
    invoke-static {p1}, Lcom/brochos/jstream/ShomerCatalog;->merge(Landroid/database/sqlite/SQLiteDatabase;)V
    :restore_gate
    const/4 v0, 0x3
    if-ge p2, v0, :done
    if-lt p3, v0, :done
    invoke-static {p1}, Lcom/brochos/jstream/ShomerCatalog;->restore(Landroid/database/sqlite/SQLiteDatabase;)V
    :done
    return-void
.end method''')
edit(app/'b.smali','''.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0''','''.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1''')
# Fresh installs seed only active vendor records, then add the independently
# confirmed revival exactly once. Upgrade restores only when crossing v3.
edit(app/'b.smali','''    .line 103
    :cond_1
    const-string v0, "create index nameidx on stations( name )"''','''    .line 103
    :cond_1
    invoke-static {p1}, Lcom/brochos/jstream/ShomerCatalog;->restore(Landroid/database/sqlite/SQLiteDatabase;)V
    const-string v0, "create index nameidx on stations( name )"''')
edit(app/'Station.smali','''.method public c()Ljava/lang/String;
    .locals 1

    .prologue
    .line 76
    iget-object v0, p0, Lcom/brochos/jstream/Station;->d:Ljava/lang/String;

    return-object v0
.end method''','''.method public c()Ljava/lang/String;
    .locals 2

    .prologue
    .line 76
    iget-object v0, p0, Lcom/brochos/jstream/Station;->c:Ljava/lang/String;
    iget-object v1, p0, Lcom/brochos/jstream/Station;->d:Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/brochos/jstream/ShomerCatalog;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    return-object v1
.end method''')
def sql(s): return "'" + s.replace("'","''") + "'"
statements=[]
for key,v in sorted(rows.items()):
 lv=v['lv']; k=sql(key)
 condition=f"_id={k} AND (lv IS NULL OR lv<{lv})"
 if v['active']:
  name,url=sql(v['name']),sql(v['url']); kbps=v['kbps']
  statements.append(f"INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES({k},{name},{url},{kbps},{lv})")
  statements.append(f"UPDATE stations SET name={name},url={url},kbps={kbps},lv={lv} WHERE {condition}")
 else:
  statements.append(f"DELETE FROM stations WHERE {condition}")
sm=['.class public final Lcom/brochos/jstream/ShomerCatalog;','.super Ljava/lang/Object;','',
    '.method public static merge(Landroid/database/sqlite/SQLiteDatabase;)V','    .locals 1']
for stmt in statements:
 sm += ['    const-string v0, '+json.dumps(stmt,ensure_ascii=True),
        '    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V']
sm += ['    return-void','.end method','','.method public static restore(Landroid/database/sqlite/SQLiteDatabase;)V','    .locals 1']
# Published current Talkline and NSN public sources, independently of inactive
# vendor entries. Reuse canonical IDs (not tline/jm2, duplicate legacy rates).
# Keep vendor lv rather than inventing a local high lv; normal sync accepts
# higher provider updates/retirements. A missing row is restored only at v3
# creation or migration, never on each refresh. Unknown bitrate remains zero.
revivals={
 'tlc':'https://s3.radio.co/s99394000b/listen',
 'jm1':'https://nsn.streamguys1.com/nsnstream',
}
for key,new_url in sorted(revivals.items()):
 v=rows[key]; assert not v['active']
 k,name,url,old_url=map(sql,(key,v['name'],new_url,v['url']))
 kbps,lv=v['kbps'],v['lv']
 condition=f"_id={k} AND (lv IS NULL OR lv<{lv} OR (lv={lv} AND url={old_url}))"
 for stmt in (
  f"INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES({k},{name},{url},{kbps},{lv})",
  f"UPDATE stations SET name={name},url={url},kbps={kbps},lv={lv} WHERE {condition}",
 ):
  sm += ['    const-string v0, '+json.dumps(stmt,ensure_ascii=True),
         '    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V']
sm += ['    return-void','.end method','','.method public static resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;','    .locals 2']
# Exact public publisher station sources, not guesses or generic player URL input.
# A changed future upstream URL is authoritative; only old/current known stale strings match.
overrides={
 'rkhmusic':(['http://jradio.ilcast.com:8000/livemusic','http://media.93fm.co.il/livemusic','https://media.93fm.co.il/livemusic'],'https://live.kcm.fm/livemusic'),
 'jen1':(['http://janus.shoutca.st:8869/'],'http://janus.shoutca.st:8869/stream'),
 'jms':(['http://stream.jewishmusicstream.com:8000/'],'https://stream.jewishmusicstream.com:8000/;'),
 'jms2':(['http://stream2.jewishmusicstream.com:8000/'],'https://stream.jewishradionetwork.com:8000/;'),
 # Toker's public current site config /api/config and HEAD 200 audio/mpeg.
 'tkr':(['http://live.toker.fm:6060/'],'https://toker.fm/api/stream'),
}
for idx,(key,(old_urls,new)) in enumerate(overrides.items()):
 assert rows[key]['url'] in old_urls
 sm += ['    const-string v0, '+json.dumps(key),
        '    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z','    move-result v1',f'    if-eqz v1, :next_{idx}']
 for old_url in old_urls:
  sm += ['    const-string v0, '+json.dumps(old_url),
         '    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z','    move-result v1',f'    if-nez v1, :replace_{idx}']
 sm += [f'    goto :next_{idx}',f'    :replace_{idx}','    const-string p1, '+json.dumps(new),'    return-object p1',f'    :next_{idx}']
sm += ['    return-object p1','.end method','']
(root/app/'ShomerCatalog.smali').write_text('\n'.join(sm))
print('PASS: complete pinned vendor catalog (37 records, 10 active), HTTPS directory, version-aware favorite-preserving migration, five exact publisher URL resolutions; two confirmed unique Talkline and JM revivals.')
