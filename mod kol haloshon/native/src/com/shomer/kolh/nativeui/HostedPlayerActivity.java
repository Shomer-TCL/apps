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

/** Dedicated fallback player for the original provider's live page. No browser UI,
 * arbitrary URL entry, download interception, proxy, credential capture or JS bridge. */
public final class HostedPlayerActivity extends Activity {
 private final Handler main=new Handler(Looper.getMainLooper());
 private WebView web; private View custom; private WebChromeClient.CustomViewCallback customCallback;
 private FrameLayout frame; private LinearLayout root,bar; private TextView heading,status,recordedTimes;private View statusLine;
 private Look look; private String page; private boolean video,he,full,closed,visible,pageFailed;
 private String hostedMode="live",lastDiagnosticSample="";private Bundle nativeReturn;private int returnPosition,recordedDuration;private boolean returning;private boolean seekHeld;private int pressed=-1,device,epoch,pressEpoch;private long downTime;private int holdRepeats;
 private String t(String en,String heb){return he?heb:en;}
 private final Runnable sample=new Runnable(){public void run(){if(visible&&!closed){sampleMedia();main.postDelayed(this,3000);}}};
 private final Runnable held=new Runnable(){public void run(){
  if(!validPress()||(pressed!=KeyEvent.KEYCODE_DPAD_LEFT&&pressed!=KeyEvent.KEYCODE_DPAD_RIGHT))return;
  seekHeld=true;holdRepeats++;seek((pressed==KeyEvent.KEYCODE_DPAD_LEFT?-1:1)*Math.min(125,25+holdRepeats*10));main.postDelayed(this,350);
 }};
 @Override public void onCreate(Bundle saved){
  setTheme(Look.activityTheme(this));super.onCreate(saved);PlaybackDiagnostics.init(this);PlaybackDiagnostics.add("hosted player created");requestWindowFeature(Window.FEATURE_NO_TITLE);TclMenuBar.beforeContent(this);
  page=getIntent().getStringExtra("page");video=getIntent().getBooleanExtra("video",false);
  String mode=getIntent().getStringExtra("hostedMode");hostedMode=mode==null?"live":mode;
  if(!HostedRoute.initial(page,video,hostedMode)){finish();return;}
  if(!"live".equals(hostedMode)){
   try{
    Bundle selection=getIntent().getBundleExtra("nativeReturn");if(selection==null)throw new java.io.IOException();
    PlaybackService.Spec spec=PlaybackService.Spec.get(new Intent().putExtras(selection));
    boolean replay="replay".equals(hostedMode);returnPosition=Math.max(0,getIntent().getIntExtra("hostedPosition",0));
    if(!spec.recordedHostedEligible()||spec.publicNumericReplay!=replay||!HostedRoute.recorded(spec.key,returnPosition,replay).equals(page))throw new java.io.IOException();
    nativeReturn=new Bundle(selection);if(saved!=null){returnPosition=Math.max(0,saved.getInt("returnPosition",returnPosition));page=HostedRoute.recorded(spec.key,returnPosition,replay);}
   }catch(Exception e){finish();return;}
  }
  PlaybackDiagnostics.route("hosted selection mode="+hostedMode+" position_ms="+returnPosition);
  he=Boolean.TRUE.equals(new LegacyStore(this).app.UseHebrew());look=new Look(this);look.systemBars(this);
  getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);setVolumeControlStream(AudioManager.STREAM_MUSIC);
  // WebView/Chromium owns HTML media audio focus; do not compete with its focus
  // request. Stop the previous native session before opening the hosted player.
  PlaybackService.Snapshot ss=PlaybackService.snapshot;if(ss.id!=0)PlaybackService.command(ss.id,"stop",0);
  if(saved!=null)full=saved.getBoolean("full");
  root=look.vertical();heading=look.label(getIntent().getStringExtra("title"),15,look.text,true);heading.setSingleLine(true);heading.setEllipsize(android.text.TextUtils.TruncateAt.END);heading.setPadding(look.dp(5),0,look.dp(5),0);root.addView(heading,new LinearLayout.LayoutParams(-1,look.dp(26)));
  frame=new FrameLayout(this);frame.setBackgroundColor(Color.BLACK);root.addView(frame,new LinearLayout.LayoutParams(-1,0,1));
  status=look.label(t("Hosted • Connecting…","נגן מקורי • מתחבר…"),11,look.accent,true);status.setSingleLine(true);status.setEllipsize(android.text.TextUtils.TruncateAt.END);status.setPadding(look.dp(5),0,look.dp(5),0);
  if(nativeReturn!=null){LinearLayout line=look.horizontal();line.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);line.addView(status,new LinearLayout.LayoutParams(0,look.dp(18),1));recordedTimes=look.label(clock(returnPosition),11,look.text,false);recordedTimes.setSingleLine(true);recordedTimes.setPadding(0,0,look.dp(4),0);line.addView(recordedTimes,new LinearLayout.LayoutParams(-2,look.dp(18)));statusLine=line;}else statusLine=status;
  root.addView(statusLine,new LinearLayout.LayoutParams(-1,look.dp(18)));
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
  web.setDownloadListener((url,ua,disposition,mime,length)->{});
  web.setWebViewClient(new WebViewClient(){
   private boolean block(String url,boolean mainFrame){
    if(!mainFrame)return false;
    boolean allowed=HostedRoute.providerPage(url);

    return !allowed;
   }
   @Override public boolean shouldOverrideUrlLoading(WebView v,String url){return block(url,true);}
   @Override public boolean shouldOverrideUrlLoading(WebView v,WebResourceRequest r){return block(r.getUrl().toString(),r.isForMainFrame());}
   @Override public WebResourceResponse shouldInterceptRequest(WebView v,WebResourceRequest r){
    String url=r.getUrl().toString();
    if(r.isForMainFrame()&&!HostedRoute.providerPage(url))return new WebResourceResponse("text/plain","UTF-8",new java.io.ByteArrayInputStream(new byte[0]));
    return null; // WebView handles ordinary authorized requests; no replay or proxy.
   }
   @Override public void onPageStarted(WebView v,String url,android.graphics.Bitmap icon){
    PlaybackDiagnostics.add("hosted page start");if(!HostedRoute.providerPage(url)){PlaybackDiagnostics.add("hosted navigation blocked");v.stopLoading();pageFailed=true;status.setText(t("Navigation blocked","ניווט נחסם"));return;}
    status.setText(t("Hosted • Connecting…","נגן מקורי • מתחבר…"));
   }
   @Override public void onPageFinished(WebView v,String url){
    if(HostedRoute.providerPage(url)&&!pageFailed){PlaybackDiagnostics.add("hosted page finished");status.setText(nativeReturn==null?t("Hosted live","שידור חי מקורי"):t("Hosted recording","הקלטה בנגן מקורי"));sampleMedia();}
   }
   @Override public void onReceivedError(WebView v,WebResourceRequest req,WebResourceError err){
    if(req.isForMainFrame()){PlaybackDiagnostics.add("hosted connection error code="+err.getErrorCode());pageFailed=true;status.setText(t("Connection error • Retry","שגיאת חיבור • נסה שוב"));}
   }
   @Override public void onReceivedError(WebView v,int code,String desc,String url){
    if(Build.VERSION.SDK_INT<23){PlaybackDiagnostics.add("hosted connection error code="+code);pageFailed=true;status.setText(t("Connection error • Retry","שגיאת חיבור • נסה שוב"));}
   }
   @Override public void onReceivedHttpError(WebView v,WebResourceRequest req,WebResourceResponse response){
    if(req.isForMainFrame()){PlaybackDiagnostics.add("hosted HTTP status="+response.getStatusCode());pageFailed=true;status.setText(t("HTTP ","HTTP ")+response.getStatusCode());}
   }
   @Override public void onReceivedSslError(WebView v,SslErrorHandler handler,SslError error){
    PlaybackDiagnostics.add("hosted TLS error");handler.cancel();pageFailed=true;status.setText(t("TLS error","שגיאת TLS"));
   }
   @Override public boolean onRenderProcessGone(WebView view,RenderProcessGoneDetail detail){
    PlaybackDiagnostics.add("hosted renderer stopped");pageFailed=true;status.setText(t("Renderer stopped • Back","הנגן נעצר • חזור"));closeWeb();return true;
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
 private void open(boolean retry){if(web==null)return;PlaybackDiagnostics.add("hosted open retry="+retry);pageFailed=false;
  if(retry&&nativeReturn!=null)try{page=HostedRoute.recorded(nativeReturn.getString("key"),returnPosition,"replay".equals(hostedMode));}catch(Exception e){return;}
  web.loadUrl(page);
 }
 private boolean canScript(){return web!=null&&!closed&&HostedRoute.providerPage(web.getUrl())&&!pageFailed;}
 private void sampleMedia(){
  if(!canScript())return;
  web.evaluateJavascript("(function(){try{var m=document.querySelector('video,audio');return JSON.stringify({ready:m?m.readyState:0,error:m&&m.error?m.error.code:0,paused:!m||m.paused,present:!!m,pos:m&&isFinite(m.currentTime)?Math.floor(m.currentTime*1000):-1,duration:m&&isFinite(m.duration)?Math.floor(m.duration*1000):0})}catch(e){return '{}'}})()",this::acceptSample);
 }
 private void acceptSample(String result){
  if(closed||result==null||result.length()>512)return;
  try{Object decoded=new JSONTokener(result).nextValue();if(!(decoded instanceof String))return;JSONObject data=new JSONObject((String)decoded);
   int ready=data.optInt("ready"),error=data.optInt("error");boolean paused=data.optBoolean("paused",true),present=data.optBoolean("present");
   long pos=data.optLong("pos",-1),duration=data.optLong("duration",0);
   if(nativeReturn!=null&&present&&ready>=1&&pos>=0&&pos<=Integer.MAX_VALUE){returnPosition=(int)pos;recordedDuration=duration>0?(int)Math.min(Integer.MAX_VALUE,duration):0;if(recordedTimes!=null)recordedTimes.setText(clock(returnPosition)+(recordedDuration>0?" / "+clock(recordedDuration):""));}
   String diagnostic="hosted media present="+present+" ready="+Math.max(0,Math.min(4,ready))+" error="+Math.max(0,Math.min(4,error))+" paused="+paused;if(!diagnostic.equals(lastDiagnosticSample)){lastDiagnosticSample=diagnostic;PlaybackDiagnostics.add(diagnostic+(nativeReturn==null?"":" pos_ms="+returnPosition+" duration_ms="+recordedDuration));}
   if(present&&!pageFailed)status.setText(error!=0?t("Hosted • Media error","נגן מקורי • שגיאה"):paused?t("Hosted • Paused","נגן מקורי • מושהה"):ready<3?t("Hosted • Buffering","נגן מקורי • טוען"):t("Hosted • Playing","נגן מקורי • מנגן"));
  }catch(Exception ignored){}
 }
 private void toggle(){PlaybackDiagnostics.add("hosted command=toggle");
  if(pageFailed){open(true);return;}if(!canScript()){status.setText(t("Player not ready","הנגן אינו מוכן"));return;}
  web.evaluateJavascript("(function(){var m=document.querySelector('video,audio');if(!m)return 'missing';if(m.paused){try{var p=m.play();if(p&&p.catch)p.catch(function(){});return 'play'}catch(e){return 'missing'}}m.pause();return 'pause'})()",r->{
   if(closed)return;String result=unquote(r);
   if(result.equals("missing"))sendPageKey(KeyEvent.KEYCODE_SPACE);sampleMedia();
  });
 }
 private void pauseMedia(){if(canScript())web.evaluateJavascript("(function(){document.querySelectorAll('video,audio').forEach(function(m){m.pause()})})()",null);}
 private void seek(int delta){seekAction(Integer.toString(delta),false);}
 private void digit(int digit){seekAction(Integer.toString(digit),true);}
 private void seekAction(String fixedNumber,boolean fraction){PlaybackDiagnostics.add("hosted command=seek");
  if(!canScript())return;String script="(function(){var m=document.querySelector('video,audio');if(!m)return 'missing';try{var s=m.seekable;if(!s||!s.length)return 'unavailable';var a=s.start(s.length-1),b=s.end(s.length-1);if(!isFinite(a)||!isFinite(b)||b-a<1)return 'unavailable';var p="+(fraction?"a+(b-a)*"+fixedNumber+"/10":"m.currentTime+("+fixedNumber+")")+";m.currentTime=Math.max(a,Math.min(b-.1,p));return 'seek'}catch(e){return 'unavailable'}})()";
  web.evaluateJavascript(script,r->{if(closed)return;String value=unquote(r);if(value.equals("missing")){sendPageKey(fraction?KeyEvent.KEYCODE_0+Integer.parseInt(fixedNumber):Integer.parseInt(fixedNumber)<0?KeyEvent.KEYCODE_DPAD_LEFT:KeyEvent.KEYCODE_DPAD_RIGHT);}else if(!value.equals("seek")){status.setText(t("Seeking unavailable","דילוג אינו זמין"));}sampleMedia();});
 }
 private String clock(int ms){long v=Math.max(0,ms)/1000;return v>=3600?String.format(Locale.ROOT,"%d:%02d:%02d",v/3600,v/60%60,v%60):String.format(Locale.ROOT,"%02d:%02d",v/60,v%60);}
 private void recordedSeekDialog(){
  EditText field=new EditText(this);field.setSingleLine(true);field.setHint("mm:ss");
  new AlertDialog.Builder(this,look.dialogTheme()).setTitle(t("Go to time (hh:mm:ss)","דלג לזמן")).setView(field).setNegativeButton(t("Cancel","בטל"),null).setPositiveButton(t("Go","עבור"),(d,w)->{
   try{String[] parts=field.getText().toString().trim().split(":");long secs=0;for(String part:parts){int n=Integer.parseInt(part);if(n<0||n>99999)throw new NumberFormatException();secs=secs*60+n;}if(secs>Integer.MAX_VALUE/1000)throw new NumberFormatException();seekRecorded((int)secs);}catch(Exception e){Toast.makeText(this,t("Invalid time","זמן שגוי"),Toast.LENGTH_SHORT).show();}
  }).show();
 }
 private void seekRecorded(int seconds){
  if(nativeReturn==null||!canScript())return;PlaybackDiagnostics.add("hosted recorded command=seek");
  web.evaluateJavascript("(function(){var m=document.querySelector('video,audio');if(!m||!m.seekable)return 'unavailable';try{var v="+seconds+",s=m.seekable;for(var i=0;i<s.length;i++){if(v>=s.start(i)&&v<=s.end(i)){m.currentTime=Math.min(v,Math.max(s.start(i),s.end(i)-.1));return 'seek'}}return 'unavailable'}catch(e){return 'unavailable'}})()",r->{if(!closed&&!unquote(r).equals("seek"))status.setText(t("Seeking unavailable","דילוג אינו זמין"));sampleMedia();});
 }
 private void returnNative(){
  if(nativeReturn==null||returning||closed)return;returning=true;
  Runnable finishReturn=()->{if(!returning||closed)return;returning=false;try{
   Intent next=new Intent(this,PlayerActivity.class).putExtras(nativeReturn).putExtra("hostedResumePosition",returnPosition);
   PlaybackDiagnostics.route("return native position_ms="+returnPosition+" result=attempt");startActivity(next);PlaybackDiagnostics.route("return native result=opened");finish();
  }catch(RuntimeException e){PlaybackDiagnostics.route("return native result=failed");Toast.makeText(this,t("Player unavailable","הנגן אינו זמין"),Toast.LENGTH_SHORT).show();}};
  main.postDelayed(finishReturn,900);
  if(canScript())web.evaluateJavascript("(function(){var m=document.querySelector('video,audio');return m&&m.readyState>=1&&isFinite(m.currentTime)?Math.floor(m.currentTime*1000):-1})()",r->{if(!returning||closed)return;try{long pos=Long.parseLong(unquote(r));if(pos>=0&&pos<=Integer.MAX_VALUE)returnPosition=(int)pos;}catch(Exception ignored){}main.removeCallbacks(finishReturn);finishReturn.run();});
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
 private void layout(){if(root==null||statusLine==null)return;heading.setVisibility(full?View.GONE:View.VISIBLE);statusLine.setVisibility(full?View.GONE:View.VISIBLE);if(full){getWindow().addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_FULLSCREEN|View.SYSTEM_UI_FLAG_HIDE_NAVIGATION|View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);}else{getWindow().clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);look.systemBars(this);}TclMenuBar.afterContent(this);}
 private void fullscreen(){if(!video)return;cancelPress();epoch++;if(custom!=null){hideCustom();}else{full=!full;layout();}}
 private void rotate(){if(!video)return;cancelPress();epoch++;setRequestedOrientation(getResources().getConfiguration().orientation==Configuration.ORIENTATION_LANDSCAPE?ActivityInfo.SCREEN_ORIENTATION_PORTRAIT:ActivityInfo.SCREEN_ORIENTATION_LANDSCAPE);}
 private void hideCustom(){if(custom==null)return;View view=custom;custom=null;frame.removeView(view);if(web!=null)web.setVisibility(View.VISIBLE);WebChromeClient.CustomViewCallback callback=customCallback;customCallback=null;if(callback!=null)callback.onCustomViewHidden();full=false;layout();}
 private void back(){if(custom!=null)hideCustom();else if(full){full=false;layout();}else finish();}
 @Override public void onBackPressed(){back();}
 private void options(){
  cancelPress();List<String> names=new ArrayList<>();List<Runnable> actions=new ArrayList<>();
  names.add(t("Play / Pause","נגן / השהה"));actions.add(this::toggle);
  if(nativeReturn!=null){names.add(t("Return to native player","חזור לנגן מקומי"));actions.add(this::returnNative);names.add(t("Go to time","דלג לזמן"));actions.add(this::recordedSeekDialog);names.add(t("Start over","התחל מחדש"));actions.add(()->seekRecorded(0));}
  if(video){names.add(t("Full screen","מסך מלא"));actions.add(this::fullscreen);names.add(t("Rotate","סובב"));actions.add(this::rotate);}
  names.add(t("Export diagnostics","ייצוא אבחון"));actions.add(this::exportDiagnostics);
  names.add(t("Reload hosted player","טען נגן מחדש"));actions.add(()->open(true));
  names.add(t("Stop and return","עצור וחזור"));actions.add(this::finish);
  AlertDialog d=new AlertDialog.Builder(this,look.dialogTheme()).setTitle(t("Hosted player options","אפשרויות נגן מקורי")).setItems(names.toArray(new String[0]),(dlg,which)->actions.get(which).run()).setNegativeButton(t("Back","חזור"),null).create();d.show();look.dialog(d);
 }
 private void exportDiagnostics(){
  if(Build.VERSION.SDK_INT>=23&&checkSelfPermission(android.Manifest.permission.WRITE_EXTERNAL_STORAGE)!=android.content.pm.PackageManager.PERMISSION_GRANTED){requestPermissions(new String[]{android.Manifest.permission.WRITE_EXTERNAL_STORAGE},782);return;}
  String report=PlaybackDiagnostics.report();PlaybackDiagnostics.checkpoint();
  new Thread(()->{try{
   java.io.File dir=Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);if(!dir.isDirectory()&&!dir.mkdirs())throw new java.io.IOException("directory");
   java.io.File file=new java.io.File(dir,"Kol-Haloshon-hosted-0.1.7-"+System.currentTimeMillis()+".txt");
   try(java.io.FileOutputStream out=new java.io.FileOutputStream(file)){out.write(report.getBytes("UTF-8"));}
   android.media.MediaScannerConnection.scanFile(this,new String[]{file.getAbsolutePath()},new String[]{"text/plain"},null);
   main.post(()->{if(!closed)Toast.makeText(this,t("Saved to Downloads","נשמר בהורדות"),Toast.LENGTH_SHORT).show();});
  }catch(Exception e){main.post(()->{if(!closed)Toast.makeText(this,t("Could not export report","לא ניתן לייצא"),Toast.LENGTH_SHORT).show();});}},"KolHostedExport").start();
 }
 @Override public void onRequestPermissionsResult(int request,String[] permissions,int[] grants){super.onRequestPermissionsResult(request,permissions,grants);if(request==782&&grants.length>0&&grants[0]==android.content.pm.PackageManager.PERMISSION_GRANTED)exportDiagnostics();}
 @Override protected void onResume(){super.onResume();PlaybackDiagnostics.add("hosted resumed");visible=true;if(web!=null)web.onResume();main.removeCallbacks(sample);main.post(sample);}
 @Override protected void onPause(){PlaybackDiagnostics.add("hosted paused");PlaybackDiagnostics.checkpoint();visible=false;cancelPress();main.removeCallbacks(sample);pauseMedia();if(web!=null)web.onPause();super.onPause();}
 @Override protected void onSaveInstanceState(Bundle out){out.putBoolean("full",full);out.putInt("returnPosition",returnPosition);super.onSaveInstanceState(out);}
 @Override public void onConfigurationChanged(Configuration config){super.onConfigurationChanged(config);cancelPress();epoch++;layout();}
 @Override public void onWindowFocusChanged(boolean focused){super.onWindowFocusChanged(focused);if(!focused)cancelPress();else if(root!=null)layout();}
 private void closeWeb(){if(web==null)return;WebView v=web;web=null;if(custom!=null)hideCustom();frame.removeView(v);v.stopLoading();v.destroy();}
 @Override protected void onDestroy(){PlaybackDiagnostics.add("hosted destroyed");closed=true;main.removeCallbacksAndMessages(null);closeWeb();super.onDestroy();}
}
