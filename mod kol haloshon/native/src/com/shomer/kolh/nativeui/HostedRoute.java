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
 // Exact original KhlMediaPlayer flags for an authorized recorded video.
 // Replay is IsLiveFile=true AND IsLiveArchiveFile=true; ordinary archive has neither.
 static String recorded(String id,int position,boolean replay)throws Exception{
  if(id==null||!id.matches("[0-9]{4,64}")||position<0)throw new java.io.IOException("Invalid recorded selection");
  return PAGE+"?FileID="+Provider.encode(id)+"&Position="+position+"&FileType=Video"+(replay?"&Live=true&LiveArchive=True":"");
 }
 static boolean providerPage(String value){
  try{URI u=new URI(value);String h=u.getHost();String s=u.getScheme();int p=u.getPort();
   return u.getRawUserInfo()==null&&h!=null&&(s.equalsIgnoreCase("http")||s.equalsIgnoreCase("https"))
    &&(p==-1||p==80||p==443)&&(domain(h,"kolhalashon.com")||domain(h,"kolhashiurim.com")||domain(h,"kolhl.com"));
  }catch(Exception e){return false;}
 }
 static boolean initial(String value,boolean video){return initial(value,video,"live");}
 static boolean initial(String value,boolean video,String mode){
  try{URI u=new URI(value);
   if(!providerPage(value)||!"api.kolhalashon.com".equalsIgnoreCase(u.getHost())||!"/New/Media/PhoneAppPlayer.aspx".equals(u.getPath())||u.getRawFragment()!=null||u.getRawQuery()==null)return false;
   String q=u.getRawQuery();
   if("live".equals(mode))return q.matches("FileID=[^&]{1,3072}&Position=0"+(video?"&FileType=Video":"")+"&Live=true");
   if(!video||(!"archive".equals(mode)&&!"replay".equals(mode)))return false;
   if(!q.matches("FileID=[0-9]{4,64}&Position=[0-9]{1,10}&FileType=Video"+("replay".equals(mode)?"&Live=true&LiveArchive=True":"")))return false;
   String position=q.substring(q.indexOf("&Position=")+10,q.indexOf("&FileType="));return Long.parseLong(position)<=Integer.MAX_VALUE;
  }catch(Exception e){return false;}
 }
 static boolean domain(String h,String suffix){h=h.toLowerCase(Locale.ROOT);return h.equals(suffix)||h.endsWith("."+suffix);}
}
