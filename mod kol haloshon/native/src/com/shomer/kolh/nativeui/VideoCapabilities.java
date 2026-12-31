package com.shomer.kolh.nativeui;
import android.media.*;
import java.util.Locale;

/** Checks advertised device decoder limits; absence of metadata is not proof of failure. */
final class VideoCapabilities {
 private VideoCapabilities(){}
 static String mime(String codecs){
  for(String raw:codecs.toLowerCase(Locale.ROOT).split(",")){
   String c=raw.trim();
   if(c.startsWith("avc1")||c.startsWith("avc3"))return "video/avc";
   if(c.startsWith("hvc1")||c.startsWith("hev1"))return "video/hevc";
   if(c.startsWith("vp09")||c.startsWith("vp9"))return "video/x-vnd.on2.vp9";
   if(c.startsWith("vp08")||c.startsWith("vp8"))return "video/x-vnd.on2.vp8";
   if(c.startsWith("av01"))return "video/av01";
  }
  return "";
 }
 static int check(String codecs,int width,int height,double fps){
  String type=mime(codecs);if(type.isEmpty())return LiveHls.UNKNOWN;
  return checkMime(type,width,height,fps);
 }
 static int checkMime(String type,int width,int height,double fps){
  if(type==null||!type.startsWith("video/"))return LiveHls.UNKNOWN;
  boolean inspected=false,found=false;
  try{
   for(MediaCodecInfo info:new MediaCodecList(MediaCodecList.REGULAR_CODECS).getCodecInfos()){
    if(info.isEncoder())continue;
    for(String supported:info.getSupportedTypes()){
     if(!type.equalsIgnoreCase(supported))continue;found=true;
     if(width<=0||height<=0)return LiveHls.UNKNOWN;
     try{
      MediaCodecInfo.VideoCapabilities v=info.getCapabilitiesForType(supported).getVideoCapabilities();
      if(v==null)continue;
      inspected=true;
      if(fps>0?v.areSizeAndRateSupported(width,height,fps):v.isSizeSupported(width,height))return LiveHls.SUPPORTED;
     }catch(RuntimeException ignored){}
    }
   }
   return inspected||!found?LiveHls.UNSUPPORTED:LiveHls.UNKNOWN;
  }catch(RuntimeException e){return LiveHls.UNKNOWN;}
 }
 static String verdict(int v){return v==LiveHls.SUPPORTED?"size-rate-supported":v==LiveHls.UNSUPPORTED?"size-rate-unsupported":"unknown";}
}
