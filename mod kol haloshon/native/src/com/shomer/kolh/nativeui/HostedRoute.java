package com.shomer.kolh.nativeui;
import java.net.URI;
import java.util.Locale;
final class HostedRoute {
 static final String PAGE="http://api.kolhalashon.com/New/Media/PhoneAppPlayer.aspx";
 private HostedRoute(){}
 static String url(Provider.Live x,String code)throws Exception{
  if(x==null||x.replay||!x.accepts(code)||Provider.unnamedLive(x.title)||x.id==null||x.id.length()<4||x.id.length()>1024)throw new java.io.IOException("Invalid live selection");
  // Original KhlMediaPlayer passed the FileName directly to this exact page.
  return fromId(x.id,x.video);
 }
 static String fromId(String id,boolean video)throws Exception{
  if(id==null||id.length()<4||id.length()>1024)throw new java.io.IOException("Invalid live selection");
  return PAGE+"?FileID="+Provider.encode(id).replace("%7E","~")+"&Position=0"+(video?"&FileType=Video":"")+"&Live=true";
 }
 static boolean providerPage(String value){
  try{URI u=new URI(value);String h=u.getHost();String s=u.getScheme();int p=u.getPort();
   return u.getRawUserInfo()==null&&h!=null&&(s.equalsIgnoreCase("http")||s.equalsIgnoreCase("https"))
    &&(p==-1||p==80||p==443)&&(domain(h,"kolhalashon.com")||domain(h,"kolhashiurim.com")||domain(h,"kolhl.com"));
  }catch(Exception e){return false;}
 }
 static boolean initial(String value,boolean video){
  try{URI u=new URI(value);return providerPage(value)&&"api.kolhalashon.com".equalsIgnoreCase(u.getHost())
   &&"/New/Media/PhoneAppPlayer.aspx".equals(u.getPath())&&u.getRawFragment()==null&&u.getRawQuery()!=null
   &&u.getRawQuery().matches("FileID=[^&]{1,3072}&Position=0"+(video?"&FileType=Video":"")+"&Live=true");
  }catch(Exception e){return false;}
 }
 static boolean domain(String h,String suffix){h=h.toLowerCase(Locale.ROOT);return h.equals(suffix)||h.endsWith("."+suffix);}
}
