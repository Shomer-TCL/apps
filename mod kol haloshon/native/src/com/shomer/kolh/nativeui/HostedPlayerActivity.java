package com.shomer.kolh.nativeui;

import android.app.*;
import android.content.*;
import android.content.pm.ActivityInfo;
import android.content.res.Configuration;
import android.graphics.Color;
import android.media.AudioManager;
import android.net.http.SslError;
import android.os.*;
import android.view.*;
import android.webkit.*;
import android.widget.*;
import org.json.*;
import java.util.*;

/** Debug-only dedicated player for the original provider's live page. No browser UI,
 * arbitrary URL entry, download interception, proxy, credential capture or JS bridge. */
public final class HostedPlayerActivity extends Activity {
 private final Handler main=new Handler(Looper.getMainLooper());
 private WebView web; private View custom; private WebChromeClient.CustomViewCallback customCallback;
 private FrameLayout frame; private LinearLayout root,bar; private TextView heading,status;
 private Look look; private String page; private String selected; private boolean video,he,full,closed,visible,diagnosticPending,pageFailed;
 private boolean seekHeld;private int pressed=-1,device,epoch,pressEpoch;private long downTime;private int holdRepeats;
 private String t(String en,String heb){return he?heb:en;}
 private final Runnable sample=new Runnable(){public void run(){if(visible&&!closed){sampleMedia();main.postDelayed(this,3000);}}};
 private final Runnable held=new Runnable(){public void run(){
  if(!validPress()||(pressed!=KeyEvent.KEYCODE_DPAD_LEFT&&pressed!=KeyEvent.KEYCODE_DPAD_RIGHT))return;
  seekHeld=true;holdRepeats++;seek((pressed==KeyEvent.KEYCODE_DPAD_LEFT?-1:1)*Math.min(125,25+holdRepeats*10));main.postDelayed(this,350);
 }};
 @Override public void onCreate(Bundle saved){
  setTheme(Look.activityTheme(this));super.onCreate(saved);requestWindowFeature(Window.FEATURE_NO_TITLE);TclMenuBar.beforeContent(this);
  page=getIntent().getStringExtra("page");video=getIntent().getBooleanExtra("video",false);
  if(!HostedRoute.initial(page,video)){finish();return;}selected=HostedMapping.selection(page);
  he=Boolean.TRUE.equals(new LegacyStore(this).app.UseHebrew());look=new Look(this);look.systemBars(this);
  getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);setVolumeControlStream(AudioManager.STREAM_MUSIC);
  // WebView/Chromium owns HTML media audio focus; do not compete with its focus
  // request. Stop the previous native session before opening the hosted player.
  PlaybackService.Snapshot ss=PlaybackService.snapshot;if(ss.id!=0)PlaybackService.command(ss.id,"stop",0);
  if(saved!=null)full=saved.getBoolean("full");
  root=look.vertical();heading=look.label(getIntent().getStringExtra("title"),15,look.text,true);heading.setSingleLine(true);heading.setEllipsize(android.text.TextUtils.TruncateAt.END);heading.setPadding(look.dp(5),0,look.dp(5),0);root.addView(heading,new LinearLayout.LayoutParams(-1,look.dp(26)));
  frame=new FrameLayout(this);frame.setBackgroundColor(Color.BLACK);root.addView(frame,new LinearLayout.LayoutParams(-1,0,1));
  status=look.label(t("Hosted • Connecting…","נגן מקורי • מתחבר…"),11,look.accent,true);status.setSingleLine(true);status.setEllipsize(android.text.TextUtils.TruncateAt.END);status.setPadding(look.dp(5),0,look.dp(5),0);root.addView(status,new LinearLayout.LayoutParams(-1,look.dp(18)));
  bar=look.horizontal();bar.setBackgroundColor(look.bar);bar.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
  bar.addView(look.soft(t("Options","אפשרויות"),this::options),new LinearLayout.LayoutParams(0,look.dp(27),1));
  bar.addView(look.soft(t("Play/Pause","נגן/השהה"),this::toggle),new LinearLayout.LayoutParams(0,look.dp(27),1));
  bar.addView(look.soft(t("Back","חזור"),this::back),new LinearLayout.LayoutParams(0,look.dp(27),1));root.addView(bar);
  setContentView(root);TclMenuBar.afterContent(this);setupWeb();layout();open(false);
 }
 private void setupWeb(){
  web=new WebView(this);frame.addView(web,new FrameLayout.LayoutParams(-1,-1));web.setBackgroundColor(Color.BLACK);
  WebSettings settings=web.getSettings();settings.setJavaScriptEnabled(true);settings.setDomStorageEnabled(true);settings.setAllowFileAccess(false);settings.setAllowContentAccess(false);settings.setAllowFileAccessFromFileURLs(false);settings.setAllowUniversalAccessFromFileURLs(false);settings.setJavaScriptCanOpenWindowsAutomatically(false);settings.setSupportMultipleWindows(false);
  // The explicit user selection and OK key are the media gesture. No remote autoplay probing by QA.
  settings.setMediaPlaybackRequiresUserGesture(false);
  web.setDownloadListener((url,ua,disposition,mime,length)->Diagnostics.hosted("blocked-navigation",url,"GET",true,0,null));
  web.setWebViewClient(new WebViewClient(){
   private boolean block(String url,boolean mainFrame){
    if(!mainFrame)return false;
    boolean allowed=HostedRoute.providerPage(url);
    Diagnostics.hosted(allowed?"navigation":"blocked-navigation",url,"GET",true,0,null);
    return !allowed;
   }
   @Override public boolean shouldOverrideUrlLoading(WebView v,String url){return block(url,true);}
   @Override public boolean shouldOverrideUrlLoading(WebView v,WebResourceRequest r){return block(r.getUrl().toString(),r.isForMainFrame());}
   @Override public WebResourceResponse shouldInterceptRequest(WebView v,WebResourceRequest r){
    String url=r.getUrl().toString();
    Diagnostics.hosted("request",url,r.getMethod(),r.isForMainFrame(),0,r.getRequestHeaders());
    Diagnostics.hostedMapping(video,selected,url,Build.VERSION.SDK_INT>=24&&r.isRedirect(),0);
    if(r.isForMainFrame()&&!HostedRoute.providerPage(url))return new WebResourceResponse("text/plain","UTF-8",new java.io.ByteArrayInputStream(new byte[0]));
    return null; // WebView handles ordinary authorized requests; no replay or proxy.
   }
   @Override public void onPageStarted(WebView v,String url,android.graphics.Bitmap icon){
    Diagnostics.hosted("page-start",url,"GET",true,0,null);
    if(!HostedRoute.providerPage(url)){v.stopLoading();pageFailed=true;status.setText(t("Navigation blocked","ניווט נחסם"));return;}
    status.setText(t("Hosted • Connecting…","נגן מקורי • מתחבר…"));
   }
   @Override public void onPageFinished(WebView v,String url){
    Diagnostics.hosted("page-finish",url,"GET",true,0,null);
    if(HostedRoute.providerPage(url)&&!pageFailed){status.setText(t("Hosted live","שידור חי מקורי"));sampleMedia();}
   }
   @Override public void onReceivedError(WebView v,WebResourceRequest req,WebResourceError err){
    Diagnostics.hosted("network-error",req.getUrl().toString(),req.getMethod(),req.isForMainFrame(),0,null);
    Diagnostics.hostedWebError(err.getErrorCode());
    if(req.isForMainFrame()){pageFailed=true;status.setText(t("Connection error • Retry","שגיאת חיבור • נסה שוב"));}
   }
   @Override public void onReceivedError(WebView v,int code,String desc,String url){
    if(Build.VERSION.SDK_INT<23){Diagnostics.hosted("network-error",url,"GET",true,0,null);Diagnostics.hostedWebError(code);pageFailed=true;status.setText(t("Connection error • Retry","שגיאת חיבור • נסה שוב"));}
   }
   @Override public void onReceivedHttpError(WebView v,WebResourceRequest req,WebResourceResponse response){
    Diagnostics.hosted("http-error",req.getUrl().toString(),req.getMethod(),req.isForMainFrame(),response.getStatusCode(),response.getResponseHeaders());
    Diagnostics.hostedMapping(video,selected,req.getUrl().toString(),Build.VERSION.SDK_INT>=24&&req.isRedirect(),response.getStatusCode());
    if(req.isForMainFrame()){pageFailed=true;status.setText(t("HTTP ","HTTP ")+response.getStatusCode());}
   }
   @Override public void onReceivedSslError(WebView v,SslErrorHandler handler,SslError error){
    Diagnostics.hosted("ssl-error",error.getUrl(),"GET",true,0,null);handler.cancel();pageFailed=true;status.setText(t("TLS error","שגיאת TLS"));
   }
   @Override public boolean onRenderProcessGone(WebView view,RenderProcessGoneDetail detail){
    Diagnostics.hosted("renderer-gone",page,"GET",true,0,null);pageFailed=true;status.setText(t("Renderer stopped • Back","הנגן נעצר • חזור"));closeWeb();return true;
   }
  });
  web.setWebChromeClient(new WebChromeClient(){
   @Override public void onShowCustomView(View view,CustomViewCallback callback){
    if(closed||custom!=null){callback.onCustomViewHidden();return;}custom=view;customCallback=callback;web.setVisibility(View.INVISIBLE);frame.addView(view,new FrameLayout.LayoutParams(-1,-1));full=true;layout();
   }
   @Override public void onHideCustomView(){hideCustom();}
   @Override public boolean onCreateWindow(WebView v,boolean dialog,boolean gesture,Message result){return false;}
   @Override public void onPermissionRequest(PermissionRequest request){request.deny();}
   @Override public void onGeolocationPermissionsShowPrompt(String origin,GeolocationPermissions.Callback cb){cb.invoke(origin,false,false);}
  });
  web.requestFocus();
 }
 private void open(boolean retry){if(web==null)return;pageFailed=false;seenMedia.clear();lastState="";Diagnostics.hosted(retry?"retry":"open",page,"GET",true,0,null);Diagnostics.hostedSelection(video,selected);web.loadUrl(page);}
 private boolean canScript(){return web!=null&&!closed&&HostedRoute.providerPage(web.getUrl())&&!pageFailed;}
 private final Set<String> seenMedia=new LinkedHashSet<>();private String lastState="";
 // Read accessible media elements and the browser's limited Resource Timing data.
 // No raw URI is persisted or exported. Cross-origin iframe contents are not accessed.
 private void sampleMedia(){
  if(!canScript())return;
  web.evaluateJavascript("(function(){try{var m=document.querySelector('video,audio');var a=[];try{a=performance.getEntriesByType('resource').slice(-18).map(function(e){return {u:String(e.name).slice(0,4096),s:Number(e.responseStatus)||0,d:Number(e.duration)||0,t:Number(e.transferSize)||0,b:Number(e.encodedBodySize)||0}})}catch(e){}return JSON.stringify({u:m?String(m.currentSrc||m.src||'').slice(0,4096):'',ready:m?m.readyState:0,error:m&&m.error?m.error.code:0,paused:!m||m.paused,seek:!!(m&&m.seekable&&m.seekable.length),present:!!m,resources:a})}catch(e){return '{}'}})()",this::acceptSample);
 }
 private void acceptSample(String result){
  if(closed||result==null||result.length()>100000)return;
  try{
   Object decoded=new JSONTokener(result).nextValue();if(!(decoded instanceof String))return;JSONObject data=new JSONObject((String)decoded);
   String u=data.optString("u");recordObserved("media-element",u,0,0,0,0);
   JSONArray a=data.optJSONArray("resources");if(a!=null)for(int i=0;i<Math.min(18,a.length());i++){JSONObject e=a.optJSONObject(i);if(e!=null)recordObserved("resource-timing",e.optString("u"),e.optInt("s"),e.optLong("d"),e.optLong("t"),e.optLong("b"));}
   int ready=data.optInt("ready"),error=data.optInt("error");boolean paused=data.optBoolean("paused",true),seek=data.optBoolean("seek"),present=data.optBoolean("present");
   String state=ready+"/"+error+"/"+paused+"/"+seek+"/"+present;
   if(!state.equals(lastState)){lastState=state;Diagnostics.hostedState(present?"sample":"empty",ready,error,paused,seek);}
   if(present&&!pageFailed)status.setText(error!=0?t("Hosted • Media error","נגן מקורי • שגיאה"):paused?t("Hosted • Paused","נגן מקורי • מושהה"):ready<3?t("Hosted • Buffering","נגן מקורי • טוען"):t("Hosted • Playing","נגן מקורי • מנגן"));
  }catch(Exception ignored){}
 }
 private void recordObserved(String kind,String address,int code,long duration,long transfer,long encoded){
  if(address==null||address.isEmpty()||address.length()>4096)return;
  String fingerprint=Diagnostics.hostedFingerprint(kind,address,code);if(seenMedia.size()<128&&seenMedia.add(fingerprint)){Diagnostics.hosted(kind,address,"GET",false,code,null);Diagnostics.hostedMapping(video,selected,address,false,code);if(kind.equals("resource-timing"))Diagnostics.hostedTiming(address,code,duration,transfer,encoded);}
 }
 private void toggle(){
  if(pageFailed){open(true);return;}if(!canScript()){Diagnostics.hostedState("key-unavailable",0,0,true,false);status.setText(t("Player not ready","הנגן אינו מוכן"));return;}
  web.evaluateJavascript("(function(){var m=document.querySelector('video,audio');if(!m)return 'missing';if(m.paused){try{var p=m.play();if(p&&p.catch)p.catch(function(){});return 'play'}catch(e){return 'missing'}}m.pause();return 'pause'})()",r->{
   if(closed)return;String result=unquote(r);Diagnostics.hostedState(result.equals("play")?"key-play":result.equals("pause")?"key-pause":"key-unavailable",0,0,result.equals("pause"),false);
   if(result.equals("missing"))sendPageKey(KeyEvent.KEYCODE_SPACE);sampleMedia();
  });
 }
 private void pauseMedia(){if(canScript())web.evaluateJavascript("(function(){document.querySelectorAll('video,audio').forEach(function(m){m.pause()})})()",null);}
 private void seek(int delta){seekAction(Integer.toString(delta),false);}
 private void digit(int digit){seekAction(Integer.toString(digit),true);}
 private void seekAction(String fixedNumber,boolean fraction){
  if(!canScript())return;String script="(function(){var m=document.querySelector('video,audio');if(!m)return 'missing';try{var s=m.seekable;if(!s||!s.length)return 'unavailable';var a=s.start(s.length-1),b=s.end(s.length-1);if(!isFinite(a)||!isFinite(b)||b-a<1)return 'unavailable';var p="+(fraction?"a+(b-a)*"+fixedNumber+"/10":"m.currentTime+("+fixedNumber+")")+";m.currentTime=Math.max(a,Math.min(b-.1,p));return 'seek'}catch(e){return 'unavailable'}})()";
  web.evaluateJavascript(script,r->{if(closed)return;String value=unquote(r);Diagnostics.hostedState(value.equals("seek")?"key-seek":"key-unavailable",0,0,false,value.equals("seek"));if(value.equals("missing")){sendPageKey(fraction?KeyEvent.KEYCODE_0+Integer.parseInt(fixedNumber):Integer.parseInt(fixedNumber)<0?KeyEvent.KEYCODE_DPAD_LEFT:KeyEvent.KEYCODE_DPAD_RIGHT);}else if(!value.equals("seek")){status.setText(t("Seeking unavailable","דילוג אינו זמין"));}sampleMedia();});
 }
 private static String unquote(String value){try{return new JSONTokener(value).nextValue().toString();}catch(Exception ignored){return "";}}
 private void sendPageKey(int k){
  if(web==null)return;long now=SystemClock.uptimeMillis();web.dispatchKeyEvent(new KeyEvent(now,now,KeyEvent.ACTION_DOWN,k,0));web.dispatchKeyEvent(new KeyEvent(now,now,KeyEvent.ACTION_UP,k,0));
 }
 private boolean mapped(int k){return k==KeyEvent.KEYCODE_DPAD_CENTER||k==KeyEvent.KEYCODE_ENTER||k==KeyEvent.KEYCODE_NUMPAD_ENTER||k==KeyEvent.KEYCODE_SPACE||k==KeyEvent.KEYCODE_DPAD_LEFT||k==KeyEvent.KEYCODE_DPAD_RIGHT||k==KeyEvent.KEYCODE_DPAD_UP||k==KeyEvent.KEYCODE_DPAD_DOWN||k==KeyEvent.KEYCODE_SOFT_LEFT||k==KeyEvent.KEYCODE_SOFT_RIGHT||k==KeyEvent.KEYCODE_F1||k==KeyEvent.KEYCODE_F2||k==KeyEvent.KEYCODE_MENU||(k>=KeyEvent.KEYCODE_0&&k<=KeyEvent.KEYCODE_9);}
 @Override public boolean dispatchKeyEvent(KeyEvent e){
  int k=e.getKeyCode();if(!mapped(k))return super.dispatchKeyEvent(e);
  if(e.getAction()==KeyEvent.ACTION_DOWN){if(e.getRepeatCount()>0)return true;cancelPress();pressed=k;device=e.getDeviceId();downTime=e.getDownTime();pressEpoch=epoch;if(k==KeyEvent.KEYCODE_DPAD_LEFT||k==KeyEvent.KEYCODE_DPAD_RIGHT)main.postDelayed(held,450);return true;}
  if(e.getAction()!=KeyEvent.ACTION_UP)return true;boolean same=validPress()&&k==pressed&&device==e.getDeviceId()&&downTime==e.getDownTime()&&!e.isCanceled();boolean wasHeld=seekHeld;cancelPress();if(!same)return true;
  if(k==KeyEvent.KEYCODE_SOFT_LEFT||k==KeyEvent.KEYCODE_F1||k==KeyEvent.KEYCODE_MENU)options();
  else if(k==KeyEvent.KEYCODE_SOFT_RIGHT||k==KeyEvent.KEYCODE_F2)back();
  else if(k==KeyEvent.KEYCODE_DPAD_UP&&video)fullscreen();
  else if(k==KeyEvent.KEYCODE_DPAD_DOWN&&video)rotate();
  else if(k==KeyEvent.KEYCODE_DPAD_LEFT||k==KeyEvent.KEYCODE_DPAD_RIGHT){if(!wasHeld)seek(k==KeyEvent.KEYCODE_DPAD_LEFT?-25:25);}
  else if(k>=KeyEvent.KEYCODE_0&&k<=KeyEvent.KEYCODE_9)digit(k-KeyEvent.KEYCODE_0);
  else if(k==KeyEvent.KEYCODE_DPAD_CENTER||k==KeyEvent.KEYCODE_ENTER||k==KeyEvent.KEYCODE_NUMPAD_ENTER||k==KeyEvent.KEYCODE_SPACE)toggle();
  return true;
 }
 private boolean validPress(){return visible&&!closed&&pressed>=0&&pressEpoch==epoch;}
 private void cancelPress(){main.removeCallbacks(held);pressed=-1;seekHeld=false;holdRepeats=0;}
 private void layout(){if(root==null)return;heading.setVisibility(full?View.GONE:View.VISIBLE);status.setVisibility(full?View.GONE:View.VISIBLE);if(full){getWindow().addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_FULLSCREEN|View.SYSTEM_UI_FLAG_HIDE_NAVIGATION|View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);}else{getWindow().clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);look.systemBars(this);}TclMenuBar.afterContent(this);}
 private void fullscreen(){if(!video)return;cancelPress();epoch++;if(custom!=null){hideCustom();}else{full=!full;layout();}Diagnostics.hostedState("fullscreen",0,0,false,false);}
 private void rotate(){if(!video)return;cancelPress();epoch++;setRequestedOrientation(getResources().getConfiguration().orientation==Configuration.ORIENTATION_LANDSCAPE?ActivityInfo.SCREEN_ORIENTATION_PORTRAIT:ActivityInfo.SCREEN_ORIENTATION_LANDSCAPE);Diagnostics.hostedState("rotation",0,0,false,false);}
 private void hideCustom(){if(custom==null)return;View view=custom;custom=null;frame.removeView(view);if(web!=null)web.setVisibility(View.VISIBLE);WebChromeClient.CustomViewCallback callback=customCallback;customCallback=null;if(callback!=null)callback.onCustomViewHidden();full=false;layout();}
 private void back(){if(custom!=null)hideCustom();else if(full){full=false;layout();}else finish();}
 @Override public void onBackPressed(){back();}
 private void options(){
  cancelPress();List<String> names=new ArrayList<>();List<Runnable> actions=new ArrayList<>();
  names.add(t("Play / Pause","נגן / השהה"));actions.add(this::toggle);
  if(video){names.add(t("Full screen","מסך מלא"));actions.add(this::fullscreen);names.add(t("Rotate","סובב"));actions.add(this::rotate);}
  names.add(t("Reload hosted player","טען נגן מחדש"));actions.add(()->open(true));
  names.add(t("Export diagnostics","יצוא דוח אבחון"));actions.add(()->{sampleMedia();if(!diagnosticPending)diagnosticPending=DiagnosticExport.request(this,he);});
  names.add(t("Stop and return","עצור וחזור"));actions.add(this::finish);
  AlertDialog d=new AlertDialog.Builder(this,look.dialogTheme()).setTitle(t("Hosted player options","אפשרויות נגן מקורי")).setItems(names.toArray(new String[0]),(dlg,which)->actions.get(which).run()).setNegativeButton(t("Back","חזור"),null).create();d.show();look.dialog(d);
 }
 @Override protected void onActivityResult(int request,int result,Intent data){super.onActivityResult(request,result,data);if(request==DiagnosticExport.REQUEST&&diagnosticPending){diagnosticPending=false;DiagnosticExport.result(this,result,data,he);}}
 @Override protected void onResume(){super.onResume();visible=true;if(web!=null)web.onResume();main.removeCallbacks(sample);main.post(sample);}
 @Override protected void onPause(){visible=false;cancelPress();main.removeCallbacks(sample);pauseMedia();if(web!=null)web.onPause();super.onPause();}
 @Override protected void onSaveInstanceState(Bundle out){out.putBoolean("full",full);super.onSaveInstanceState(out);}
 @Override public void onConfigurationChanged(Configuration config){super.onConfigurationChanged(config);cancelPress();epoch++;layout();}
 @Override public void onWindowFocusChanged(boolean focused){super.onWindowFocusChanged(focused);if(!focused)cancelPress();else if(root!=null)layout();}
 private void closeWeb(){if(web==null)return;WebView v=web;web=null;if(custom!=null)hideCustom();frame.removeView(v);v.stopLoading();v.destroy();}
 @Override protected void onDestroy(){closed=true;main.removeCallbacksAndMessages(null);closeWeb();selected=null;super.onDestroy();}
}
