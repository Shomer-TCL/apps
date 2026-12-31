package com.shomer.kolh.nativeui;

/** Pure bounded quality policy. Unknown media metadata never proves incompatibility. */
final class QualityPolicy {
 static final int OK=0,DEVICE=1,CODEC=3,UNKNOWN=4;
 static final int[] PRESETS={240,360,480,720,1080,1440,2160};
 static final class Limit {final int height,width,fps;Limit(int h,int w,int f){height=h;width=w;fps=f;}}
 static boolean flip2(String manufacturer,String model,String device,String product){String a=(manufacturer+" "+model+" "+device+" "+product).toLowerCase(java.util.Locale.ROOT);return a.contains("keka")||a.contains("t408dl")||a.contains("4058g")||a.contains("4058w")||a.contains("4058")||a.contains("tcl flip 2");}
 static boolean softwareName(String n){n=n.toLowerCase(java.util.Locale.ROOT);return n.startsWith("omx.google.")||n.startsWith("c2.android.")||n.startsWith("c2.google.")||n.contains("software")||n.contains("ffmpeg");}
 static Limit limit(int h,int fps){return new Limit(h,(h*16+8)/9,fps);}
 static int dimensions(int w,int h,double fps,Limit device){
  if(fps>0&&device.fps>0&&fps>device.fps+.01)return DEVICE;
  if(w<=0||h<=0)return UNKNOWN;
  int sh=Math.min(w,h),lo=Math.max(w,h);
  if(sh>device.height||lo>device.width)return DEVICE;
  return OK;
 }
 static String videoLabel(int w,int h){if(w<=0||h<=0)return "Unknown";return Math.min(w,h)+"p ("+w+"×"+h+")";}
 static String reason(int result,int w,int h,int maximum){return (result==CODEC?"quality-codec":"quality-device")+"|"+w+"|"+h+"|"+maximum;}
 static boolean qualityError(String s){return s!=null&&(s.startsWith("quality-device|")||s.startsWith("quality-codec|"));}
 static int intPart(String reason,int i){try{return Integer.parseInt(reason.split("\\|",-1)[i]);}catch(Exception e){return 0;}}
}
