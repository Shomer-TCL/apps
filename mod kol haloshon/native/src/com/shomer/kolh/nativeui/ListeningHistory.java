package com.shomer.kolh.nativeui;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** Separate bounded native history. Never stores resolved network URLs or access codes. */
final class ListeningHistory {
    private static final int LIMIT=50;
    private static final Object LOCK=new Object();
    final SharedPreferences prefs;
    ListeningHistory(Context c){prefs=c.getApplicationContext().getSharedPreferences("ShomerListeningHistory",0);}
    static final class Entry {
        final String key,title,subtitle,path; final boolean video,local,hd; final int pos,duration;
        Entry(JSONObject o){key=o.optString("key");title=o.optString("title");subtitle=o.optString("subtitle");path=o.optString("path");video=o.optBoolean("video");local=o.optBoolean("local");hd=o.optBoolean("hd");pos=Math.max(0,o.optInt("pos"));duration=Math.max(0,o.optInt("duration"));}
        String identity(){return (local?"local:"+path:"archive:"+key)+":"+video;}
    }
    private JSONArray read(){try{return new JSONArray(prefs.getString("entries","[]"));}catch(Exception e){return new JSONArray();}}
    List<Entry> entries(){synchronized(LOCK){List<Entry> result=new ArrayList<>();JSONArray a=read();for(int i=0;i<Math.min(a.length(),LIMIT);i++){JSONObject o=a.optJSONObject(i);if(o!=null){Entry e=new Entry(o);if(!e.key.isEmpty()&&!e.title.isEmpty()&&(!e.local||!e.path.isEmpty()))result.add(e);}}return result;}}
    void save(PlaybackService.Spec s,int pos,int duration){
        if(s.live||(!s.local&&!s.archive))return;
        synchronized(LOCK){try{
            JSONObject o=new JSONObject().put("key",s.key).put("title",s.title).put("subtitle",s.subtitle).put("local",s.local).put("video",s.video).put("hd",s.hd).put("path",s.local?s.source:"").put("pos",Math.max(0,pos)).put("duration",Math.max(0,duration));
            String id=new Entry(o).identity();JSONArray next=new JSONArray().put(o),old=read();
            for(int i=0;i<old.length()&&next.length()<LIMIT;i++){JSONObject p=old.optJSONObject(i);if(p!=null&&!id.equals(new Entry(p).identity()))next.put(p);}
            prefs.edit().putString("entries",next.toString()).apply();
        }catch(Exception ignored){}}
    }
    void clear(){synchronized(LOCK){prefs.edit().remove("entries").apply();}}
}
