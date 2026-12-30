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
 static Choice choose(String master,String text,int quality){
  if(quality==AUTO||text==null||text.length()>131072||!allowed(master))return Choice.adaptive(master);
  String[] lines=text.split("\\r?\\n",-1);if(lines.length==0||!lines[0].trim().equals("#EXTM3U"))return Choice.adaptive(master);
  Map<String,Long> variants=new LinkedHashMap<>();Long pending=null;
  try{
   URI parent=new URI(master);String folder=parent.getRawPath().substring(0,parent.getRawPath().lastIndexOf('/')+1);
   for(String raw:lines){
    String line=raw.trim();if(line.isEmpty())continue;
    if(line.startsWith("#EXT-X-MEDIA:")||line.startsWith("#EXT-X-SESSION-KEY:")||line.startsWith("#EXT-X-I-FRAME-STREAM-INF:")||line.startsWith("#EXT-X-SESSION-DATA:"))return Choice.adaptive(master);
    if(line.startsWith("#EXT-X-STREAM-INF:")){
     if(pending!=null)return Choice.adaptive(master);
     String attrs=line.substring(18);
     // Never strip alternate audio, video or subtitle groups from a master.
     if(Pattern.compile("(?:^|,)(?:AUDIO|VIDEO|SUBTITLES|CLOSED-CAPTIONS)\\s*=").matcher(attrs).find())return Choice.adaptive(master);
     Matcher m=Pattern.compile("(?:^|,)BANDWIDTH=([0-9]{1,12})(?:,|$)").matcher(attrs);
     if(!m.find())return Choice.adaptive(master);
     pending=Long.parseLong(m.group(1));if(pending<=0||pending>1000000000L)return Choice.adaptive(master);
    }else if(line.startsWith("#")){if(pending!=null)return Choice.adaptive(master);}
    else{
     if(pending==null)return Choice.adaptive(master); // already a media playlist or malformed master.
     URI next=parent.resolve(line);
     if(!allowed(next.toString())||!next.getRawPath().startsWith(folder)||next.getRawPath().equals(parent.getRawPath())||variants.size()>=32)return Choice.adaptive(master);
     if(variants.containsKey(next.toString()))return Choice.adaptive(master);
     variants.put(next.toString(),pending);pending=null;
    }
   }
   if(pending!=null||variants.size()<2)return Choice.adaptive(master);
   String best=null;long score=quality==HIGH?Long.MIN_VALUE:Long.MAX_VALUE;long min=Long.MAX_VALUE,max=Long.MIN_VALUE;
   for(Map.Entry<String,Long> v:variants.entrySet()){long b=v.getValue();min=Math.min(min,b);max=Math.max(max,b);
    if(best==null||(quality==HIGH?b>score:b<score)){best=v.getKey();score=b;}}
   if(min==max)return Choice.adaptive(master);
   return new Choice(best,quality==HIGH?"high":"low");
  }catch(Exception ignored){return Choice.adaptive(master);}
 }
}
