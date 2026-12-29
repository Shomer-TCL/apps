.class public final Lcom/brochos/jstream/ShomerCatalog;
.super Ljava/lang/Object;

.method public static merge(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1
    const-string v0, "DELETE FROM stations WHERE _id='arutz7' AND (lv IS NULL OR lv<4)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='benr' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='carlb' AND (lv IS NULL OR lv<2)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='carls' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='chaifm' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='chz' AND (lv IS NULL OR lv<8)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='d2461' AND (lv IS NULL OR lv<4)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='d2462' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES('gula','Geula.FM','http://cast-s2.adpronet.com:8010/',128,15)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "UPDATE stations SET name='Geula.FM',url='http://cast-s2.adpronet.com:8010/',kbps=128,lv=15 WHERE _id='gula' AND (lv IS NULL OR lv<15)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES('hdb','JRoot Radio','http://jrootradio.kosherstreams.com:8001/live',96,10)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "UPDATE stations SET name='JRoot Radio',url='http://jrootradio.kosherstreams.com:8001/live',kbps=96,lv=10 WHERE _id='hdb' AND (lv IS NULL OR lv<10)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='hrp1' AND (lv IS NULL OR lv<4)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='hrp2' AND (lv IS NULL OR lv<2)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='isr1' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='jbt1' AND (lv IS NULL OR lv<5)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='jbt2' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES('jen1','Jewish Entertainment Network','http://janus.shoutca.st:8869/',96,4)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "UPDATE stations SET name='Jewish Entertainment Network',url='http://janus.shoutca.st:8869/',kbps=96,lv=4 WHERE _id='jen1' AND (lv IS NULL OR lv<4)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='jhits' AND (lv IS NULL OR lv<4)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='jm1' AND (lv IS NULL OR lv<4)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='jm2' AND (lv IS NULL OR lv<8)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES('jms','JewishMusic Stream','http://stream.jewishmusicstream.com:8000/',128,7)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "UPDATE stations SET name='JewishMusic Stream',url='http://stream.jewishmusicstream.com:8000/',kbps=128,lv=7 WHERE _id='jms' AND (lv IS NULL OR lv<7)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES('jms2','Jewish Radio Network','http://stream2.jewishmusicstream.com:8000/',128,3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "UPDATE stations SET name='Jewish Radio Network',url='http://stream2.jewishmusicstream.com:8000/',kbps=128,lv=3 WHERE _id='jms2' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='jtr' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES('nyjr','Radio Kol Bramah','http://us2.streamingpulse.com:9016/',128,3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "UPDATE stations SET name='Radio Kol Bramah',url='http://us2.streamingpulse.com:9016/',kbps=128,lv=3 WHERE _id='nyjr' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='radv1' AND (lv IS NULL OR lv<7)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES('rkh1','Radio Kol Haneshama','http://209.133.221.250:8020/',96,9)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "UPDATE stations SET name='Radio Kol Haneshama',url='http://209.133.221.250:8020/',kbps=96,lv=9 WHERE _id='rkh1' AND (lv IS NULL OR lv<9)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES('rkhmusic','Radio Kol Chai (Music)','http://media.93fm.co.il/livemusic',128,6)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "UPDATE stations SET name='Radio Kol Chai (Music)',url='http://media.93fm.co.il/livemusic',kbps=128,lv=6 WHERE _id='rkhmusic' AND (lv IS NULL OR lv<6)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES('shr24','Shira24 - Mix','https://music.shira24.com:5001/10',128,5)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "UPDATE stations SET name='Shira24 - Mix',url='https://music.shira24.com:5001/10',kbps=128,lv=5 WHERE _id='shr24' AND (lv IS NULL OR lv<5)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='syrr' AND (lv IS NULL OR lv<5)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES('tkr','Toker.FM','http://live.toker.fm:6060/',128,6)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "UPDATE stations SET name='Toker.FM',url='http://live.toker.fm:6060/',kbps=128,lv=6 WHERE _id='tkr' AND (lv IS NULL OR lv<6)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='tkrl' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='tlc' AND (lv IS NULL OR lv<1)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='tline' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='yhdus' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='yid1' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='yid2' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='ywr' AND (lv IS NULL OR lv<12)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "DELETE FROM stations WHERE _id='zehr' AND (lv IS NULL OR lv<3)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    return-void
.end method

.method public static restore(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1
    const-string v0, "INSERT OR IGNORE INTO stations(_id,name,url,kbps,lv) VALUES('jm1','JM in the AM','https://nsn.streamguys1.com/nsnstream',128,4)"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "UPDATE stations SET name='JM in the AM',url='https://nsn.streamguys1.com/nsnstream',kbps=128,lv=4 WHERE _id='jm1' AND (lv IS NULL OR lv<4 OR (lv=4 AND url='http://stream0.wfmu.org/jm-128k.mp3'))"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    return-void
.end method

.method public static retire(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1
    const-string v0, "DELETE FROM stations WHERE _id IN ('gula','hdb','rkhmusic','tlc','tline')"
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    return-void
.end method

.method public static isRetired(Ljava/lang/String;)Z
    .locals 1
    const-string v0, "gula"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :retired
    const-string v0, "hdb"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :retired
    const-string v0, "rkhmusic"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :retired
    const-string v0, "tlc"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :retired
    const-string v0, "tline"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :retired
    const/4 v0, 0x0
    return v0
    :retired
    const/4 v0, 0x1
    return v0
.end method

.method public static resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    const-string v0, "rkhmusic"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :next_0
    const-string v0, "http://jradio.ilcast.com:8000/livemusic"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :replace_0
    const-string v0, "http://media.93fm.co.il/livemusic"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :replace_0
    const-string v0, "https://media.93fm.co.il/livemusic"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :replace_0
    goto :next_0
    :replace_0
    const-string p1, "https://live.kcm.fm/livemusic"
    return-object p1
    :next_0
    const-string v0, "jen1"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :next_1
    const-string v0, "http://janus.shoutca.st:8869/"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :replace_1
    goto :next_1
    :replace_1
    const-string p1, "http://janus.shoutca.st:8869/stream"
    return-object p1
    :next_1
    const-string v0, "jms"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :next_2
    const-string v0, "http://stream.jewishmusicstream.com:8000/"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :replace_2
    goto :next_2
    :replace_2
    const-string p1, "https://stream.jewishmusicstream.com:8000/;"
    return-object p1
    :next_2
    const-string v0, "jms2"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :next_3
    const-string v0, "http://stream2.jewishmusicstream.com:8000/"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :replace_3
    goto :next_3
    :replace_3
    const-string p1, "https://stream.jewishradionetwork.com:8000/;"
    return-object p1
    :next_3
    const-string v0, "tkr"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :next_4
    const-string v0, "http://live.toker.fm:6060/"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :replace_4
    goto :next_4
    :replace_4
    const-string p1, "https://toker.fm/api/stream"
    return-object p1
    :next_4
    return-object p1
.end method
