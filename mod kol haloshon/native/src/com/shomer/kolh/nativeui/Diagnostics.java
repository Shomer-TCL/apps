package com.shomer.kolh.nativeui;
import java.net.URI;
import java.text.SimpleDateFormat;
import java.util.*;
/** Process-local, bounded, typed native diagnostics. No raw request or response fields. */
final class Diagnostics {
 private static final int LIMIT=192,MAX_LINE=240;
 private static final ArrayDeque<String> events=new ArrayDeque<>();
 private static int dropped;
 private Diagnostics(){}
 static long now(){return System.nanoTime();}
 static long elapsed(long start){return start<=0?0:Math.max(0,Math.min(3600000L,(now()-start)/1000000L));}
 private static String utc(){SimpleDateFormat f=new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'",Locale.ROOT);f.setTimeZone(TimeZone.getTimeZone("UTC"));return f.format(new Date());}
 private static synchronized void add(String line){if(line.length()>MAX_LINE)return;if(events.size()==LIMIT){events.removeFirst();if(dropped<Integer.MAX_VALUE)dropped++;}events.addLast(utc()+" "+line);}
 static boolean liveMethod(String method){return "GetNewLiveAudioList2".equals(method)||"GetLiveVideoListWithAccessCode2".equals(method);}
 static void metadata(String method,boolean replay,int status,int count,long start,String outcome){
  if(!liveMethod(method))return;
  add("metadata method="+method+" mode="+(replay?"replay":"live")+" HTTP="+(status>=100&&status<=599?Integer.toString(status):"not-received")+" count="+boundedCount(count)+" elapsed_ms="+elapsed(start)+" outcome="+one(outcome,"success","timeout","io","http-error","invalid-response","synthetic","cancelled"));
 }
 static void list(boolean video,boolean replay,int total,int named,boolean ok){add("list format="+format(video)+" mode="+(replay?"replay":"live")+" cache=not-used result="+(ok?"loaded":"failed")+" total="+boundedCount(total)+" named="+boundedCount(named));}
 private static String boundedCount(int c){return c>=0&&c<=25000?Integer.toString(c):"n/a";}
 private static String format(boolean video){return video?"video":"audio";}
 private static String one(String value,String... allowed){for(String s:allowed)if(s.equals(value))return s;return "other";}
 static void route(boolean video,String address,boolean alias){
  String scheme="other",host="other",port="default";
  try{URI u=new URI(address);scheme=one(u.getScheme(),"http","https","rtsp");host=one(u.getHost(),"api.kolhalashon.com","www.kolhashiurim.com","kolhashiurim.com","mp4.kolhashiurim.com","www.kolhalashon.com","kolhalashon.com");if(u.getPort()!=-1)port=one(Integer.toString(u.getPort()),"80","443","1935");}catch(Exception ignored){}
  add("route format="+format(video)+" transport="+scheme+" host="+host+" port="+port+" path_category="+(video?"live-video":"live-audio")+" identifier_shape="+(alias?"alias":"other"));
 }
 static void stage(boolean video,String stage,String reason,String code,long start){
  String label=one(stage,"decoder setup","setDataSource","prepareAsync","prepare callback","prepare watchdog","prepared","playback","buffer start","buffer end","completed","start");
  String cause=one(reason,"none","io","timeout","unsupported","malformed","decoder","playback");
  String safeCode=code!=null&&code.matches("MediaPlayer -?[0-9]{1,10}/-?[0-9]{1,10}")?code:"n/a";
  add("player format="+format(video)+" stage="+label+" reason="+cause+" native="+safeCode+" elapsed_ms="+elapsed(start));
 }
 static synchronized String report(int api){
  StringBuilder out=new StringBuilder("Kol Haloshon.debug 2.62 (262)\nNative-only diagnostics; no hosted player or traffic capture.\nUTC generated: ").append(utc()).append("\nAndroid API: ").append(api>0&&api<1000?api:0).append("\nCurrent process session only; maximum ").append(LIMIT).append(" events; older events discarded: ").append(dropped).append("\nNo broadcast titles, identifiers, full URLs, headers, cookies, access codes or credentials.\n\n");
  for(String e:events)out.append(e).append('\n');return out.toString();
 }
}
