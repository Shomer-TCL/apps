package com.shomer.kolh2.nativeui;

import android.app.Activity;
import android.content.ContentValues;
import android.net.Uri;
import android.os.Build;
import android.os.SystemClock;
import android.provider.MediaStore;
import android.webkit.WebResourceRequest;
import android.webkit.WebView;
import android.widget.Toast;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.*;
import org.json.*;

/** User-initiated, bounded technical diagnostics. No raw content, search text,
 * credentials, full URL parameters, cookies, private headers or media bytes.
 * WebView callbacks expose only observed requests, not a full network trace. */
public final class Diagnostics {
    private static final int LIMIT=BoundedEvents.CAPACITY;
    private static final ArrayDeque<String> events=new ArrayDeque<>();
    private static final long start=SystemClock.elapsedRealtime();
    private static int discarded;
    private static final Set<String> ROUTE=new HashSet<>(Arrays.asList(
        "he","en","fr","regularSite","home","app","appNoVideo","live","LiveAudio","api","search","media",
        "GetFileDownload","playlist.m3u8","chunklist.m3u8","PhoneAppPlayer.aspx","pdf","PDF","imgs"));
    private static final String[] HEADERS={"Accept","Content-Type","Range","Origin","Referer","User-Agent","Cache-Control"};
    private Diagnostics(){}
    static boolean provider(String host){return host!=null&&(host.equalsIgnoreCase("kolhalashon.com")||host.toLowerCase(Locale.ROOT).endsWith(".kolhalashon.com"));}
    public static boolean providerPage(String url){try{Uri u=Uri.parse(url);String h=u.getHost();return ("https".equalsIgnoreCase(u.getScheme())||"http".equalsIgnoreCase(u.getScheme()))&&provider(h)&&u.getUserInfo()==null;}catch(Exception e){return false;}}
    private static String route(String raw){
        try{
            Uri u=Uri.parse(raw);String scheme=u.getScheme(),host=u.getHost();
            if(!"https".equalsIgnoreCase(scheme)&&!"http".equalsIgnoreCase(scheme))return "scheme="+("blob".equals(scheme)?"blob":"other");
            if(!provider(host))return "scheme="+scheme+" host=external-redacted";
            StringBuilder p=new StringBuilder();
            List<String> segments=u.getPathSegments();
            for(String s:segments){if(p.length()>240)break;
                p.append('/');if(ROUTE.contains(s))p.append(s);
                else {String type=s.toLowerCase(Locale.ROOT);int n=type.lastIndexOf('.');String ext=n>=0?type.substring(n):"";
                    p.append("{segment}");if(Arrays.asList(".m3u8",".ts",".aac",".mp3",".mp4",".json",".aspx",".js",".css",".pdf",".png",".jpg").contains(ext))p.append(ext);}
            }
            int queries;try{queries=u.getQueryParameterNames().size();}catch(Exception e){queries=-1;}
            return "scheme="+scheme+" host="+host.toLowerCase(Locale.ROOT)+" port="+u.getPort()+" path="+(p.length()==0?"/":p)+" depth="+segments.size()+" query_fields="+queries;
        }catch(Exception e){return "route=unavailable";}
    }
    private static synchronized void log(String msg){
        discarded=BoundedEvents.append(events,"+"+(SystemClock.elapsedRealtime()-start)+"ms "+msg,discarded);
    }
    public static void screen(Activity a){
        String v="unknown";try{android.content.pm.PackageInfo info=WebView.getCurrentWebViewPackage();if(info!=null&&info.versionName!=null&&info.versionName.matches("[0-9.]{1,35}"))v=info.versionName;}catch(Exception ignored){}
        log("screen="+a.getClass().getSimpleName()+" api="+Build.VERSION.SDK_INT+" webview="+v);
    }
    public static void key(int code,String action){log("physical_key="+code+" action="+action);}
    public static void page(String raw,String phase){log("page "+phase+" "+route(raw));}
    public static void pageStart(String raw){page(raw,"start");}
    public static void pageFinish(WebView view,String raw){page(raw,"finish");sample(view);}
    public static void httpError(WebResourceRequest r,android.webkit.WebResourceResponse res){if(res!=null)error(r,res.getStatusCode(),"http");}
    public static void netError(WebResourceRequest r,android.webkit.WebResourceError err){if(err!=null)error(r,err.getErrorCode(),"network");}
    public static void request(WebResourceRequest r){
        if(r==null)return;
        try{
            String raw=r.getUrl().toString();
            String method=r.getMethod();if(!Arrays.asList("GET","POST","HEAD","OPTIONS","PUT","DELETE","PATCH").contains(method))method="other";
            Map<String,String> h=r.getRequestHeaders();List<String> names=new ArrayList<>();
            for(String known:HEADERS)for(String name:h.keySet())if(known.equalsIgnoreCase(name)){names.add(known.toLowerCase(Locale.ROOT));break;}
            log("request method="+method+" main="+r.isForMainFrame()+" redirect="+r.isRedirect()+" "+route(raw)+" safe_headers="+String.join(",",names)+" total_headers="+h.size());
        }catch(Exception e){log("request metadata unavailable");}
    }
    public static void error(WebResourceRequest r,int status,String type){
        if(r!=null)log("web_error kind="+type+" code="+status+" main="+r.isForMainFrame()+" "+route(r.getUrl().toString()));
    }
    public static void console(android.webkit.ConsoleMessage m){
        if(m==null)return;
        String level=m.messageLevel().name();
        if(!"ERROR".equals(level)&&!"WARNING".equals(level))return;
        String msg=m.message()==null?"":m.message().toLowerCase(Locale.ROOT);
        String category=msg.contains("syntaxerror")||msg.contains("unexpected token")?"syntax-error":
            msg.contains("referenceerror")||msg.contains("is not defined")?"reference-error":
            msg.contains("typeerror")||msg.contains("is not a function")?"type-error":
            msg.contains("chunkloaderror")||msg.contains("loading chunk")?"chunk-load":
            msg.contains("content security policy")?"content-security-policy":
            msg.contains("cors")||msg.contains("access-control")?"cross-origin":
            msg.contains("net::err")||msg.contains("failed to load resource")?"resource-load":
            msg.contains("unhandled")||msg.contains("promise")?"promise-error":"other";
        String feature="none";
        for(String known:new String[]{"replaceall","structuredclone","findlast","randomuuid","atob","resizeobserver","intersectionobserver","androidgooglesignin","google.accounts","optional chaining","nullish coalescing"}){
            if(msg.contains(known)){feature=known.replace(' ','-');break;}
        }
        log("console level="+level+" category="+category+" feature="+feature+" line="+Math.max(0,m.lineNumber())+" "+route(m.sourceId()));
    }
    public static void nativeSample(boolean play,long pos,long duration){log("native_media playing_requested="+play+" position_ms="+pos+" duration_ms="+duration);}
    public static void media(String action,boolean result){log("media_action="+action+" handled="+result);}
    private static String known(String value,String... allowed){for(String a:allowed)if(a.equals(value))return a;return "unknown";}
    private static int bounded(JSONObject j,String key,int low,int high){return Math.max(low,Math.min(high,j.optInt(key,low)));}
    public static void navUnavailable(String reason){log("navigation result="+known(reason,"queue-full","unavailable","window-inactive"));}
    public static void navigation(String action,JSONObject j,boolean routeChanged){
        // Never log raw JSON. Explicit categories and bounded integers only;
        // labels in the transient native chooser are ignored completely.
        String op=known(action,"up","down","left","right","ok","exit-edit","reset","search","controls","choose","inspect","edit-status");
        String result=known(j.optString("result"),"focus","scroll-focus","scroll","edge","none","editing","edit","edit-exit","focus-failed","blocked","stale","delivered","inspect","reset","controls","search-unavailable","error");
        String selected=known(j.optString("selected"),"none","link","button","edit","search","select","toggle","control");
        String active=known(j.optString("active"),"none","link","button","edit","search","select","toggle","control");
        log("navigation action="+op+" result="+result+" selected="+selected+" active="+active+" editing="+j.optBoolean("editing")+" visible="+j.optBoolean("selectedVisible")+" route_changed="+routeChanged+
            " viewport="+bounded(j,"width",0,4096)+"x"+bounded(j,"height",0,4096)+" selected_xy="+bounded(j,"x",-1,4096)+","+bounded(j,"y",-1,4096)+" scroll_y="+bounded(j,"scrollY",0,1000000));
        JSONObject r=j.optJSONObject("roles");
        if(r!=null)log("navigation inventory total="+bounded(j,"total",0,600)+" visible="+bounded(j,"visible",0,600)+" modal="+j.optBoolean("modal")+" scope="+known(j.optString("scope"),"page","panel","modal")+" capped="+j.optBoolean("capped")+" scroll_containers="+bounded(j,"scrolls",0,1200)+" frames="+bounded(j,"frames",0,1200)+
            " links="+bounded(r,"link",0,600)+" buttons="+bounded(r,"button",0,600)+" edit="+bounded(r,"edit",0,600)+" search="+bounded(r,"search",0,600)+" selects="+bounded(r,"select",0,600)+" toggles="+bounded(r,"toggle",0,600)+" other="+bounded(r,"control",0,600));
    }
    public static void sample(WebView w){sample(w,null);}
    public static void sample(WebView w,Runnable done){
        if(w==null||!providerPage(w.getUrl())){if(done!=null)done.run();return;}
        // Nothing user-entered or text-bearing is returned. Only role/category counts,
        // standard media state and resource timing (sanitized immediately by Java).
        final String js="(function(){try{let c={links:0,buttons:0,inputs:0,selects:0,headings:0,dialogs:0};"+
            "for(let k of Object.keys(c)){let q={links:'a[href]',buttons:'button,[role=button]',inputs:'input:not([type=hidden]),textarea',selects:'select',headings:'h1,h2,h3,[role=heading]',dialogs:'[role=dialog],dialog'}[k];c[k]=Array.from(document.querySelectorAll(q)).filter(e=>e.getClientRects().length>0).length;}"+
            "let m=Array.from(document.querySelectorAll('video,audio')).slice(0,4).map(e=>({kind:e.tagName,ready:e.readyState,paused:e.paused,seekable:e.seekable.length>0,error:e.error?e.error.code:0,position:Math.floor(e.currentTime||0),duration:Number.isFinite(e.duration)?Math.floor(e.duration):-1}));"+
            "let p=performance.getEntriesByType('resource').slice(-24).map(x=>({url:x.name,ms:Math.round(x.duration),bytes:x.transferSize||0}));"+
            "let b=document.body,r=document.documentElement,st=b?getComputedStyle(b):null;"+
            "let startup={elements:b?b.querySelectorAll('*').length:0,bodyChildren:b?b.children.length:0,textLength:b?(b.innerText||'').length:0,viewportW:innerWidth,viewportH:innerHeight,bodyW:b?b.offsetWidth:0,bodyH:b?b.offsetHeight:0,ready:document.readyState,hidden:st?st.display==='none'||st.visibility==='hidden':false,replaceAll:typeof String.prototype.replaceAll==='function',structuredClone:typeof window.structuredClone==='function',findLast:typeof Array.prototype.findLast==='function',randomUUID:!!(window.crypto&&typeof crypto.randomUUID==='function')};"+
            "return JSON.stringify({counts:c,media:m,timing:p,startup:startup});}catch(e){return '{}';}})()";
        final String initial=w.getUrl();
        w.evaluateJavascript(js,result->{
            try{
                if(!providerPage(w.getUrl())||!Objects.equals(initial,w.getUrl())||result==null||result.length()>50000)return;
                Object outer=new JSONTokener(result).nextValue();JSONObject j=outer instanceof String?new JSONObject((String)outer):outer instanceof JSONObject?(JSONObject)outer:null;
                if(j==null)return;JSONObject c=j.optJSONObject("counts");
                if(c!=null)log("dom visible links="+c.optInt("links")+" buttons="+c.optInt("buttons")+" inputs="+c.optInt("inputs")+" selects="+c.optInt("selects")+" headings="+c.optInt("headings")+" dialogs="+c.optInt("dialogs"));
                JSONObject z=j.optJSONObject("startup");
                if(z!=null){
                    String ready=z.optString("ready");if(!Arrays.asList("loading","interactive","complete").contains(ready))ready="unknown";
                    log("startup ready="+ready+" elements="+z.optInt("elements")+" body_children="+z.optInt("bodyChildren")+" text_length="+z.optInt("textLength")+" viewport="+z.optInt("viewportW")+"x"+z.optInt("viewportH")+" body="+z.optInt("bodyW")+"x"+z.optInt("bodyH")+" body_hidden="+z.optBoolean("hidden")+" replace_all="+z.optBoolean("replaceAll")+" structured_clone="+z.optBoolean("structuredClone")+" find_last="+z.optBoolean("findLast")+" random_uuid="+z.optBoolean("randomUUID"));
                }
                JSONArray m=j.optJSONArray("media");if(m!=null)for(int i=0;i<Math.min(4,m.length());i++){
                    JSONObject x=m.optJSONObject(i);if(x==null)continue;
                    log("media kind="+("VIDEO".equals(x.optString("kind"))?"video":"audio")+" ready="+x.optInt("ready")+" paused="+x.optBoolean("paused")+" seekable="+x.optBoolean("seekable")+" error="+x.optInt("error")+" position_s="+x.optInt("position")+" duration_s="+x.optInt("duration"));
                }
                JSONArray t=j.optJSONArray("timing");if(t!=null)for(int i=0;i<Math.min(24,t.length());i++){
                    JSONObject x=t.optJSONObject(i);if(x!=null)log("resource_timing "+route(x.optString("url"))+" duration_ms="+x.optInt("ms")+" observed_bytes="+x.optLong("bytes"));
                }
            }catch(Exception ignored){log("DOM sample unavailable");}finally{if(done!=null)done.run();}
        });
    }
    public static void export(Activity a){
        // Snapshot only immutable event references/count at the export tap
        // (after the final sample). String formatting, encoding and file I/O
        // run on the worker, not the physical-key UI thread.
        final ArrayList<String> snapshot;final int dropped;
        synchronized(Diagnostics.class){snapshot=new ArrayList<>(events);dropped=discarded;}
        new Thread(()->{
            StringBuilder b=new StringBuilder("Kol Haloshon v2 0.0.3 diagnostic report\nAndroid API: "+Build.VERSION.SDK_INT+"\n"+
                 "Observed WebView metadata; not a full network trace. No user text, titles, credentials, query values, full URLs, cookies or private header values.\n"+
                 "Events "+snapshot.size()+" / "+LIMIT+", older events dropped "+dropped+"\n\n");
            for(String event:snapshot)b.append(event).append('\n');String text=b.toString();
            Uri item=null;
            try{
                String filename="Kol-Haloshon-v2-0.0.3-"+new SimpleDateFormat("yyyyMMdd-HHmmss",Locale.US).format(new Date())+".txt";
                ContentValues v=new ContentValues();v.put(MediaStore.Downloads.DISPLAY_NAME,filename);v.put(MediaStore.Downloads.MIME_TYPE,"text/plain");v.put(MediaStore.Downloads.RELATIVE_PATH,"Download/");v.put(MediaStore.Downloads.IS_PENDING,1);
                item=a.getContentResolver().insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI,v);
                if(item==null)throw new IllegalStateException();
                try(OutputStream out=a.getContentResolver().openOutputStream(item)){if(out==null)throw new IllegalStateException();out.write(text.getBytes(StandardCharsets.UTF_8));}
                v.clear();v.put(MediaStore.Downloads.IS_PENDING,0);a.getContentResolver().update(item,v,null,null);
                a.runOnUiThread(()->Toast.makeText(a,"Saved in Downloads: "+filename,Toast.LENGTH_LONG).show());
            }catch(Exception e){if(item!=null)try{a.getContentResolver().delete(item,null,null);}catch(Exception ignored){}a.runOnUiThread(()->Toast.makeText(a,"Could not export diagnostics",Toast.LENGTH_LONG).show());}
        },"kol2-diagnostics-export").start();
    }
}
