package com.shomer.kolh.nativeui;

import java.net.URI;
import java.net.URLDecoder;
import java.util.*;
import java.util.regex.*;

/** Read-only correlation of a selected catalog ID with an observed provider request.
 * Returns only fixed relational labels, public provider origins and known filename
 * literals. Never returns a selected ID, arbitrary path/query, raw header or token. */
final class HostedMapping {
 private HostedMapping(){}
 static String selection(String page){
  try{URI u=new URI(page);String query=u.getRawQuery();if(query==null)return null;
   for(String field:query.split("&"))if(field.startsWith("FileID="))return URLDecoder.decode(field.substring(7),"UTF-8");
  }catch(Exception ignored){}return null;
 }
 static boolean provider(String host){return host!=null&&(HostedRoute.domain(host,"kolhalashon.com")||HostedRoute.domain(host,"kolhashiurim.com")||HostedRoute.domain(host,"kolhl.com"));}
 private static String segment(String raw)throws Exception{return URLDecoder.decode(raw.replace("+","%2B"),"UTF-8");}
 private static String len(String x){return x==null?"unknown":Integer.toString(Math.min(x.length(),1024));}
 private static String ext(String x){
  if(x==null)return "none";String lower=x.toLowerCase(Locale.ROOT);
  for(String e:new String[]{"mp3","mp4","m4a","aac","m3u8","mpd","ts","m4s","webm"})if(lower.endsWith("."+e))return e;return "none";
 }
 static String shape(String x){
  if(x==null||x.isEmpty())return "unknown";
  String lower=x.toLowerCase(Locale.ROOT);
  if(lower.startsWith("~khl"))return "tilde-khl";if(lower.startsWith("khl"))return "khl";if(x.matches("[0-9]+"))return "numeric";
  if(lower.startsWith("~"))return "tilde-other";return ext(x).equals("none")?"other":"filename";
 }
 private static String stripTilde(String x){return x.startsWith("~")?x.substring(1):x;}
 private static String stripExt(String x){return ext(x).equals("none")?x:x.substring(0,x.lastIndexOf('.'));}
 private static String replaceMp3(String x){return x.toLowerCase(Locale.ROOT).endsWith(".mp3")?x.substring(0,x.length()-4)+".mp4":x;}
 private static String removeKhl(String x){String lower=x.toLowerCase(Locale.ROOT);return lower.startsWith("~khl")?x.substring(4):lower.startsWith("khl")?x.substring(3):x;}
 static String relation(String selected,String pathId){
  if(selected==null||selected.isEmpty()||pathId==null||pathId.isEmpty())return "unknown";
  LinkedHashMap<String,String> tests=new LinkedHashMap<>();
  tests.put("exact",selected);tests.put("mp3-to-mp4",replaceMp3(selected));tests.put("strip-tilde",stripTilde(selected));
  tests.put("strip-tilde-mp3-to-mp4",stripTilde(replaceMp3(selected)));tests.put("strip-extension",stripExt(selected));
  tests.put("strip-tilde-extension",stripExt(stripTilde(selected)));tests.put("strip-khl-prefix",removeKhl(selected));
  tests.put("strip-khl-prefix-extension",stripExt(removeKhl(selected)));tests.put("append-mp4",selected+".mp4");tests.put("append-mp3",selected+".mp3");
  tests.put("strip-tilde-append-mp4",stripTilde(selected)+".mp4");tests.put("strip-tilde-append-mp3",stripTilde(selected)+".mp3");tests.put("append-m4a",selected+".m4a");tests.put("append-aac",selected+".aac");
  tests.put("replace-extension-mp4",stripExt(selected)+".mp4");tests.put("replace-extension-mp3",stripExt(selected)+".mp3");
  for(Map.Entry<String,String> e:tests.entrySet())if(pathId.equals(e.getValue()))return e.getKey();
  for(Map.Entry<String,String> e:tests.entrySet())if(pathId.equalsIgnoreCase(e.getValue()))return e.getKey()+"-case-folded";
  int offset=selected.indexOf(pathId);if(offset>=0)return "selected-substring-"+offset+"-"+(offset+pathId.length());
  offset=pathId.indexOf(selected);if(offset>=0)return "stream-contains-selected-"+offset+"-"+(offset+selected.length());
  return "different";
 }
 private static String knownCase(String value,String... known){
  for(String k:known)if(k.equalsIgnoreCase(value)&&value.matches("[a-zA-Z0-9.]+"))return value;
  return "other";
 }
 static String observation(boolean video,String selected,String address){
  try{
   URI u=new URI(address);String host=u.getHost(),scheme=u.getScheme();if(!provider(host)||!("http".equalsIgnoreCase(scheme)||"https".equalsIgnoreCase(scheme))||u.getRawUserInfo()!=null||u.getRawPath()==null)return null;
   String[] raw=u.getRawPath().split("/",-1);if(raw.length<3||raw.length>16)return null;
   String last=segment(raw[raw.length-1]),kind=ext(last);
   if(!Arrays.asList("m3u8","mpd","ts","m4s","mp4","mp3","m4a","aac").contains(kind))return null;
   int idIndex=raw.length-2;String id=segment(raw[idIndex]);if(id.length()>1024||id.indexOf('/')>=0)return null;
   String prefix=raw.length>3?knownCase(segment(raw[idIndex-1]),"live","liveaudio","hls","dash","mp3","mp4","audio","video","stream"):"other";
   String first=raw.length>4?knownCase(segment(raw[1]),"mp3","mp4","live","liveaudio","hls","dash","audio","video","stream"):"none";
   String literal=knownCase(last,"playlist.m3u8","manifest.mpd","master.m3u8","index.m3u8","chunklist.m3u8");
   String encoding=raw[idIndex].equals(id)?"literal":raw[idIndex].contains("%")?"percent-escaped":"other";
   return "format="+(video?"video":"audio")+" kind="+kind+" prefix="+prefix+" first="+first+" basename="+(literal.equals("other")?"redacted-"+kind:literal)
     +" basename_encoding="+(raw[raw.length-1].equals(last)?"literal":"escaped")+" relation="+relation(selected,id)+" encoding="+encoding+" selected_shape="+shape(selected)+" selected_ext="+ext(selected)+" selected_len="+len(selected)
     +" stream_shape="+shape(id)+" stream_ext="+ext(id)+" stream_len="+len(id)+" query_fields="+(u.getRawQuery()==null||u.getRawQuery().isEmpty()?0:Math.min(99,u.getRawQuery().split("&",-1).length));
  }catch(Exception ignored){return null;}
 }
 static String providerOrigin(String value){
  try{URI u=new URI(value);String h=u.getHost(),s=u.getScheme();int p=u.getPort();
   if(!provider(h)||u.getRawUserInfo()!=null||!("https".equalsIgnoreCase(s)||"http".equalsIgnoreCase(s))||!h.matches("[a-zA-Z0-9.-]{1,120}"))return "redacted";
   return s.toLowerCase(Locale.ROOT)+"://"+h.toLowerCase(Locale.ROOT)+(p==-1?"":":"+p);
  }catch(Exception ignored){return "redacted";}
 }
 static String refererShape(String value){
  try{URI u=new URI(value);String origin=providerOrigin(value);if(origin.equals("redacted"))return origin;
   String p=u.getPath();String known=p==null||p.isEmpty()||p.equals("/")?"root":p.equalsIgnoreCase("/New/Media/PhoneAppPlayer.aspx")?"phone-app-player":"other";
   return origin+" path="+known+" query="+(u.getRawQuery()==null?"absent":"redacted");
  }catch(Exception ignored){return "redacted";}
 }
 static String agentFamily(String raw){
  if(raw==null)return "none";Matcher m=Pattern.compile("(?:Chrome|Chromium)/([0-9]{1,4}(?:\\.[0-9]{1,6}){0,3})",Pattern.CASE_INSENSITIVE).matcher(raw);
  return (m.find()?"chromium-"+m.group(1):"other")+(raw.contains("; wv")?"-webview":"");
 }
}
