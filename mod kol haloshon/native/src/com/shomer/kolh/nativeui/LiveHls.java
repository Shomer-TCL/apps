package com.shomer.kolh.nativeui;
import java.io.IOException;
import java.net.URI;
import java.util.*;
import java.util.regex.*;

/** Source-grounded current live HLS contract. Never accepts an arbitrary URL,
 * protected token, playlist outside the selected stream, or guessed legacy alias. */
final class LiveHls {
 static final String HOST="streaming.kolhalashon.com";
 static final int LOW=0,AUTO=1,HIGH=2;
 private LiveHls(){}
 static boolean supported(String alias){return alias!=null&&alias.matches("~khl[A-Za-z0-9]{4}");}
 static String master(String alias,boolean video)throws IOException{
  if(!supported(alias))throw new IOException("unsupported live catalog ID");
  return "https://"+HOST+"/"+(video?"live":"LiveAudio")+"/"+alias.substring(1)+"/playlist.m3u8";
 }
 static boolean allowed(String source){
  try{URI u=new URI(source);return "https".equals(u.getScheme())&&HOST.equalsIgnoreCase(u.getHost())&&(u.getPort()==-1||u.getPort()==443)
    &&u.getRawUserInfo()==null&&u.getRawQuery()==null&&u.getRawFragment()==null&&u.getRawPath()!=null
    &&u.getRawPath().matches("/(?:live|LiveAudio)/khl[A-Za-z0-9]{4}/[A-Za-z0-9_-][A-Za-z0-9_.-]{0,100}\\.m3u8")&&!u.getRawPath().contains("..");
  }catch(Exception ignored){return false;}
 }
 static boolean matches(String source,String alias,boolean video){
  try{return allowed(source)&&new URI(source).getRawPath().startsWith("/"+(video?"live":"LiveAudio")+"/"+alias.substring(1)+"/")&&supported(alias);}catch(Exception e){return false;}
 }
 static final class Choice {
  final String uri,actual;
  Choice(String uri,String actual){this.uri=uri;this.actual=actual;}
  static Choice adaptive(String master){return new Choice(master,"adaptive");}
 }
 // Master playlists with separate audio/video renditions or unusual URLs must
 // stay with the platform adaptive decoder, rather than dropping audio or auth.
 interface Compatibility { int check(String codecs,int width,int height,double fps); }
 static final int UNSUPPORTED=-1,UNKNOWN=0,SUPPORTED=1;
 static String attribute(String attrs,String name){
  Matcher m=Pattern.compile("(?:^|,)"+name+"=(?:\"([^\"]*)\"|([^,]*))(?:,|$)").matcher(attrs);
  if(!m.find())return "";return m.group(1)!=null?m.group(1):m.group(2);
 }
 static int compatibility(Compatibility checker,String attrs){
  if(checker==null)return UNKNOWN;
  try{
   String codecs=attribute(attrs,"CODECS"),res=attribute(attrs,"RESOLUTION"),rate=attribute(attrs,"FRAME-RATE");
   int w=0,h=0;double fps=0;
   if(!res.isEmpty()){String[] xy=res.split("x");if(xy.length!=2)return UNKNOWN;w=Integer.parseInt(xy[0]);h=Integer.parseInt(xy[1]);}
   if(!rate.isEmpty())fps=Double.parseDouble(rate);
   if(w<0||h<0||w>16384||h>16384||Double.isNaN(fps)||Double.isInfinite(fps)||fps<0||fps>240)return UNKNOWN;
   return checker.check(codecs,w,h,fps);
  }catch(RuntimeException e){return UNKNOWN;}
 }
 static Choice choose(String master,String text,int quality){return choose(master,text,quality,null);}
 static Choice choose(String master,String text,int quality,Compatibility checker){
  if(quality==AUTO&&checker==null||text==null||text.length()>131072||!allowed(master))return Choice.adaptive(master);
  String[] lines=text.split("\\r?\\n",-1);if(lines.length==0||!lines[0].trim().equals("#EXTM3U"))return Choice.adaptive(master);
  Map<String,Long> variants=new LinkedHashMap<>();Map<String,Integer> support=new LinkedHashMap<>();Long pending=null;int pendingSupport=UNKNOWN;boolean complex=false;
  try{
   URI parent=new URI(master);String folder=parent.getRawPath().substring(0,parent.getRawPath().lastIndexOf('/')+1);
   for(String raw:lines){
    String line=raw.trim();if(line.isEmpty())continue;
    if(line.startsWith("#EXT-X-MEDIA:")||line.startsWith("#EXT-X-SESSION-KEY:")||line.startsWith("#EXT-X-I-FRAME-STREAM-INF:")||line.startsWith("#EXT-X-SESSION-DATA:")){complex=true;continue;}
    if(line.startsWith("#EXT-X-STREAM-INF:")){
     if(pending!=null)return Choice.adaptive(master);
     String attrs=line.substring(18);
     // Never strip alternate audio, video or subtitle groups from a master.
     if(Pattern.compile("(?:^|,)(?:AUDIO|VIDEO|SUBTITLES|CLOSED-CAPTIONS)\\s*=").matcher(attrs).find())complex=true;
     Matcher m=Pattern.compile("(?:^|,)BANDWIDTH=([0-9]{1,12})(?:,|$)").matcher(attrs);
     if(!m.find())return Choice.adaptive(master);
     pendingSupport=compatibility(checker,attrs);pending=Long.parseLong(m.group(1));if(pending<=0||pending>1000000000L)return Choice.adaptive(master);
    }else if(line.startsWith("#")){if(pending!=null)return Choice.adaptive(master);}
    else{
     if(pending==null)return Choice.adaptive(master); // already a media playlist or malformed master.
     URI next=parent.resolve(line);
     if(!allowed(next.toString())||!next.getRawPath().startsWith(folder)||next.getRawPath().equals(parent.getRawPath())||variants.size()>=32)return Choice.adaptive(master);
     if(variants.containsKey(next.toString()))return Choice.adaptive(master);
     variants.put(next.toString(),pending);support.put(next.toString(),pendingSupport);pending=null;
    }
   }
   if(pending!=null||variants.isEmpty())return Choice.adaptive(master);
   boolean anyRejected=support.containsValue(UNSUPPORTED),anyKnown=support.containsValue(SUPPORTED);
   if(complex){if(checker!=null&&anyRejected)return new Choice(null,"incompatible");return Choice.adaptive(master);}
   if(quality==AUTO&&!anyKnown&&!anyRejected)return Choice.adaptive(master);
   String best=null;int bestSupport=UNSUPPORTED;long score=quality!=LOW?Long.MIN_VALUE:Long.MAX_VALUE;long min=Long.MAX_VALUE,max=Long.MIN_VALUE;
   for(Map.Entry<String,Long> v:variants.entrySet()){int cap=support.get(v.getKey());if(cap==UNSUPPORTED)continue;long b=v.getValue();min=Math.min(min,b);max=Math.max(max,b);
    if(best==null||cap>bestSupport||cap==bestSupport&&(quality!=LOW?b>score:b<score)){best=v.getKey();score=b;bestSupport=cap;}}
   if(best==null)return new Choice(null,"incompatible");
   if(min==max&&bestSupport==UNKNOWN&&variants.size()>1&&!anyRejected)return Choice.adaptive(master);
   return new Choice(best,quality==LOW?"low":"high");
  }catch(Exception ignored){return Choice.adaptive(master);}
 }
}
