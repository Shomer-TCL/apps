package com.shomer.kolh.nativeui;
import java.net.URI;
import java.text.SimpleDateFormat;
import java.util.*;
/** Process-local, bounded, typed native diagnostics. No raw request or response fields. */
final class Diagnostics {
 private static final int LIMIT=384,MAX_LINE=320;
 private static final ArrayDeque<String> events=new ArrayDeque<>();
 private static int dropped;
 private static final LinkedHashMap<String,Integer> observedRequests=new LinkedHashMap<>();
 private static final Set<String> mappingSeen=new LinkedHashSet<>();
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
 // WebView only exposes observed requests, error responses and accessible DOM/resource
 // metadata. Never save a URL/query, raw headers, page text or credentials.
 private static String hostedHost(String h){
  if(h==null)return "none";h=h.toLowerCase(Locale.ROOT);
  // Owner requested the actual provider DNS hostname, not a placeholder. Only
  // syntactically valid names under these exact provider-controlled domains qualify.
  if(h.length()>120||!h.matches("[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?(?:\\.[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?)*"))return "other";
  if(HostedRoute.domain(h,"kolhalashon.com")||HostedRoute.domain(h,"kolhashiurim.com")||HostedRoute.domain(h,"kolhl.com"))return h;
  // Only recognizable public infrastructure domains; an arbitrary subdomain can carry a token.
  for(String cdn:new String[]{"cloudflare.com","cloudfront.net","akamai.net","akamaized.net","googlevideo.com","googleapis.com","gstatic.com","azureedge.net","b-cdn.net"})
   if(HostedRoute.domain(h,cdn))return "external-"+cdn;
  return "external-redacted";
 }
 private static String mediaKind(String path){
  if(path==null)return "other";String p=path.toLowerCase(Locale.ROOT);
  if(p.equals("/new/media/phoneappplayer.aspx"))return "phone-app-player";
  for(String ext:new String[]{"m3u8","mpd","mp4","m4a","mp3","aac","webm","ts","m4s","cmfv","cmfa","js","css","aspx","html","json","xml","png","jpg","woff2"})
   if(p.endsWith("."+ext))return ext;
  return p.startsWith("/live/")||p.startsWith("/liveaudio/")?"live-path":"other";
 }
 private static String pathPattern(String path){
  StringBuilder b=new StringBuilder();int parts=0;
  for(String segment:path.split("/")){
   if(segment.isEmpty())continue;if(++parts>8){b.append("/...");break;}
   String lower=segment.toLowerCase(Locale.ROOT),safe=one(lower,"new","media","phoneappplayer.aspx","live","liveaudio","mp3","mp4","playlist.m3u8","manifest.mpd","hls","dash","stream","video","audio");
   if(safe.equals("other")){String kind=mediaKind("/"+segment);safe=kind.equals("other")||kind.equals("live-path")?"{segment}":"{segment}."+kind;}
   b.append('/').append(safe);if(b.length()>95){b.setLength(95);break;}
  }
  return b.length()==0?"/":b.toString();
 }
 static synchronized void hosted(String stage,String address,String method,boolean mainFrame,int status,Map<String,String> headers){
  String scheme="other",host="none",port="default",kind="other",pattern="none";int depth=0,query=0;
  try{URI u=new URI(address);scheme=one(u.getScheme(),"http","https","rtsp","blob","data");host=hostedHost(u.getHost());
   if(u.getPort()>0)port=Integer.toString(u.getPort());String path=u.getRawPath();kind=mediaKind(path);
   if(path!=null){depth=Math.min(99,path.split("/",-1).length-1);pattern=pathPattern(path);}
   String q=u.getRawQuery();if(q!=null&&!q.isEmpty())query=Math.min(99,q.split("&",-1).length);
  }catch(Exception ignored){}
  String label=one(stage,"open","navigation","blocked-navigation","request","page-start","page-finish","http-error","network-error","ssl-error","media-element","resource-timing","renderer-gone","retry");
  if(label.equals("open")||label.equals("retry")){observedRequests.clear();mappingSeen.clear();}
  if(label.equals("request")){
   String signature=scheme+"|"+host+"|"+port+"|"+kind+"|"+mainFrame+"|"+depth+"|"+query;
   int count=observedRequests.containsKey(signature)?observedRequests.get(signature)+1:1;
   if(observedRequests.size()<128||observedRequests.containsKey(signature))observedRequests.put(signature,Math.min(count,1000000));
   if(count>1&&count%20!=0)return;
  }
  if(HostedRoute.domain(host,"kolhalashon.com")||HostedRoute.domain(host,"kolhashiurim.com")||HostedRoute.domain(host,"kolhl.com"))
   add("hosted provider_endpoint stage="+label+" protocol="+scheme+" host="+host+" port="+port+" media="+kind);
  add("hosted stage="+label+" method="+one(method,"GET","POST","HEAD","OPTIONS")+" main="+mainFrame+" protocol="+scheme+" host="+host+" port="+port+" path_category="+kind+" path_pattern="+pattern+" path_depth="+depth+" query_fields="+query+" status="+(status>=100&&status<=599?status:"unknown"));
  if(headers!=null&&!headers.isEmpty()){
   SortedSet<String> names=new TreeSet<>();int hidden=0;
   String range="none",content="none",accept="none",cache="none",challenge="none",server="none",length="none",origin="none",referer="none",ua="none";
   for(Map.Entry<String,String> h:headers.entrySet()){
    String n=h.getKey()==null?"":h.getKey().toLowerCase(Locale.ROOT),v=h.getValue()==null?"":h.getValue().toLowerCase(Locale.ROOT);
    if(Arrays.asList("accept","accept-encoding","accept-language","content-type","content-length","content-range","range","cache-control","user-agent","origin","referer","location","cookie","set-cookie","authorization","www-authenticate","connection","host","cf-mitigated","server","accept-ranges","transfer-encoding").contains(n)){names.add(n);}
    else {hidden++;continue;}
    if(n.equals("origin"))origin=HostedMapping.providerOrigin(h.getValue());
    if(n.equals("referer"))referer=HostedMapping.refererShape(h.getValue());
    if(n.equals("user-agent"))ua=HostedMapping.agentFamily(h.getValue());
    if(n.equals("range")&&v.matches("bytes=[0-9]{0,15}-[0-9]{0,15}"))range=v;
    if(n.equals("content-type"))content=contentKind(v);
    if(n.equals("accept"))accept=contentKind(v);
    if(n.equals("cf-mitigated"))challenge=v.equals("challenge")?"challenge":"other";
    if(n.equals("server"))server=one(v,"cloudflare","nginx","microsoft-iis","apache");
    if(n.equals("content-length")&&v.matches("[0-9]{1,15}"))length=v;
    if(n.equals("cache-control"))cache=v.contains("no-cache")?"no-cache":v.contains("no-store")?"no-store":v.contains("max-age")?"max-age":"other";
   }
   add("hosted headers names="+joinNames(names)+" other_count="+Math.min(99,hidden)+" values_redacted=true");
   add("hosted header-types range="+range+" content="+content+" accept="+accept+" cache="+cache+" challenge="+challenge+" server="+server+" content_length="+length);
   if(!origin.equals("none")||!referer.equals("none")||!ua.equals("none"))add("hosted header-context origin="+origin+" referer="+referer+" agent="+ua);

  }
 }
 private static String joinNames(Set<String> names){StringBuilder b=new StringBuilder();for(String n:names){if(b.length()!=0)b.append(',');b.append(n);}return b.toString();}
 private static String contentKind(String v){
  if(v.contains("mpegurl"))return "hls";if(v.contains("dash+xml"))return "dash";if(v.startsWith("video/"))return "video";if(v.startsWith("audio/"))return "audio";
  if(v.contains("text/html"))return "html";if(v.contains("application/json"))return "json";if(v.contains("application/javascript"))return "javascript";if(v.contains("*/*"))return "any";if(v.contains("application/octet-stream"))return "binary";return "other";
 }
 static void hostedSelection(boolean video,String selected){
  add("hosted selection format="+format(video)+" selected_shape="+HostedMapping.shape(selected)+" selected_length="+(selected==null?0:Math.min(1024,selected.length())));
 }
 static synchronized void hostedMapping(boolean video,String selected,String address,boolean redirect,int status){
  String observation=HostedMapping.observation(video,selected,address);if(observation==null)return;
  String key=observation+" redirect="+redirect+" status="+(status>=100&&status<=599?status:"unknown");
  if(mappingSeen.size()<128&&mappingSeen.add(key))add("hosted mapping "+key);
 }
 static void hostedTiming(String address,int status,long duration,long transferred,long encoded){
  try{URI u=new URI(address);String h=hostedHost(u.getHost()),kind=mediaKind(u.getRawPath());
   if(!HostedMapping.provider(h)||!Arrays.asList("m3u8","mpd","ts","m4s","mp3","mp4","aac","m4a").contains(kind))return;
   add("hosted timing host="+h+" kind="+kind+" response_status="+(status>=100&&status<=599?status:"unavailable")+" duration_ms="+Math.max(0,Math.min(3600000,duration))+" transfer_bytes="+Math.max(0,Math.min(1000000000,transferred))+" encoded_bytes="+Math.max(0,Math.min(1000000000,encoded)));
  }catch(Exception ignored){}
 }
 static String hostedFingerprint(String stage,String address,int status){
  try{URI u=new URI(address);return stage+"|"+one(u.getScheme(),"http","https","rtsp","blob","data")+"|"+hostedHost(u.getHost())+"|"+mediaKind(u.getRawPath())+"|"+status;}catch(Exception ignored){return stage+"|other";}
 }
 static void hostedWebError(int code){add("hosted WebView error_code="+Math.max(-1000,Math.min(1000,code)));}
 static void hostedState(String state,int ready,int error,boolean paused,boolean seekable){
  add("hosted media state="+one(state,"sample","empty","key-play","key-pause","key-seek","key-unavailable","error","blocked","fullscreen","rotation","retry")+" ready="+Math.max(0,Math.min(4,ready))+" error="+Math.max(0,Math.min(4,error))+" paused="+paused+" seekable="+seekable);
 }
 static synchronized String report(int api){
  StringBuilder out=new StringBuilder("Kol Haloshon.debug 2.65 (265)\nNative and hosted diagnostics; observed WebView metadata only, not a full network trace.\nUTC generated: ").append(utc()).append("\nAndroid API: ").append(api>0&&api<1000?api:0).append("\nCurrent process session only; maximum ").append(LIMIT).append(" events; older events discarded: ").append(dropped).append("\nExact provider DNS hostnames and safe ID relationships retained; unrelated hosts, raw broadcast IDs, full stream URLs, private header values, cookies, access codes and credentials excluded.\n\n");
  for(String e:events)out.append(e).append('\n');return out.toString();
 }
}
