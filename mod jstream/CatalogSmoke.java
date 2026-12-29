package com.shomer.test;
import java.lang.reflect.*;

/** Actual APK catalog migration and selected station URL resolver, offline. */
public final class CatalogSmoke {
    static void ensure(boolean ok, String m) { if (!ok) throw new AssertionError(m); }
    static Class<?> dbClass, cursorClass;
    static Method exec, raw, close, first, str, integer, cursorClose;
    static void sql(Object db,String sql) throws Exception { exec.invoke(db, sql); }
    static String value(Object db,String q) throws Exception {
        Object cursor = raw.invoke(db,q,null);
        try {
            ensure((Boolean)first.invoke(cursor),"missing row");
            return (String)str.invoke(cursor,0);
        } finally { cursorClose.invoke(cursor); }
    }
    static String stationUrl(String key,String url) throws Exception {
        Class<?> mc=Class.forName("android.database.MatrixCursor");
        Object c=mc.getConstructor(String[].class).newInstance((Object)new String[]{"_id","name","kbps","url"});
        try {
            mc.getMethod("addRow",Object[].class).invoke(c,(Object)new Object[]{key,"Synthetic metadata only",128,url});
            ensure((Boolean)first.invoke(c),"matrix cursor");
            Object station=Class.forName("com.brochos.jstream.Station").getConstructor(cursorClass).newInstance(c);
            return (String)station.getClass().getMethod("c").invoke(station);
        } finally {cursorClose.invoke(c);}
    }
    public static void main(String[] args) throws Exception {
        ensure(args.length==1 && args[0].startsWith("/data/local/tmp/shomer-catalog-"),"isolated test db path");
        dbClass=Class.forName("android.database.sqlite.SQLiteDatabase");
        cursorClass=Class.forName("android.database.Cursor");
        exec=dbClass.getMethod("execSQL",String.class);
        raw=dbClass.getMethod("rawQuery",String.class,String[].class);
        close=dbClass.getMethod("close");
        first=cursorClass.getMethod("moveToFirst");
        str=cursorClass.getMethod("getString",int.class);
        integer=cursorClass.getMethod("getInt",int.class);
        cursorClose=cursorClass.getMethod("close");
        Class<?> factory=Class.forName("android.database.sqlite.SQLiteDatabase$CursorFactory");
        Object db=dbClass.getMethod("openOrCreateDatabase",String.class,factory).invoke(null,args[0],null);
        try {
            sql(db,"CREATE TABLE stations(_id text primary key,name text not null,url text not null,kbps integer,lv integer)");
            sql(db,"CREATE INDEX nameidx ON stations(name)");
            sql(db,"CREATE TABLE favs(_id integer primary key,station text not null)");
            sql(db,"INSERT INTO stations VALUES('gula','Old Geula','http://127.0.0.1:9/old',128,12)");
            sql(db,"INSERT INTO stations VALUES('nyjr','Old NYJ','http://127.0.0.1:9/old',128,1)");
            sql(db,"INSERT INTO stations VALUES('chaifm','Old Chai FM','http://127.0.0.1:9/retired',40,2)");
            sql(db,"INSERT INTO stations VALUES('jms','Newer revision','http://127.0.0.1:9/future',128,999)");
            sql(db,"INSERT INTO stations VALUES('unknown-future-key','Other row','http://127.0.0.1:9/unknown',32,0)");
            sql(db,"INSERT INTO favs VALUES(1,'chaifm'),(2,'gula'),(3,'unknown-future-key'),(4,'tlc'),(5,'tline'),(6,'jm1'),(7,'jm2')");
            String prior=value(db,"SELECT group_concat(_id||':'||station,'|') FROM (SELECT * FROM favs ORDER BY _id)");
            Method merge=Class.forName("com.brochos.jstream.ShomerCatalog").getMethod("merge",dbClass);
            for (int i=0;i<2;i++) {
                merge.invoke(null,db);
                ensure("11".equals(value(db,"SELECT COUNT(*) FROM stations")),"expected active catalog plus preserved unknown");
                ensure("15".equals(value(db,"SELECT lv FROM stations WHERE _id='gula'")),"old Geula updated");
                ensure("Radio Kol Bramah".equals(value(db,"SELECT name FROM stations WHERE _id='nyjr'")),"NYJ metadata refreshed");
                ensure("0".equals(value(db,"SELECT COUNT(*) FROM stations WHERE _id='chaifm'")),"official inactive removed from stations");
                ensure("http://127.0.0.1:9/future".equals(value(db,"SELECT url FROM stations WHERE _id='jms'")),"newer upstream revision preserved");
                ensure(prior.equals(value(db,"SELECT group_concat(_id||':'||station,'|') FROM (SELECT * FROM favs ORDER BY _id)")),"favorites changed");
                ensure("6".equals(value(db,"SELECT lv FROM stations WHERE _id='rkhmusic'")),"current catalog inserted");
            }
            Method restore=merge.getDeclaringClass().getMethod("restore",dbClass);
            for (int i=0;i<2;i++) {
                restore.invoke(null,db);
                ensure("13".equals(value(db,"SELECT COUNT(*) FROM stations")),"two unique local revivals");
                ensure("Talkline Communications|https://s3.radio.co/s99394000b/listen|0|1".equals(value(db,"SELECT name||'|'||url||'|'||kbps||'|'||lv FROM stations WHERE _id='tlc'")),"Talkline exact canonical station and provider revision");
                ensure("JM in the AM|https://nsn.streamguys1.com/nsnstream|128|4".equals(value(db,"SELECT name||'|'||url||'|'||kbps||'|'||lv FROM stations WHERE _id='jm1'")),"JM exact canonical station and provider revision");
                ensure("0".equals(value(db,"SELECT COUNT(*) FROM stations WHERE _id IN ('tline','jm2')")),"duplicates remain retired");
                ensure(prior.equals(value(db,"SELECT group_concat(_id||':'||station,'|') FROM (SELECT * FROM favs ORDER BY _id)")),"revival preserves all favorites");
            }
            sql(db,"UPDATE stations SET url='http://127.0.0.1:9/future' WHERE _id IN ('tlc','jm1')");
            restore.invoke(null,db);
            ensure("http://127.0.0.1:9/future".equals(value(db,"SELECT url FROM stations WHERE _id='tlc'")),"different same-revision URL preserved");
            ensure("http://127.0.0.1:9/future".equals(value(db,"SELECT url FROM stations WHERE _id='jm1'")),"JM different same-revision URL preserved");
            sql(db,"UPDATE stations SET lv=999,name='Future Talkline',url='http://127.0.0.1:9/future2' WHERE _id='tlc'");
            sql(db,"UPDATE stations SET lv=999,name='Future JM',url='http://127.0.0.1:9/future3' WHERE _id='jm1'");
            restore.invoke(null,db);
            ensure("Future Talkline|http://127.0.0.1:9/future2|999".equals(value(db,"SELECT name||'|'||url||'|'||lv FROM stations WHERE _id='tlc'")),"higher provider record preserved");
            ensure("Future JM|http://127.0.0.1:9/future3|999".equals(value(db,"SELECT name||'|'||url||'|'||lv FROM stations WHERE _id='jm1'")),"JM higher provider record preserved");
        } finally { close.invoke(db); }
        ensure("https://live.kcm.fm/livemusic".equals(stationUrl("rkhmusic","http://media.93fm.co.il/livemusic")),"KCM exact publisher");
        ensure("https://live.kcm.fm/livemusic".equals(stationUrl("rkhmusic","http://jradio.ilcast.com:8000/livemusic")),"KCM original stale address");
        ensure("http://janus.shoutca.st:8869/stream".equals(stationUrl("jen1","http://janus.shoutca.st:8869/")),"JEN exact path");
        ensure("https://stream.jewishmusicstream.com:8000/;".equals(stationUrl("jms","http://stream.jewishmusicstream.com:8000/")),"JMS publisher");
        ensure("https://stream.jewishradionetwork.com:8000/;".equals(stationUrl("jms2","http://stream2.jewishmusicstream.com:8000/")),"JRN publisher");
        ensure("https://toker.fm/api/stream".equals(stationUrl("tkr","http://live.toker.fm:6060/")),"Toker exact current publisher");
        ensure("http://live.toker.fm:6062/".equals(stationUrl("tkrl","http://live.toker.fm:6062/")),"inactive low bitrate Toker not revived");
        ensure("http://live.toker.fm:6060/".equals(stationUrl("other","http://live.toker.fm:6060/")),"Toker same URL wrong station unchanged");
        ensure("http://127.0.0.1:9/newer".equals(stationUrl("tkr","http://127.0.0.1:9/newer")),"Toker future URL unchanged");
        ensure("http://127.0.0.1:9/newer".equals(stationUrl("rkhmusic","http://127.0.0.1:9/newer")),"future unrelated URL should pass through");
        ensure("http://media.93fm.co.il/livemusic".equals(stationUrl("other","http://media.93fm.co.il/livemusic")),"different station must not substitute");
        Method clean=Class.forName("com.brochos.jstream.ShomerMetadata").getMethod("clean",String.class);
        ensure("...".equals(clean.invoke(null,"<!doctype html><html><head>gateway document</head></html>")),"Geula HTML document suppressed");
        ensure("...".equals(clean.invoke(null,"\ufeff <HTML>invalid</HTML>")),"BOM uppercase HTML document suppressed");
        ensure("...".equals(clean.invoke(null,"&lt;html>invalid")),"encoded markup suppressed");
        ensure("...".equals(clean.invoke(null,(Object)null)),"null placeholder");
        ensure("...".equals(clean.invoke(null,"  ")),"empty placeholder");
        ensure("Synthetic Artist - Test".equals(clean.invoke(null,"  Synthetic Artist - Test  ")),"ordinary metadata preserved");
        ensure("שלום בדיקה".equals(clean.invoke(null,"שלום בדיקה")),"Hebrew metadata preserved");
        Class<?> entity=Class.forName("org.apache.http.HttpEntity");
        Class<?> bytesEntity=Class.forName("org.apache.http.entity.ByteArrayEntity");
        Constructor<?> entityCtor=bytesEntity.getConstructor(byte[].class);
        Method readSmall=clean.getDeclaringClass().getMethod("readSmall",entity,int.class);
        Object sample=entityCtor.newInstance((Object)"שלום".getBytes(java.nio.charset.StandardCharsets.UTF_8));
        ensure("שלום".equals(readSmall.invoke(null,sample,128)),"bounded UTF8 metadata reads");
        Object large=entityCtor.newInstance((Object)new byte[4097]);
        ensure("".equals(readSmall.invoke(null,large,4096)),"oversized metadata rejected");
        System.out.println("PASS: actual APK ignores raw or encoded HTML and preserves bounded plain-text song metadata.");
        System.out.println("PASS: actual APK catalog migration updates all current records, preserves favorites and future revisions; five exact provider URLs, future URLs unchanged.");
        System.out.println("PASS: actual APK restores exact Talkline and JM canonical records, keeps duplicate rates retired and preserves favorites and later provider revisions.");
    }
}
