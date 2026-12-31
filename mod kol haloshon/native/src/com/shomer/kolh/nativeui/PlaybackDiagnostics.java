package com.shomer.kolh.nativeui;
import android.media.*;
import android.os.*;
import java.util.ArrayDeque;

/** No URLs, titles, local paths, identifiers, headers or user input. Session events only. */
final class PlaybackDiagnostics {
 private static final int LIMIT=256;
 private static final ArrayDeque<String> events=new ArrayDeque<>();
 private static long begin=SystemClock.elapsedRealtime();
 private static int dropped;
 private static final ArrayDeque<String> routes=new ArrayDeque<>();
 private static final long routeBegin=SystemClock.elapsedRealtime();
 // Separate bounded trace survives decoder/session reset after a user-selected route switch.
 static synchronized void route(String event){if(routes.size()==32)routes.removeFirst();routes.addLast("+"+(SystemClock.elapsedRealtime()-routeBegin)+"ms "+event);}
 static synchronized void reset(){events.clear();dropped=0;begin=SystemClock.elapsedRealtime();}
 static synchronized void add(String event){if(events.size()==LIMIT){events.removeFirst();dropped++;}events.addLast("+"+(SystemClock.elapsedRealtime()-begin)+"ms "+event);}
 static synchronized String report(){
  StringBuilder b=new StringBuilder("Kol Haloshon.test 0.1.5 playback diagnostics\nAndroid API "+Build.VERSION.SDK_INT+"\nNo titles, URLs, keys, access codes, or paths.\nEvents "+events.size()+"/"+LIMIT+", dropped "+dropped+"\n");
  for(String e:events)b.append(e).append('\n');
  b.append("\nRecent route actions (process-relative, may precede current playback)\n");for(String e:routes)b.append(e).append('\n');return b.toString();
 }
 private static int number(MediaFormat f,String k){try{return f.getInteger(k);}catch(RuntimeException e){return 0;}}
 private static String mime(MediaFormat f){try{String m=f.getString(MediaFormat.KEY_MIME);return m!=null&&m.matches("(?:video|audio)/[A-Za-z0-9.+_-]{1,60}")?m:"unknown";}catch(RuntimeException e){return "unknown";}}
 static String tracks(MediaPlayer p){
  try{
   StringBuilder b=new StringBuilder("tracks");MediaPlayer.TrackInfo[] tracks=p.getTrackInfo();
   int selected=Build.VERSION.SDK_INT>=21?p.getSelectedTrack(MediaPlayer.TrackInfo.MEDIA_TRACK_TYPE_VIDEO):-1;
   b.append(" selected_video=").append(selected);
   for(int i=0;i<Math.min(16,tracks.length);i++){
    MediaPlayer.TrackInfo track=tracks[i];int type=track.getTrackType();
    if(type!=MediaPlayer.TrackInfo.MEDIA_TRACK_TYPE_VIDEO&&type!=MediaPlayer.TrackInfo.MEDIA_TRACK_TYPE_AUDIO)continue;
    b.append(" [").append(i).append(" type=").append(type);
    // Framework TrackInfo format is often null for audio/video on Android 11.
    MediaFormat f=track.getFormat();
    if(f!=null){String mime=mime(f);int w=number(f,MediaFormat.KEY_WIDTH),h=number(f,MediaFormat.KEY_HEIGHT),fps=number(f,MediaFormat.KEY_FRAME_RATE);
     b.append(" mime=").append(mime).append(" size=").append(w).append("x").append(h).append(" fps=").append(fps)
     .append(" profile=").append(number(f,MediaFormat.KEY_PROFILE)).append(" level=").append(number(f,MediaFormat.KEY_LEVEL));
     if(type==MediaPlayer.TrackInfo.MEDIA_TRACK_TYPE_VIDEO)b.append(" capability=").append(VideoCapabilities.verdict(VideoCapabilities.checkMime(mime,w,h,fps)));
    }else b.append(" format=unavailable");
    b.append("]");
   }return b.toString();
  }catch(RuntimeException e){return "tracks unavailable";}
 }
 static boolean noDecodedFrames(MediaPlayer p){
  if(Build.VERSION.SDK_INT<26)return false;
  try{PersistableBundle b=p.getMetrics();return b!=null&&b.containsKey(MediaPlayer.MetricsConstants.FRAMES)&&b.getInt(MediaPlayer.MetricsConstants.FRAMES,-1)==0;}catch(RuntimeException ignored){return false;}
 }
 static String metrics(MediaPlayer p){
  if(Build.VERSION.SDK_INT<26)return "metrics unavailable";
  try{
   PersistableBundle b=p.getMetrics();if(b==null)return "metrics unavailable";
   String mime=b.getString(MediaPlayer.MetricsConstants.MIME_TYPE_VIDEO,"unknown");
   if(!mime.matches("video/[A-Za-z0-9.+_-]{1,60}"))mime="unknown";
   int w=b.getInt(MediaPlayer.MetricsConstants.WIDTH,0),h=b.getInt(MediaPlayer.MetricsConstants.HEIGHT,0);
   String codec=b.getString(MediaPlayer.MetricsConstants.CODEC_VIDEO,"unknown");if(!codec.matches("[A-Za-z0-9._-]{1,100}"))codec="unknown";
   return "metrics codec="+codec+" mime="+mime+" size="+w+"x"+h+" frames="+b.getInt(MediaPlayer.MetricsConstants.FRAMES,-1)+" dropped="+b.getInt(MediaPlayer.MetricsConstants.FRAMES_DROPPED,-1)+" capability="+VideoCapabilities.verdict(VideoCapabilities.checkMime(mime,w,h,0));
  }catch(RuntimeException e){return "metrics unavailable";}
 }
}
