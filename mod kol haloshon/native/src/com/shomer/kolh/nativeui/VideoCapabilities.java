package com.shomer.kolh.nativeui;
import android.content.Context;
import android.media.*;
import android.os.Build;
import java.util.*;
/** Hardware-only decoder admission, portable cap with verified conservative Flip2 profile. */
final class VideoCapabilities {
 private static volatile QualityPolicy.Limit cached;
 private VideoCapabilities(){}
 static QualityPolicy.Limit deviceLimit(){
  QualityPolicy.Limit old=cached;if(old!=null)return old;
  if(QualityPolicy.flip2(Build.MANUFACTURER,Build.MODEL,Build.DEVICE,Build.PRODUCT))return cached=QualityPolicy.limit(720,30);
  int h=720;for(int candidate:QualityPolicy.PRESETS)if(candidate>h){QualityPolicy.Limit p=QualityPolicy.limit(candidate,0);if(hardware("video/avc",p.width,p.height,30,0,0)==LiveHls.SUPPORTED)h=candidate;}
  return cached=QualityPolicy.limit(h,0);
 }
 static String mime(String codecs){
  for(String raw:codecs.toLowerCase(Locale.ROOT).split(",")){String c=raw.trim();
   if(c.startsWith("avc1")||c.startsWith("avc3"))return "video/avc";if(c.startsWith("hvc1")||c.startsWith("hev1"))return "video/hevc";
   if(c.startsWith("vp09")||c.startsWith("vp9"))return "video/x-vnd.on2.vp9";if(c.startsWith("vp08")||c.startsWith("vp8"))return "video/x-vnd.on2.vp8";if(c.startsWith("av01"))return "video/av01";
  }return "";
 }
 static int profile(String codecs){for(String raw:codecs.toLowerCase(Locale.ROOT).split(",")){String c=raw.trim();if(c.matches("avc[13]\\.[0-9a-f]{6}")){int x=Integer.parseInt(c.substring(5,7),16),flags=Integer.parseInt(c.substring(7,9),16);if(x==66)return (flags&64)!=0?65536:1;if(x==77)return 2;if(x==88)return 4;if(x==100)return (flags&12)==12?524288:8;if(x==110)return 16;if(x==122)return 32;if(x==244)return 64;}
   if(c.startsWith("hvc1.")||c.startsWith("hev1.")){String[] f=c.split("\\.");if(f.length>1){if(f[1].equals("1"))return 1;if(f[1].equals("2"))return 2;if(f[1].equals("3"))return 4;}}}return 0;}
 static int level(String codecs){for(String raw:codecs.toLowerCase(Locale.ROOT).split(",")){String c=raw.trim();if(c.matches("avc[13]\\.[0-9a-f]{6}")){int n=Integer.parseInt(c.substring(9,11),16),flags=Integer.parseInt(c.substring(7,9),16);if(n==11&&(flags&16)!=0)return 2;int[] values={10,11,12,13,20,21,22,30,31,32,40,41,42,50,51,52,60,61,62};for(int i=0;i<values.length;i++)if(values[i]==n)return i==0?1:1<<(i+1);}}return 0;}
 static int check(Context c,String codecs,int w,int h,double fps){
  int dim=QualityPolicy.dimensions(w,h,fps,deviceLimit());if(dim==QualityPolicy.DEVICE)return LiveHls.UNSUPPORTED;
  String type=mime(codecs);if(type.isEmpty()||w<=0||h<=0)return LiveHls.UNKNOWN;
  return hardware(type,w,h,fps,profile(codecs),level(codecs));
 }
 static int evaluate(Context c,int w,int h,double fps,MediaFormat format){
  if(format!=null){if(w<=0)w=number(format,MediaFormat.KEY_WIDTH);if(h<=0)h=number(format,MediaFormat.KEY_HEIGHT);if(fps<=0)fps=rate(format);}
  int dim=QualityPolicy.dimensions(w,h,fps,deviceLimit());if(dim==QualityPolicy.DEVICE)return dim;
  if(format==null||w<=0||h<=0)return dim;
  String mime=null;try{mime=format.getString(MediaFormat.KEY_MIME);}catch(RuntimeException ignored){}
  if(mime==null||!mime.startsWith("video/"))return dim;
  return hardware(mime,w,h,fps,number(format,MediaFormat.KEY_PROFILE),number(format,MediaFormat.KEY_LEVEL))==LiveHls.UNSUPPORTED?QualityPolicy.CODEC:dim;
 }
 static double rate(MediaFormat format){try{return format.getFloat(MediaFormat.KEY_FRAME_RATE);}catch(RuntimeException e){return number(format,MediaFormat.KEY_FRAME_RATE);}}
 static int number(MediaFormat format,String key){try{return format.getInteger(key);}catch(RuntimeException e){return 0;}}
 static MediaFormat selectedVideo(MediaPlayer player){try{MediaPlayer.TrackInfo[] tracks=player.getTrackInfo();int selected=player.getSelectedTrack(MediaPlayer.TrackInfo.MEDIA_TRACK_TYPE_VIDEO);if(selected>=0&&selected<tracks.length)return tracks[selected].getFormat();for(MediaPlayer.TrackInfo track:tracks)if(track.getTrackType()==MediaPlayer.TrackInfo.MEDIA_TRACK_TYPE_VIDEO)return track.getFormat();}catch(RuntimeException ignored){}return null;}
 interface Probe {int inspect(String type,int width,int height,double fps,int profile,int level);}
 private static volatile Probe probe=VideoCapabilities::realHardware;
 static int hardware(String type,int width,int height,double fps,int profile,int level){return probe.inspect(type,width,height,fps,profile,level);}
 static int realHardware(String type,int width,int height,double fps,int profile,int level){
  if(type==null||!type.startsWith("video/")||width<=0||height<=0)return LiveHls.UNKNOWN;
  boolean examined=false,found=false,uncertain=false;
  try{for(MediaCodecInfo info:new MediaCodecList(MediaCodecList.REGULAR_CODECS).getCodecInfos()){
   if(info.isEncoder())continue;for(String supported:info.getSupportedTypes()){
    if(!type.equalsIgnoreCase(supported))continue;found=true;
    if(Build.VERSION.SDK_INT>=29?!info.isHardwareAccelerated():QualityPolicy.softwareName(info.getName()))continue;
    try{MediaCodecInfo.CodecCapabilities caps=info.getCapabilitiesForType(supported);MediaCodecInfo.VideoCapabilities v=caps.getVideoCapabilities();if(v==null){uncertain=true;continue;}examined=true;
     boolean size=fps>0?v.areSizeAndRateSupported(width,height,fps):v.isSizeSupported(width,height);if(!size)continue;
     if(profile>0){boolean matched=false;for(MediaCodecInfo.CodecProfileLevel p:caps.profileLevels)if((p.profile==profile||type.equals("video/avc")&&(profile==65536&&p.profile==1||profile==524288&&p.profile==8))&&(level<=0||!type.equals("video/avc")||p.level>=level)){matched=true;break;}if(!matched){if(caps.profileLevels.length==0)uncertain=true;continue;}}
     return LiveHls.SUPPORTED;
    }catch(RuntimeException ignored){uncertain=true;}
   }
  }return uncertain?LiveHls.UNKNOWN:examined||found?LiveHls.UNSUPPORTED:LiveHls.UNSUPPORTED;}catch(RuntimeException e){return LiveHls.UNKNOWN;}
 }
}
