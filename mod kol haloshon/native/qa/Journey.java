package com.shomer.kolh.nativeqa;
import android.app.*;
import android.content.*;
import android.content.res.Configuration;
import android.os.*;
import android.view.*;
import android.widget.*;
import android.net.Uri;
import java.io.*;
import java.lang.reflect.*;
import java.util.*;
import java.util.concurrent.atomic.AtomicReference;

public final class Journey extends Instrumentation {
 final String PKG="com.shomer.kolh.debug";Bundle args;Context target;int checks;
 @Override public void onCreate(Bundle args){super.onCreate(args);this.args=args;start();}
 @Override public void onStart(){
  Bundle out=new Bundle();try{target=getTargetContext();if("seed".equals(args.getString("mode")))seed();else if("resume".equals(args.getString("mode")))resume();else journey();
   out.putString("stream","\nPASS "+checks+" native synthetic checks\n");finish(Activity.RESULT_OK,out);
  }catch(Throwable e){out.putString("stream","\nFAIL: "+android.util.Log.getStackTraceString(e)+"\n");finish(Activity.RESULT_CANCELED,out);}
 }
 void check(boolean ok,String label){checks++;if(!ok)throw new AssertionError(label);}
 Class<?> type(String name)throws Exception{return Class.forName(name,true,target.getClassLoader());}
 Object object(String name)throws Exception{return type(name).getConstructor().newInstance();}
 void put(Object o,String field,Object value)throws Exception{o.getClass().getField(field).set(o,value);}
 void save(String name,Object value)throws Exception{File f=target.getDatabasePath(name);f.getParentFile().mkdirs();try(ObjectOutputStream o=new ObjectOutputStream(new FileOutputStream(f))){o.writeObject(value);}}
 void seed()throws Exception{
  Object folder=object("com.khl.kiosk.FolderData");put(folder,"TreeID",1);put(folder,"Path","qa/legacy");put(folder,"PathDesc","Legacy folder");put(folder,"PromptDesc","Legacy folder");put(folder,"PromptDescEnglish","Legacy folder");put(folder,"Prompt","Legacy folder");put(folder,"TreeEdge",true);put(folder,"Video",false);put(folder,"Audio",true);
  Object b=type("com.khl.kiosk.BookmarkItem").getConstructor(type("com.khl.kiosk.FolderData"),type("com.khl.kiosk.FileData")).newInstance(folder,null);Hashtable<String,Object> bookmarks=new Hashtable<>();bookmarks.put("qa/legacy",b);save("bookmarks.xml",bookmarks);
  Object r=object("com.khl.kiosk.RecentFileItem");put(r,"Position",18000);put(r,"DisplayName","Audio QA, Synthetic audio");put(r,"LastSaved",new Date());Hashtable<String,Object> recent=new Hashtable<>();recent.put("Synthetic audio.mp3",r);save("recent_files.xml",recent);
  // Old-version app-owned DownloadManager record, prevented from all external network by CI guest fence.
  DownloadManager manager=(DownloadManager)target.getSystemService(Context.DOWNLOAD_SERVICE);
  long queue=manager.enqueue(new DownloadManager.Request(Uri.parse("http://api.kolhalashon.com/Downloads/DownloadByFileID.aspx?FileID=synthetic-test-never-fetched"))
    .setTitle("Legacy queue fixture").setDestinationInExternalPublicDir(Environment.DIRECTORY_MUSIC,"KolHalashon.debug/Legacy Queue/Fixture.mp3").setAllowedOverRoaming(false));
  check(queue>0,"old app-owned queue row");check(target.getDatabasePath("bookmarks.xml").isFile(),"legacy bookmark fixture");check(target.getDatabasePath("recent_files.xml").isFile(),"legacy resume fixture");
 }
 Activity home,player;
 void journey()throws Exception{
  target.getSharedPreferences("KhlPrefsFile",0).edit().putString("language","E").commit();
  Intent i=new Intent().setClassName(PKG,"com.shomer.kolh.nativeui.HomeActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);home=startActivitySync(i);waitIdle();
  awaitDialogTitle("Player controls");key(KeyEvent.KEYCODE_DPAD_CENTER);sleep(300);if(currentDialogTitle("Player controls"))key(KeyEvent.KEYCODE_BACK);check(!currentDialogTitle("Player controls"),"first app opening player guide dismisses");verifyVendorMenuBarGuard(home);check(target.getSharedPreferences("ShomerNative",0).getBoolean("playerGuide257",false),"one-time guide saved");
  injectProvider(home);
  checkCatalogFallback(home);checkWireBody();checkDownloadValidation();checkQueryCache();
  expectText(home,"Browse archive");check(adapterTitle(home,"Search")&&adapterTitle(home,"Live shiurim")&&adapterTitle(home,"Bookmarks")&&adapterTitle(home,"Downloads"),"home native entry points");
  key(KeyEvent.KEYCODE_F1);choose(home,"Theme");choose(home,"Shomer Dark");check(pageColor(home)==0xff0b0e13,"dark Shomer palette");choose(home,"Theme");choose(home,"Shomer Light");check(pageColor(home)==0xffe2ecf7,"light Shomer palette");key(KeyEvent.KEYCODE_BACK);
  choose(home,"Browse archive");awaitText(home,"Synthetic folder");choose(home,"Synthetic folder");awaitText(home,"Synthetic lecture");choose(home,"Synthetic lecture");expectText(home,"Play audio");check(adapterTitle(home,"Download audio")&&adapterTitle(home,"Play video")&&adapterTitle(home,"Download video"),"all media actions available");choose(home,"Save bookmark");sleep(700);
  key(KeyEvent.KEYCODE_BACK);key(KeyEvent.KEYCODE_BACK);key(KeyEvent.KEYCODE_BACK);expectText(home,"Browse archive");
  choose(home,"Bookmarks");awaitText(home,"Legacy folder");check(textExists(home,"Synthetic lecture")||adapterTitle(home,"Synthetic lecture"),"saved legacy and new bookmarks");key(KeyEvent.KEYCODE_BACK);
  choose(home,"Search");choose(home,"Content languages");expectText(home,"English");key(KeyEvent.KEYCODE_BACK);choose(home,"Topic search");choose(home,"Search text");awaitDialogTitle("Topic search");sendStringSync("sample");sleep(300);pressDialogButton("OK");choose(home,"Search");awaitText(home,"Synthetic lecture");awaitText(home,"Synthetic audio-only folder");
  key(KeyEvent.KEYCODE_F1);choose(home,"Video only");awaitText(home,"Synthetic lecture");check(!adapterTitle(home,"Synthetic audio-only folder"),"video-only excludes hydrated audio folder");
  key(KeyEvent.KEYCODE_F1);choose(home,"Show audio & video");awaitText(home,"Synthetic audio-only folder");key(KeyEvent.KEYCODE_BACK);key(KeyEvent.KEYCODE_BACK);
  choose(home,"Daf HaYomi");awaitText(home,"Daily feed unavailable");awaitText(home,"Synthetic lecture");key(KeyEvent.KEYCODE_BACK);key(KeyEvent.KEYCODE_BACK);
  choose(home,"Live shiurim");check(!adapterTitle(home,"Audio source")&&adapterTitle(home,"Live connection"),"retired audio source absent, both transports retained");choose(home,"Mode");check(!adapterTitle(home,"Live connection")&&!adapterTitle(home,"Audio source"),"current audio replay mode retained");choose(home,"Select shiur");awaitText(home,"Synthetic audio replay");key(KeyEvent.KEYCODE_BACK);choose(home,"Mode");choose(home,"Select shiur");awaitText(home,"Synthetic locked");choose(home,"Synthetic locked");awaitDialogTitle("Enter access code");for(int back=0;back<3&&currentDialogTitle("Enter access code");back++)key(KeyEvent.KEYCODE_BACK);check(!currentDialogTitle("Enter access code"),"protected dialog dismissed without code");key(KeyEvent.KEYCODE_BACK);
  // Real home-to-hosted launch; provider network remains fenced. Local fixture uses WebView's
  // actual HTML media implementation, no external content or credentials.
  checkHosted(false);
  choose(home,"Format");checkHosted(true);choose(home,"Format");
  choose(home,"Live connection");check(adapterTitle(home,"Live connection"),"HTTP fallback remains selectable");
  choose(home,"Select shiur");awaitText(home,"Synthetic audio alias");ActivityMonitor am=addMonitor("com.shomer.kolh.nativeui.PlayerActivity",null,false);
  choose(home,"Synthetic audio alias");player=waitForMonitorWithTimeout(am,10000);check(player!=null,"current audio alias selected through native menu");
  long audioDeadline=SystemClock.uptimeMillis()+5000;while(server()==null&&SystemClock.uptimeMillis()<audioDeadline)sleep(100);check(server()!=null,"fenced audio service started");sleep(400);
  Object audioService=server();Field audioSpec=audioService.getClass().getDeclaredField("spec");audioSpec.setAccessible(true);Object audio=audioSpec.get(audioService);check(audio!=null,"current audio selection has session spec");
  Method audioDiag=audioService.getClass().getDeclaredMethod("diagnosticReason",audio.getClass(),String.class,String.class,String.class);audioDiag.setAccessible(true);
  String audioValue=(String)audioDiag.invoke(null,audio,"io","prepare callback","MediaPlayer 1/-1004");check(audioValue.equals("io|HTTP / alias / prepare callback / MediaPlayer 1/-1004"),"audio diagnostic shares redacted failure detail");
  fakeFailure(audioValue);awaitText(player,"Connection error");Method audioDetails=player.getClass().getDeclaredMethod("errorDetails",String.class);audioDetails.setAccessible(true);String audioDisplayed=(String)audioDetails.invoke(player,audioValue);check(audioDisplayed.contains("MediaPlayer 1/-1004")&&!audioDisplayed.contains("~khl4321"),"audio Details exposes code but not ID");
  key(KeyEvent.KEYCODE_BACK);key(KeyEvent.KEYCODE_BACK);
  choose(home,"Format");choose(home,"Select shiur");awaitText(home,"Synthetic video alias");ActivityMonitor lm=addMonitor("com.shomer.kolh.nativeui.PlayerActivity",null,false);
  choose(home,"Synthetic video alias");player=waitForMonitorWithTimeout(lm,10000);check(player!=null,"live video alias selected through native menu");
  long liveDeadline=SystemClock.uptimeMillis()+5000;while(server()==null&&SystemClock.uptimeMillis()<liveDeadline)sleep(100);check(server()!=null,"fenced live service started");sleep(400);
  Object liveService=server();Field liveSpec=liveService.getClass().getDeclaredField("spec");liveSpec.setAccessible(true);
  Object selected=liveSpec.get(liveService);check(selected!=null,"live selection has session spec");
  Method diagnostic=liveService.getClass().getDeclaredMethod("diagnosticReason",selected.getClass(),String.class,String.class,String.class);diagnostic.setAccessible(true);
  String diagnosticValue=(String)diagnostic.invoke(null,selected,"io","prepare callback","MediaPlayer 1/-1004");
  check(diagnosticValue.equals("io|HTTP / alias / prepare callback / MediaPlayer 1/-1004"),"live diagnostic redacts alias value and identifies native error");
  fakeFailure(diagnosticValue);awaitText(player,"Connection error");Method details=player.getClass().getDeclaredMethod("errorDetails",String.class);details.setAccessible(true);String displayed=(String)details.invoke(player,diagnosticValue);check(displayed.contains("Connection error")&&displayed.contains("MediaPlayer 1/-1004")&&!displayed.contains("~khl1234"),"visible Details text contains classified redacted native failure");key(KeyEvent.KEYCODE_BACK);
  key(KeyEvent.KEYCODE_BACK);key(KeyEvent.KEYCODE_BACK);
  checkDiagnosticExport();
  choose(home,"Downloads");awaitText(home,"Download status");choose(home,"Download status");awaitText(home,"Legacy queue fixture");key(KeyEvent.KEYCODE_BACK);awaitText(home,"Audio QA");
  choose(home,"Audio QA");awaitText(home,"Synthetic audio.mp3");
  ActivityMonitor monitor=addMonitor("com.shomer.kolh.nativeui.PlayerActivity",null,false);
  choose(home,"Synthetic audio.mp3");player=waitForMonitorWithTimeout(monitor,10000);check(player!=null,"audio launched");awaitText(player,"Playing");check(snapshotPosition()>=16000,"legacy resume position imported");
  key(KeyEvent.KEYCODE_DPAD_CENTER);awaitText(player,"Paused");int before=snapshotPosition();key(KeyEvent.KEYCODE_DPAD_RIGHT);sleep(800);int after=snapshotPosition();check(after>=before+18000,"physical +25 seconds seek");
  key(KeyEvent.KEYCODE_DPAD_LEFT);sleep(800);check(snapshotPosition()<after-18000,"physical -25 seconds seek");heldSeek(KeyEvent.KEYCODE_DPAD_RIGHT,1100,false);heldSeek(KeyEvent.KEYCODE_DPAD_LEFT,800,true);heldSeek(KeyEvent.KEYCODE_DPAD_LEFT,850,false);touchSeek(.45f);key(KeyEvent.KEYCODE_DPAD_RIGHT);sleep(600);key(KeyEvent.KEYCODE_F2);sleep(800);awaitText(home,"Synthetic audio.mp3");
  ActivityMonitor again=addMonitor("com.shomer.kolh.nativeui.PlayerActivity",null,false);choose(home,"Synthetic audio.mp3");player=waitForMonitorWithTimeout(again,10000);check(player!=null,"audio reopened");awaitText(player,"Playing");check(snapshotPosition()>=35000,"newly saved position resumed");
  long audioSession=sessionId();dispatchNotificationAction("stop",audioSession-1);awaitText(player,"Playing");check(sessionId()==audioSession,"stale notification cannot stop selected media");
  fakeCallState(android.telephony.TelephonyManager.CALL_STATE_RINGING);awaitText(player,"Paused");int ringPosition=snapshotPosition();
  fakeCallState(android.telephony.TelephonyManager.CALL_STATE_RINGING);fakeCallState(android.telephony.TelephonyManager.CALL_STATE_IDLE);awaitText(player,"Playing");check(snapshotPosition()>=ringPosition-1500,"ignored/duplicate ringing resumes existing audio");
  fakeCallState(android.telephony.TelephonyManager.CALL_STATE_RINGING);awaitText(player,"Paused");fakeCallState(android.telephony.TelephonyManager.CALL_STATE_OFFHOOK);fakeCallState(android.telephony.TelephonyManager.CALL_STATE_IDLE);sleep(500);awaitText(player,"Paused");
  key(KeyEvent.KEYCODE_DPAD_CENTER);awaitText(player,"Playing");check(sessionId()==audioSession,"call pause preserves session and explicit user restart");
  int beforeFailure=snapshotPosition();fakeFailure("timeout");awaitText(player,"Timed out");
  target.stopService(new Intent().setClassName(PKG,"com.shomer.kolh.nativeui.PlaybackService"));
  long until=SystemClock.uptimeMillis()+4000;while(server()!=null&&SystemClock.uptimeMillis()<until)sleep(100);check(server()==null,"terminal service can disappear while retry remains visible");
  key(KeyEvent.KEYCODE_DPAD_CENTER);awaitText(player,"Playing");check(sessionId()!=audioSession&&snapshotPosition()>=beforeFailure-3000,"explicit retry restarts authorized media after service removal, preserving progress");
  key(KeyEvent.KEYCODE_BACK);sleep(400);key(KeyEvent.KEYCODE_BACK);awaitText(home,"Video QA");
  choose(home,"Video QA");awaitText(home,"Synthetic video.mp4");ActivityMonitor vm=addMonitor("com.shomer.kolh.nativeui.PlayerActivity",null,false);choose(home,"Synthetic video.mp4");player=waitForMonitorWithTimeout(vm,10000);check(player!=null,"video launched");verifyVendorMenuBarGuard(player);verifyPlaybackTimeouts();awaitText(player,"Playing");check(textExists(player,"Options")&&textExists(player,"Back"),"video softkeys visible");check(pageColor(player)==0xffe2ecf7,"light video title background");assertPlayerLayout();
  key(KeyEvent.KEYCODE_DPAD_RIGHT);long seekDeadline=SystemClock.uptimeMillis()+5000;while(snapshotPosition()<20000&&SystemClock.uptimeMillis()<seekDeadline)sleep(180);int videoPos=snapshotPosition();check(videoPos>=20000,"video direct seek at "+videoPos);
  Object surface=playerSurface(),media=decoder();long session=sessionId();key(KeyEvent.KEYCODE_DPAD_UP);sleep(700);check(!textExists(player,"Synthetic video"),"up hides title");assertPlayerLayout();check(playerSurface()==surface&&decoder()==media&&sessionId()==session&&snapshotPosition()>=videoPos-2000,"fullscreen keeps video surface decoder timeline");
  heldSeek(KeyEvent.KEYCODE_DPAD_RIGHT,900,false);key(KeyEvent.KEYCODE_DPAD_UP);awaitText(player,"Synthetic video");sameVideo(surface,media,session,videoPos,true);
  key(KeyEvent.KEYCODE_DPAD_CENTER);awaitText(player,"Paused");int paused=snapshotPosition();
  key(KeyEvent.KEYCODE_DPAD_DOWN);sleep(1500);check(player.getRequestedOrientation()==android.content.pm.ActivityInfo.SCREEN_ORIENTATION_LANDSCAPE,"down rotates video");sameVideo(surface,media,session,paused,false);assertPlayerLayout();
  heldSeek(KeyEvent.KEYCODE_DPAD_LEFT,850,false);heldSeek(KeyEvent.KEYCODE_DPAD_RIGHT,850,true);
  int held=snapshotPosition();key(KeyEvent.KEYCODE_DPAD_UP);sleep(500);assertPlayerLayout();check(playerSurface()==surface&&decoder()==media&&sessionId()==session&&Math.abs(snapshotPosition()-held)<3000,"paused landscape fullscreen keeps timeline");
  key(KeyEvent.KEYCODE_DPAD_UP);awaitText(player,"Paused");key(KeyEvent.KEYCODE_DPAD_DOWN);sleep(1200);check(player.getRequestedOrientation()==android.content.pm.ActivityInfo.SCREEN_ORIENTATION_PORTRAIT,"down restores orientation");sameVideo(surface,media,session,held,false);assertPlayerLayout();
  key(KeyEvent.KEYCODE_DPAD_CENTER);awaitText(player,"Playing");int playing=snapshotPosition();sleep(1300);check(snapshotPosition()>playing,"video continues along same timeline");
  int duration=snapshotInt("duration");check(duration>10000,"synthetic clip length");serviceCommand("seek",duration-1500);awaitText(player,"Finished");
  check(!snapshotSeekable(),"completed decoder cannot seek");key(KeyEvent.KEYCODE_DPAD_CENTER);awaitText(player,"Playing");check(snapshotPosition()<10000,"immediate replay after completion starts at zero, not stale progress");
  key(KeyEvent.KEYCODE_BACK);sleep(400);
 }
 void checkHosted(boolean video)throws Exception{
  choose(home,"Select shiur");String title=video?"Synthetic video alias":"Synthetic audio alias";awaitText(home,title);
  ActivityMonitor monitor=addMonitor("com.shomer.kolh.nativeui.HostedPlayerActivity",null,false);
  choose(home,title);Activity h=waitForMonitorWithTimeout(monitor,10000);check(h!=null,"default hosted live selection "+title);
  String address=h.getIntent().getStringExtra("page");check(address!=null&&address.startsWith("http://api.kolhalashon.com/New/Media/PhoneAppPlayer.aspx?FileID=")&&address.endsWith((video?"&FileType=Video":"")+"&Live=true"),"exact original hosted page selection");
  check(textExists(h,"Options")&&textExists(h,"Play/Pause")&&textExists(h,"Back"),"hosted keypad footer");
  Field w=h.getClass().getDeclaredField("web");w.setAccessible(true);android.webkit.WebView web=(android.webkit.WebView)w.get(h);check(web!=null,"real WebView exists");
  AtomicReference<Boolean> safeSettings=new AtomicReference<>(false);runOnMainSync(()->safeSettings.set(!web.getSettings().getAllowFileAccess()&&!web.getSettings().getAllowContentAccess()&&!web.getSettings().getJavaScriptCanOpenWindowsAutomatically()));check(safeSettings.get(),"hosted secure WebView settings");
  // Offline local HTML fixture, use genuine silent WAV in a Blob to exercise play and seek.
  sleep(500);Field failed=h.getClass().getDeclaredField("pageFailed");failed.setAccessible(true);
  String html="<html><body><"+(video?"video":"audio")+" id='m' controls></"+(video?"video":"audio")+"><script>var n=8000*60,b=new ArrayBuffer(44+n*2),v=new DataView(b);function txt(p,s){for(var i=0;i<s.length;i++)v.setUint8(p+i,s.charCodeAt(i))}txt(0,'RIFF');v.setUint32(4,36+n*2,true);txt(8,'WAVE');txt(12,'fmt ');v.setUint32(16,16,true);v.setUint16(20,1,true);v.setUint16(22,1,true);v.setUint32(24,8000,true);v.setUint32(28,16000,true);v.setUint16(32,2,true);v.setUint16(34,16,true);txt(36,'data');v.setUint32(40,n*2,true);document.getElementById('m').src=URL.createObjectURL(new Blob([b],{type:'audio/wav'}));</script></body></html>";
  runOnMainSync(()->{try{web.stopLoading();failed.setBoolean(h,false);web.loadDataWithBaseURL("https://api.kolhalashon.com/New/Media/PhoneAppPlayer.aspx",html,"text/html","UTF-8","https://api.kolhalashon.com/New/Media/PhoneAppPlayer.aspx");}catch(Exception ex){throw new RuntimeException(ex);}});
  long deadline=SystemClock.uptimeMillis()+12000;while(SystemClock.uptimeMillis()<deadline&&!webValue(web,"!!(document.getElementById('m')&&document.getElementById('m').readyState>=2)").equals("true"))sleep(150);
  check(webValue(web,"!!(document.getElementById('m')&&document.getElementById('m').readyState>=2)").equals("true"),"synthetic hosted HTML media ready");
  Method canScript=h.getClass().getDeclaredMethod("canScript");canScript.setAccessible(true);AtomicReference<Boolean> can=new AtomicReference<>(false);
  runOnMainSync(()->{try{failed.setBoolean(h,false);can.set((Boolean)canScript.invoke(h));}catch(Exception e){throw new RuntimeException(e);}});
  check(can.get(),"synthetic hosted document has canonical player origin");
  key(KeyEvent.KEYCODE_DPAD_CENTER);deadline=SystemClock.uptimeMillis()+5000;String afterPlay="";
  while(SystemClock.uptimeMillis()<deadline){afterPlay=webValue(web,"document.getElementById('m').paused");if(afterPlay.equals("false"))break;sleep(150);}
  check(afterPlay.equals("false"),"hosted OK genuinely plays; paused="+afterPlay+" ready="+webValue(web,"document.getElementById('m').readyState")+" error="+webValue(web,"document.getElementById('m').error?document.getElementById('m').error.code:0"));

  key(KeyEvent.KEYCODE_DPAD_CENTER);sleep(400);check(webValue(web,"document.getElementById('m').paused").equals("true"),"hosted OK genuinely pauses");
  key(KeyEvent.KEYCODE_DPAD_RIGHT);sleep(500);check(Double.parseDouble(webValue(web,"document.getElementById('m').currentTime"))>=24,"hosted right seeks actual HTML media");
  key(KeyEvent.KEYCODE_5);sleep(500);double at=Double.parseDouble(webValue(web,"document.getElementById('m').currentTime"));check(at>=28&&at<=32,"hosted digit seeks to actual midpoint");
  if(video){key(KeyEvent.KEYCODE_DPAD_UP);sleep(350);check(!textExists(h,title),"hosted full screen");key(KeyEvent.KEYCODE_DPAD_DOWN);sleep(600);check(w.get(h)==web,"hosted rotation preserves WebView");check(Math.abs(Double.parseDouble(webValue(web,"document.getElementById('m').currentTime"))-at)<2,"hosted fullscreen/rotation preserves position");key(KeyEvent.KEYCODE_DPAD_UP);key(KeyEvent.KEYCODE_DPAD_DOWN);sleep(500);}
  key(KeyEvent.KEYCODE_F1);awaitDialogTitle("Hosted player options");check(textExists(h,"Options"),"hosted options keeps footer");key(KeyEvent.KEYCODE_BACK);key(KeyEvent.KEYCODE_F2);sleep(500);
  check(h.isFinishing()||h.isDestroyed(),"hosted Back closes playback");key(KeyEvent.KEYCODE_BACK);sleep(250);
 }
 String webValue(android.webkit.WebView web,String script)throws Exception{
  java.util.concurrent.CountDownLatch latch=new java.util.concurrent.CountDownLatch(1);AtomicReference<String> value=new AtomicReference<>("");
  runOnMainSync(()->web.evaluateJavascript(script,r->{value.set(r);latch.countDown();}));latch.await(4,java.util.concurrent.TimeUnit.SECONDS);return value.get();
 }
 void checkDiagnosticExport()throws Exception{
  // Same production Diagnostics entry point for a fixed synthetic provider subdomain;
  // no external network or actual provider URL is requested by this fixture.
  Method observed=type("com.shomer.kolh.nativeui.Diagnostics").getDeclaredMethod("hosted",String.class,String.class,String.class,boolean.class,int.class,Map.class);observed.setAccessible(true);
  observed.invoke(null,"request","https://stream-qa-01.kolhashiurim.com/live/qa-hidden-id/Playlist.m3u8?token=qa-hidden-token","GET",false,0,Collections.emptyMap());
  observed.invoke(null,"request","https://stream-qa-01.kolhashiurim.com.private-test.invalid/live/qa-hidden-id/Playlist.m3u8","GET",false,0,Collections.emptyMap());
  Method map=type("com.shomer.kolh.nativeui.Diagnostics").getDeclaredMethod("hostedMapping",boolean.class,String.class,String.class,boolean.class,int.class);map.setAccessible(true);
  map.invoke(null,true,"~khlqa-map-private.mp3","https://streaming.kolhalashon.com/Live/%7Ekhlqa-map-private.mp4/Playlist.m3u8?token=qa-hidden-token",false,200);

  key(KeyEvent.KEYCODE_F1);awaitText(home,"Export diagnostics");
  ContentValues values=new ContentValues();values.put(android.provider.MediaStore.MediaColumns.DISPLAY_NAME,"Kol-diagnostic-qa.txt");values.put(android.provider.MediaStore.MediaColumns.MIME_TYPE,"text/plain");values.put(android.provider.MediaStore.MediaColumns.RELATIVE_PATH,Environment.DIRECTORY_DOWNLOADS+"/KolDiagnosticQA");
  ContentResolver resolver=target.getContentResolver();
  Uri uri=resolver.insert(android.provider.MediaStore.Downloads.EXTERNAL_CONTENT_URI,values);check(uri!=null,"test-only destination allocated");
  try{
   try(OutputStream baseline=resolver.openOutputStream(uri,"wt")){baseline.write("unchanged".getBytes("UTF-8"));}
   IntentFilter filter=new IntentFilter(Intent.ACTION_CREATE_DOCUMENT);filter.addCategory(Intent.CATEGORY_OPENABLE);filter.addDataType("text/plain");
   ActivityMonitor cancel=addMonitor(filter,new ActivityResult(Activity.RESULT_CANCELED,new Intent().setData(uri)),true);
   choose(home,"Export diagnostics");sleep(650);check(cancel.getHits()==1,"explicit create-document action");removeMonitor(cancel);
   check(readExport(resolver,uri).equals("unchanged"),"cancel retains exact pre-existing test bytes");
   ActivityMonitor save=addMonitor(filter,new ActivityResult(Activity.RESULT_OK,new Intent().setData(uri)),true);
   choose(home,"Export diagnostics");check(save.getHits()==1,"explicit selected destination");removeMonitor(save);
   String text="";long deadline=SystemClock.uptimeMillis()+5000;
   while(!text.startsWith("Kol Haloshon.debug")&&SystemClock.uptimeMillis()<deadline){sleep(150);text=readExport(resolver,uri);}
   check(text.contains("Native and hosted diagnostics")&&text.contains("metadata method=GetNewLiveAudioList2")&&text.contains("metadata method=GetLiveVideoListWithAccessCode2"),"saved UTF-8 report with audio/video metadata");
   check(text.contains("hosted mapping format=video kind=m3u8")&&text.contains("relation=mp3-to-mp4 encoding=percent-escaped")&&text.contains("basename=Playlist.m3u8")&&!text.contains("qa-map-private"),"TXT contains verified correlation result, not raw ID");
   check(text.contains("host=stream-qa-01.kolhashiurim.com")&&!text.contains("qa-hidden-id")&&!text.contains("qa-hidden-token")&&!text.contains("private-test.invalid"),"export preserves provider hostname but not secret path/query or unrelated domain");
   check(text.contains("hosted stage=open")&&text.contains("path_category=phone-app-player")&&text.contains("hosted media state="),"hosted player diagnostics exported alongside native");
   check(text.contains("route format=audio")&&text.contains("route format=video")&&text.contains("stage=prepareAsync")&&text.contains("cache=not-used"),"saved route/stage/list evidence");
   check(!text.contains("~khl1234")&&!text.contains("~khl4321")&&!text.contains("Synthetic video alias")&&!text.contains("Synthetic audio alias")&&!text.contains("qaAudio4321")&&!text.contains("qaVideo1234")&&!text.contains("FileID=")&&!text.contains("https://streaming.kolhalashon.com/live/"),"export omits identifiers, titles and full URLs");
  }finally{resolver.delete(uri,null,null);}
  key(KeyEvent.KEYCODE_BACK);
 }
 String readExport(ContentResolver resolver,Uri uri)throws Exception{
  try(InputStream in=resolver.openInputStream(uri);ByteArrayOutputStream out=new ByteArrayOutputStream()){
   byte[] b=new byte[1024];int n;while((n=in.read(b))!=-1){out.write(b,0,n);if(out.size()>140000)throw new AssertionError("unbounded diagnostic report");}return out.toString("UTF-8");
  }
 }
 void checkWireBody()throws Exception{
  Class<?> provider=type("com.shomer.kolh.nativeui.Provider");Method body=provider.getDeclaredMethod("wireBody",String.class,Map.class);body.setAccessible(true);
  Map<String,String> args=new LinkedHashMap<>();args.put("TopicName","test & value");args.put("IncludeFiles","1");args.put("ExactMatch","0");args.put("UseHebrew","0");args.put("SearchLanguage","ALL");
  String encoded=new String((byte[])body.invoke(null,"SearchTopic",args),"UTF-8");
  check(encoded.contains("http://kol.kolhl.com/")&&encoded.contains("test &amp; value"),"legacy SOAP encoder escaped request");
  check(encoded.indexOf("TopicName")<encoded.indexOf("IncludeFiles")&&encoded.indexOf("ExactMatch")<encoded.indexOf("UseHebrew")&&encoded.indexOf("UseHebrew")<encoded.indexOf("SearchLanguage"),"legacy SOAP encoded exact field order");
  // Export only fixed, harmless synthetic metadata query bytes for the host diagnostic.
  String[][] operations={{"GetFolderChildrenList","GetFolderChildrenList","ParentID","0","OnlyVideo","0"},{"FolderID","GetFolderChildrenList","ParentID","123456789","OnlyVideo","0"},{"FolderPath","GetFolderChildrenListByPath","ParentPath","__SHOMER_QA_PATH__","OnlyVideo","0"},{"SearchParasha","SearchParasha","UseHebrew","0","SearchLanguage","ALL"},
    {"SearchTopic-Hebrew-selected","SearchTopic","TopicName","אמונה","IncludeFiles","0","ExactMatch","0","UseHebrew","0","SearchLanguage","Hebrew|English|Idish"},
    {"SearchTopic-DafArchive","SearchTopic","TopicName","דף היומי","IncludeFiles","0","ExactMatch","0","UseHebrew","0","SearchLanguage","ALL"},{"SearchTopic-HHArchive","SearchTopic","TopicName","חפץ חיים","IncludeFiles","0","ExactMatch","0","UseHebrew","0","SearchLanguage","ALL"},
    {"SearchDafYomi","SearchDafYomi","UseHebrew","0","SearchLanguage","ALL"},{"SearchHH","SearchHH","UseHebrew","0","SearchLanguage","ALL"},{"SearchMoadim","SearchMoadim","UseHebrew","0","SearchLanguage","ALL"},{"SearchParashaShort","SearchParashaShort","UseHebrew","0","SearchLanguage","ALL"},{"SearchMoadimShort","SearchMoadimShort","UseHebrew","0","SearchLanguage","ALL"},
    {"SearchTopic-Hebrew","SearchTopic","TopicName","אמונה","IncludeFiles","0","ExactMatch","0","UseHebrew","0","SearchLanguage","ALL"},{"SearchRabbi-Hebrew","SearchRabbi","RavName","אשר אריאלי","ExactMatch","0","UseHebrew","0","SearchLanguage","ALL"},
    {"GetLiveVideoListWithAccessCode2-archive","GetLiveVideoListWithAccessCode2","Hozrim","1","English","1"},{"GetLiveVideoListWithAccessCode2-now","GetLiveVideoListWithAccessCode2","Hozrim","0","English","1"},
    {"GetNewLiveAudioList2-archive","GetNewLiveAudioList2","Hozrim","1","English","1"},{"GetNewLiveAudioList2-now","GetNewLiveAudioList2","Hozrim","0","English","1"}};
  for(String[] operation:operations){
   Map<String,String> values=new LinkedHashMap<>();for(int i=2;i<operation.length;i+=2)values.put(operation[i],operation[i+1]);
   byte[] bytes=(byte[])body.invoke(null,operation[1],values);
   try(FileOutputStream out=new FileOutputStream(new File(target.getFilesDir(),"wire-"+operation[0]+".xml"))){out.write(bytes);}
  }
 }
 void checkCatalogFallback(Activity a)throws Exception{
  Field field=a.getClass().getDeclaredField("catalog");field.setAccessible(true);Object catalog=field.get(a);
  Method list=catalog.getClass().getDeclaredMethod("folders",int.class,String.class,String.class,boolean.class,boolean.class);list.setAccessible(true);
  List<?> parasha=(List<?>)list.invoke(catalog,0,"Hebrew|ParashatHashavuaDir","",false,false);
  List<?> moadim=(List<?>)list.invoke(catalog,0,"Hebrew|MoadeyShanaDir","",false,false);
  check(parasha.size()==5,"actual bundled Parasha catalog fallback");
  check(moadim.size()>10,"actual bundled Moadim catalog fallback");
  List<?> moved=(List<?>)list.invoke(catalog,0,"Hebrew|HTnc|ParashatHashavuaDir","",false,false);
  check(moved.size()==parasha.size(),"source-supported moved category fallback");
  Method search=catalog.getClass().getDeclaredMethod("searchFolders",String.class,String.class,boolean.class,boolean.class,boolean.class);search.setAccessible(true);
  List<?> topic=(List<?>)search.invoke(catalog,"אמונה","ALL",false,false,false),rabbi=(List<?>)search.invoke(catalog,"אשר אריאלי","ALL",false,false,false);
  check(!topic.isEmpty()&&!rabbi.isEmpty(),"bundled catalog actual Hebrew topic and rabbi fallback");
  check(((List<?>)search.invoke(catalog,"zz-no-such-qa-name","ALL",false,false,false)).isEmpty(),"saved catalog returns no invented hits");
 }
 void checkDownloadValidation()throws Exception{
  Class<?> d=type("com.shomer.kolh.nativeui.Downloads");Method mime=d.getDeclaredMethod("mediaType",String.class),start=d.getDeclaredMethod("mediaStart",byte[].class,int.class);mime.setAccessible(true);start.setAccessible(true);
  check((Boolean)mime.invoke(null,"audio/mpeg")&&(Boolean)mime.invoke(null,"application/octet-stream"),"valid provider download mime");
  check(!(Boolean)mime.invoke(null,"text/html; charset=UTF-8")&&!(Boolean)mime.invoke(null,"application/json"),"provider error MIME rejected");
  byte[] error="<html>error</html>".getBytes("UTF-8"),media="ID3synthetic test".getBytes("UTF-8");
  check(!(Boolean)start.invoke(null,error,error.length)&&(Boolean)start.invoke(null,media,media.length),"generic octet-stream error document rejected");
 }
 void checkQueryCache()throws Exception{
  Class<?> c=type("com.shomer.kolh.nativeui.HomeActivity$QueryCache");Constructor<?> ctor=c.getDeclaredConstructor();ctor.setAccessible(true);Object cache=ctor.newInstance();Method get=c.getDeclaredMethod("get",java.util.concurrent.Callable.class),clear=c.getDeclaredMethod("clear");get.setAccessible(true);clear.setAccessible(true);
  java.util.concurrent.CountDownLatch started=new java.util.concurrent.CountDownLatch(1),release=new java.util.concurrent.CountDownLatch(1);
  java.util.concurrent.atomic.AtomicReference<Throwable> error=new java.util.concurrent.atomic.AtomicReference<>();
  Thread old=new Thread(()->{try{get.invoke(cache,(java.util.concurrent.Callable<String>)()->{started.countDown();release.await();return "old";});}catch(Throwable e){error.set(e);}});
  old.start();check(started.await(3,java.util.concurrent.TimeUnit.SECONDS),"prior search generation started");clear.invoke(cache);
  check("new".equals(get.invoke(cache,(java.util.concurrent.Callable<String>)()->"new")),"refreshed search owns new cache");release.countDown();old.join(3000);
  check(error.get()==null&&!old.isAlive()&&"new".equals(get.invoke(cache,(java.util.concurrent.Callable<String>)()->"wrong")),"late prior query cannot replace refreshed results");
 }
 void pressDialogButton(String label){
  for(android.view.accessibility.AccessibilityWindowInfo window:getUiAutomation().getWindows()){
    android.view.accessibility.AccessibilityNodeInfo root=window.getRoot();if(root==null)continue;
    for(android.view.accessibility.AccessibilityNodeInfo node:root.findAccessibilityNodeInfosByText(label)){
      if(node.isClickable()&&label.contentEquals(node.getText())&&node.performAction(android.view.accessibility.AccessibilityNodeInfo.ACTION_CLICK)){sleep(400);return;}
    }
  }
  throw new AssertionError("dialog button missing: "+label);

 }
 // Test-only reflection injects a synthetic transport into the actual production Activity.
 // No endpoint override, fixture switch, or test component is packaged in the released APK.
 void injectProvider(Activity a)throws Exception{
  Class<?> provider=type("com.shomer.kolh.nativeui.Provider"),transport=type("com.shomer.kolh.nativeui.Provider$Transport");
  Method parse=provider.getDeclaredMethod("parse",InputStream.class);parse.setAccessible(true);
  Object fake=Proxy.newProxyInstance(target.getClassLoader(),new Class<?>[]{transport},(o,m,p)->{
   String operation=(String)p[0],data="";
   String f="<Folder><TreeID>10</TreeID><ParentID>0</ParentID><Path>qa/path</Path><PromptDescEnglish>Synthetic folder</PromptDescEnglish><PromptDesc>בדיקה</PromptDesc><NumberOfLeaves>1</NumberOfLeaves><NumberOfLeavesVideo>1</NumberOfLeavesVideo><TreeEdge>true</TreeEdge><Video>true</Video></Folder>";
   String file="<Files><FileName>qa.mp3</FileName><Title>Synthetic lecture</Title><RavNameEng>Example Rabbi</RavNameEng><Audio>true</Audio><Video>true</Video><FileLength>90</FileLength><FileSize>8000</FileSize><FileSizeVideo>9000</FileSizeVideo></Files>";
   if(operation.equals("GetFolderRowFromPath")&&"qa/audio".equals(((Map<?,?>)p[1]).get("FolderPath")))data=f.replace("qa/path","qa/audio").replace("<Video>true</Video>","<Video>false</Video>");
   else if(operation.startsWith("GetFolder"))data=f;else if(operation.equals("GetFilesForPath"))data=file;else if(operation.equals("SearchDafYomi")||operation.equals("SearchHH"))data="";
   else if(operation.startsWith("Search"))data="<SearchTopic><Folder>qa/path</Folder><EnglishSearchName>Example Rabbi</EnglishSearchName><FileName>qa.mp3</FileName></SearchTopic><SearchTopic><Folder>qa/audio</Folder><EnglishSearchName>Synthetic audio-only folder</EnglishSearchName><PromptName>Synthetic audio-only folder</PromptName></SearchTopic>"+file;
   else if(operation.equals("GetNewLiveAudioList2")&&"1".equals(((Map<?,?>)p[1]).get("Hozrim")))data="<string>Synthetic audio replay;12345678;@@@@@@</string>";
   else if(operation.equals("GetNewLiveAudioList2"))data="<string>Synthetic locked;qaAudio4321.mp3;1234</string><string>Synthetic audio alias;~khl4321;@@@@@@</string>";
   else if(operation.equals("GetLiveVideoListWithAccessCode2"))data="<string>Synthetic locked;qaVideo1234.mp4;1234</string><string>Synthetic video alias;~khl1234;@@@@@@</string>";
   else throw new AssertionError("unexpected fixture operation "+operation);
   return parse.invoke(null,new ByteArrayInputStream(("<Result>"+data+"</Result>").getBytes("UTF-8")));
  });
  Constructor<?> ctor=provider.getDeclaredConstructor(transport);ctor.setAccessible(true);Object instance=ctor.newInstance(fake);Field field=a.getClass().getDeclaredField("provider");field.setAccessible(true);runOnMainSync(()->{try{field.set(a,instance);}catch(Exception e){throw new RuntimeException(e);}});
 }
 void resume()throws Exception{
  Intent i=new Intent().setClassName(PKG,"com.shomer.kolh.nativeui.HomeActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);home=startActivitySync(i);waitIdle();
  choose(home,"Downloads");choose(home,"Audio QA");ActivityMonitor monitor=addMonitor("com.shomer.kolh.nativeui.PlayerActivity",null,false);
  choose(home,"Synthetic audio.mp3");player=waitForMonitorWithTimeout(monitor,10000);check(player!=null,"player reopened after process death");awaitText(player,"Playing");check(snapshotPosition()>=35000,"position persisted across process death");key(KeyEvent.KEYCODE_BACK);
 }
 void waitIdle(){waitForIdleSync();sleep(150);}
 void sleep(long ms){SystemClock.sleep(ms);}
 void key(int k){long down=SystemClock.uptimeMillis();sendKeySync(new KeyEvent(down,down,KeyEvent.ACTION_DOWN,k,0,0));sendKeySync(new KeyEvent(down,SystemClock.uptimeMillis(),KeyEvent.ACTION_UP,k,0,0));waitIdle();}
 void heldSeek(int code,long hold,boolean cancel)throws Exception{
  long when=SystemClock.uptimeMillis();int before=snapshotPosition();
  sendKeySync(new KeyEvent(when,when,KeyEvent.ACTION_DOWN,code,0,0));sleep(hold);
  Field preview=player.getClass().getDeclaredField("preview");preview.setAccessible(true);int target=preview.getInt(player);
  check(target>=0,"hold preview active");check(Math.abs(snapshotPosition()-before)<5000,"hold does not repeatedly seek decoder");
  check(code==KeyEvent.KEYCODE_DPAD_RIGHT?target>before+10000:target<before-10000,"hold accelerates in correct direction");
  int flags=cancel?KeyEvent.FLAG_CANCELED:0;
  sendKeySync(new KeyEvent(when,SystemClock.uptimeMillis(),KeyEvent.ACTION_UP,code,0,0,KeyCharacterMap.VIRTUAL_KEYBOARD,0,flags));sleep(800);
  check(preview.getInt(player)<0,"hold preview cleared");
  if(cancel)check(Math.abs(snapshotPosition()-before)<6000,"canceled hold does not seek");
  else check(Math.abs(snapshotPosition()-target)<5000,"release commits exactly preview target, not an extra short jump");
 }
 void touchSeek(float fraction)throws Exception{
  AtomicReference<android.graphics.Rect> ref=new AtomicReference<>();
  runOnMainSync(()->{try{Field f=player.getClass().getDeclaredField("progress");f.setAccessible(true);View v=(View)f.get(player);android.graphics.Rect r=new android.graphics.Rect();if(!v.getGlobalVisibleRect(r))throw new IllegalStateException("seek bar hidden");ref.set(r);}catch(Exception e){throw new RuntimeException(e);}});
  android.graphics.Rect rect=ref.get();float x=rect.left+rect.width()*fraction,y=rect.exactCenterY();long start=SystemClock.uptimeMillis();
  MotionEvent down=MotionEvent.obtain(start,start,MotionEvent.ACTION_DOWN,x,y,0),up=MotionEvent.obtain(start,start+80,MotionEvent.ACTION_UP,x,y,0);
  sendPointerSync(down);sendPointerSync(up);down.recycle();up.recycle();sleep(1000);int target=Math.round(snapshotInt("duration")*fraction);
  check(Math.abs(snapshotPosition()-target)<5000,"original optional seek-bar touch selects requested position");
 }
 Object server()throws Exception{Class<?> service=type("com.shomer.kolh.nativeui.PlaybackService");Field f=service.getDeclaredField("instance");f.setAccessible(true);return f.get(null);}
 Object snapshot()throws Exception{Field f=type("com.shomer.kolh.nativeui.PlaybackService").getDeclaredField("snapshot");f.setAccessible(true);return f.get(null);}
 int snapshotInt(String key)throws Exception{Object snap=snapshot();Field f=snap.getClass().getDeclaredField(key);f.setAccessible(true);return f.getInt(snap);}
 boolean snapshotSeekable()throws Exception{Object snap=snapshot();Field f=snap.getClass().getDeclaredField("seekable");f.setAccessible(true);return f.getBoolean(snap);}
 void serviceCommand(String action,int value)throws Exception{Method m=type("com.shomer.kolh.nativeui.PlaybackService").getDeclaredMethod("command",long.class,String.class,int.class);m.setAccessible(true);m.invoke(null,sessionId(),action,value);}
 void dispatchNotificationAction(String action,long id){Intent i=new Intent().setClassName(PKG,"com.shomer.kolh.nativeui.PlaybackService").setAction(action).putExtra("session",id);target.startService(i);sleep(500);}
 void fakeFailure(String value)throws Exception{
  Object service=server();Field field=service.getClass().getDeclaredField("work");field.setAccessible(true);Handler h=(Handler)field.get(service);Method m=service.getClass().getDeclaredMethod("error",String.class);m.setAccessible(true);
  java.util.concurrent.CountDownLatch done=new java.util.concurrent.CountDownLatch(1);AtomicReference<Throwable> failed=new AtomicReference<>();h.post(()->{try{m.invoke(service,value);}catch(Throwable e){failed.set(e);}finally{done.countDown();}});
  check(done.await(5,java.util.concurrent.TimeUnit.SECONDS)&&failed.get()==null,"synthetic decoder timeout dispatched");
 }
 void fakeCallState(int value)throws Exception{
  Object service=server();Field field=service.getClass().getDeclaredField("work");field.setAccessible(true);Handler h=(Handler)field.get(service);Method m=service.getClass().getDeclaredMethod("callState",int.class);m.setAccessible(true);
  java.util.concurrent.CountDownLatch done=new java.util.concurrent.CountDownLatch(1);AtomicReference<Throwable> failed=new AtomicReference<>();h.post(()->{try{m.invoke(service,value);}catch(Throwable e){failed.set(e);}finally{done.countDown();}});
  check(done.await(5,java.util.concurrent.TimeUnit.SECONDS)&&failed.get()==null,"synthetic call state dispatched");
 }
 static final class FakeMenuBar extends View{FakeMenuBar(android.content.Context c){super(c);}}
 void verifyVendorMenuBarGuard(Activity activity)throws Exception{
  AtomicReference<View> injected=new AtomicReference<>(),ordinary=new AtomicReference<>();
  runOnMainSync(()->{
   android.view.ViewGroup decor=(android.view.ViewGroup)activity.getWindow().getDecorView();
   View regular=new View(activity);regular.setId(0x01020062);ordinary.set(regular);
   FakeMenuBar fake=new FakeMenuBar(activity);fake.setId(0x01020062);injected.set(fake);
   android.widget.FrameLayout.LayoutParams params=new android.widget.FrameLayout.LayoutParams(240,30,android.view.Gravity.BOTTOM);
   decor.addView(regular,new android.widget.FrameLayout.LayoutParams(1,1));
   decor.addView(fake,params);decor.requestLayout();
  });
  sleep(600);
  check(injected.get().getVisibility()==View.GONE&&ordinary.get().getVisibility()==View.VISIBLE,"layout guard hides only vendor-shaped menu bar, not ordinary controls");
  runOnMainSync(()->{
   android.view.ViewGroup decor=(android.view.ViewGroup)activity.getWindow().getDecorView();
   decor.removeView(injected.get());decor.removeView(ordinary.get());
  });
  boolean isHome=activity==home;
  check(textExists(activity,isHome?"Settings":"Options")&&textExists(activity,isHome?"Exit":"Back"),"native softkey labels retained after vendor guard");
 }
 void verifyPlaybackTimeouts()throws Exception{
  Class<?> svc=type("com.shomer.kolh.nativeui.PlaybackService");
  java.lang.reflect.Method prepare=svc.getDeclaredMethod("prepareLimitMs",boolean.class,boolean.class);prepare.setAccessible(true);
  java.lang.reflect.Method seek=svc.getDeclaredMethod("seekLimitMs",boolean.class);seek.setAccessible(true);
  check(((Long)prepare.invoke(null,true,true))==25000L&&((Long)prepare.invoke(null,false,true))==150000L&&((Long)prepare.invoke(null,false,false))==90000L,"remote video/audio preparation timeout extended without delaying local files");
  check(((Long)seek.invoke(null,false))==30000L&&((Long)seek.invoke(null,true))==3000L,"remote seek waits longer than local seek");
 }
 Object playerSurface()throws Exception{Field f=player.getClass().getDeclaredField("surface");f.setAccessible(true);return f.get(player);}
 long sessionId()throws Exception{Class<?> service=type("com.shomer.kolh.nativeui.PlaybackService");Field f=service.getDeclaredField("snapshot");f.setAccessible(true);Object snap=f.get(null);Field id=snap.getClass().getDeclaredField("id");id.setAccessible(true);return id.getLong(snap);}
 Object decoder()throws Exception{Class<?> service=type("com.shomer.kolh.nativeui.PlaybackService");Field f=service.getDeclaredField("instance");f.setAccessible(true);Object actual=f.get(null);Field p=service.getDeclaredField("player");p.setAccessible(true);return p.get(actual);}
 void assertPlayerLayout()throws Exception{
  AtomicReference<Boolean> okay=new AtomicReference<>(false);
  runOnMainSync(()->{try{Field f=player.getClass().getDeclaredField("bar");f.setAccessible(true);View bar=(View)f.get(player);Field c=player.getClass().getDeclaredField("controls");c.setAccessible(true);View controls=(View)c.get(player);
    Field v=player.getClass().getDeclaredField("videoFrame");v.setAccessible(true);View frame=(View)v.get(player);
    Field r=player.getClass().getDeclaredField("root");r.setAccessible(true);View root=(View)r.get(player);
    android.graphics.Rect rb=new android.graphics.Rect(),rc=new android.graphics.Rect(),rv=new android.graphics.Rect();
    okay.set(bar.getGlobalVisibleRect(rb)&&controls.getGlobalVisibleRect(rc)&&frame.getGlobalVisibleRect(rv)&&rb.height()>=bar.getHeight()-1&&rc.height()>=controls.getHeight()-1&&rb.height()>0&&rc.height()>0&&rv.width()>=root.getWidth()-1&&rv.height()>root.getHeight()/2&&rc.top>=rv.bottom-1);

   }catch(Exception e){throw new RuntimeException(e);}});
  check(okay.get(),"full-width video takes most of screen with compact timeline and softkey bar in current layout");
  AtomicReference<Boolean> noStrip=new AtomicReference<>(false);
  runOnMainSync(()->{
    View decor=player.getWindow().getDecorView();
    android.graphics.Point size=new android.graphics.Point();player.getWindowManager().getDefaultDisplay().getRealSize(size);
    int[] loc=new int[2];decor.findViewById(android.R.id.content).getLocationOnScreen(loc);
    View content=decor.findViewById(android.R.id.content);
    noStrip.set((decor.getSystemUiVisibility()&View.SYSTEM_UI_FLAG_HIDE_NAVIGATION)!=0&&loc[1]+content.getHeight()>=size.y-2);
  });
  check(noStrip.get(),"content reaches physical bottom, no empty navigation strip");
  check(!textExists(player,"Full screen")&&!textExists(player,"Hold ◀")&&!textExists(player,"Rotate"),"no persistent onscreen keypad instructions");
 }
 void sameVideo(Object surface,Object media,long session,int before,boolean playing)throws Exception{
  check(playerSurface()==surface&&decoder()==media&&sessionId()==session,"same surface decoder and live session across layout");
  check(snapshotPosition()>=before-2000,"layout does not rewind timeline");
  awaitText(player,playing?"Playing":"Paused");
 }

 View root(Activity a){return a.getWindow().getDecorView();}
 boolean visibleText(View v,String label){if(v.getVisibility()!=View.VISIBLE)return false;if(v instanceof TextView&&((TextView)v).getText().toString().contains(label))return true;if(v instanceof ViewGroup)for(int i=0;i<((ViewGroup)v).getChildCount();i++)if(visibleText(((ViewGroup)v).getChildAt(i),label))return true;return false;}
 boolean textExists(Activity a,String label){AtomicReference<Boolean> r=new AtomicReference<>(false);runOnMainSync(()->r.set(visibleText(root(a),label)));return r.get();}
 void expectText(Activity a,String label){check(textExists(a,label),"visible "+label);}
 void awaitText(Activity a,String label){long end=SystemClock.uptimeMillis()+20000;while(SystemClock.uptimeMillis()<end){if(textExists(a,label)||adapterTitle(a,label)){checks++;return;}sleep(250);}throw new AssertionError("expected "+label);}
 ListView list(View v){if(v instanceof ListView)return (ListView)v;if(v instanceof ViewGroup)for(int i=0;i<((ViewGroup)v).getChildCount();i++){ListView l=list(((ViewGroup)v).getChildAt(i));if(l!=null)return l;}return null;}
 String rowTitle(Object row){try{Field f=row.getClass().getDeclaredField("title");f.setAccessible(true);return String.valueOf(f.get(row));}catch(Exception e){return "";}}
 boolean adapterTitle(Activity a,String label){AtomicReference<Boolean> ok=new AtomicReference<>(false);runOnMainSync(()->{ListView l=list(root(a));if(l!=null&&l.getAdapter()!=null)for(int i=0;i<l.getCount();i++)if(rowTitle(l.getItemAtPosition(i)).contains(label)){ok.set(true);break;}});return ok.get();}
 String selected(Activity a){AtomicReference<String> s=new AtomicReference<>("");runOnMainSync(()->{ListView l=list(root(a));if(l!=null&&l.getSelectedItem()!=null)s.set(rowTitle(l.getSelectedItem()));});return s.get();}
 int[] positions(Activity a,String label){
  int[] positions={-1,-1};runOnMainSync(()->{ListView l=list(root(a));if(l==null)return;positions[0]=l.getSelectedItemPosition();
   for(int i=0;i<l.getCount();i++){String title=rowTitle(l.getItemAtPosition(i));if(title.equals(label)){positions[1]=i;return;}if(positions[1]<0&&title.contains(label))positions[1]=i;}
  });return positions;
 }
 void choose(Activity a,String label){awaitText(a,label);for(int i=0;i<32;i++){int[] p=positions(a,label);if(p[1]<0)throw new AssertionError("missing row "+label);if(p[0]==p[1]){key(KeyEvent.KEYCODE_DPAD_CENTER);return;}key(p[0]<p[1]?KeyEvent.KEYCODE_DPAD_DOWN:KeyEvent.KEYCODE_DPAD_UP);}throw new AssertionError("couldn't focus "+label);}
 int pageColor(Activity a){AtomicReference<Integer> color=new AtomicReference<>(0);runOnMainSync(()->{android.view.ViewGroup content=a.findViewById(android.R.id.content);if(content!=null&&content.getChildCount()>0&&content.getChildAt(0).getBackground() instanceof android.graphics.drawable.ColorDrawable)color.set(((android.graphics.drawable.ColorDrawable)content.getChildAt(0).getBackground()).getColor());});return color.get();}
 boolean currentDialogTitle(String text){
  try{
   // The password keyboard can own the active window; check all actual interactive windows.
   UiAutomation automation=getUiAutomation();
   android.accessibilityservice.AccessibilityServiceInfo info=automation.getServiceInfo();
   if((info.flags&android.accessibilityservice.AccessibilityServiceInfo.FLAG_RETRIEVE_INTERACTIVE_WINDOWS)==0){
    info.flags|=android.accessibilityservice.AccessibilityServiceInfo.FLAG_RETRIEVE_INTERACTIVE_WINDOWS;
    automation.setServiceInfo(info);
   }
   android.view.accessibility.AccessibilityNodeInfo active=automation.getRootInActiveWindow();
   if(active!=null&&!active.findAccessibilityNodeInfosByText(text).isEmpty())return true;
   for(android.view.accessibility.AccessibilityWindowInfo window:automation.getWindows()){
    android.view.accessibility.AccessibilityNodeInfo root=window.getRoot();
    if(root!=null&&!root.findAccessibilityNodeInfosByText(text).isEmpty())return true;
   }
   return false;
  }catch(Exception e){return false;}
 }
 void awaitDialogTitle(String title){
  long end=SystemClock.uptimeMillis()+12000;
  while(SystemClock.uptimeMillis()<end){if(currentDialogTitle(title)){checks++;return;}sleep(250);}
  throw new AssertionError("protected live code dialog not visible: "+title);
 }
 int snapshotPosition()throws Exception{Class<?> service=type("com.shomer.kolh.nativeui.PlaybackService");Field sf=service.getDeclaredField("snapshot");sf.setAccessible(true);Object ss=sf.get(null);Field pos=ss.getClass().getDeclaredField("pos");pos.setAccessible(true);return pos.getInt(ss);}
}
