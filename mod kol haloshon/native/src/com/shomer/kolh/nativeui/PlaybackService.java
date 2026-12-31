package com.shomer.kolh.nativeui;

import android.Manifest;
import android.app.*;
import android.content.*;
import android.content.pm.PackageManager;
import android.media.*;
import android.net.Uri;
import android.os.*;
import android.telephony.*;
import android.view.SurfaceHolder;
import java.io.*;
import java.util.concurrent.*;
import java.util.LinkedHashMap;
import java.util.Map;

public final class PlaybackService extends Service {
    static final String CHANNEL="kol_playback";
    static final int NOTIFY_ID=254;
    static volatile PlaybackService instance;
    static volatile Snapshot snapshot=Snapshot.empty();
    static boolean hasActiveSession(){return snapshot.id!=0&&snapshot.state!=State.STOPPED&&snapshot.state!=State.COMPLETED;}
    enum State { LOADING, PLAYING, PAUSED, ERROR, COMPLETED, STOPPED }
    static final class Spec {
        String source,key,title,subtitle,quality,archiveRoute;int requestedPosition=-1;boolean video,live,local,archive,hd,publicNumericReplay,replayVideo;
        static Spec get(Intent i)throws IOException{
            Spec s=new Spec();s.source=i.getStringExtra("source");s.key=i.getStringExtra("key");s.title=i.getStringExtra("title");s.subtitle=i.getStringExtra("subtitle");
            s.archive=i.getBooleanExtra("archive",false);s.hd=i.getBooleanExtra("hd",false);s.video=i.getBooleanExtra("video",false);s.live=i.getBooleanExtra("live",false);s.local=i.getBooleanExtra("local",false);String q=i.getStringExtra("quality");s.quality="low".equals(q)||"high".equals(q)?q:"adaptive";
            if(s.source==null||s.key==null||s.key.isEmpty()||s.key.length()>4096||s.title==null||s.title.length()>16384||s.subtitle==null||s.subtitle.length()>16384)throw new IOException("invalid playback selection");
            if(s.local){if(!LegacyStore.localFile(new File(s.source))||s.live)throw new IOException("invalid download");}else if(s.live){if(!LiveHls.matches(s.source,s.key,s.video))throw new IOException("unrecognized live source");}else if(!Provider.trusted(s.source))throw new IOException("unrecognized source");
            s.publicNumericReplay=!s.archive&&!s.local&&!s.live&&s.video&&s.key.matches("[0-9]{4,64}")&&i.getBooleanExtra("publicNumericReplay",false);
            s.replayVideo=!s.archive&&!s.local&&!s.live&&s.video&&(s.publicNumericReplay||i.getBooleanExtra("replayVideo",false));
            s.archiveRoute=s.replayVideo?"original-replay":"none";
            if(s.archiveVideoAlternate()){
                if(s.source.equals(Provider.standardArchiveVideoUri(s.key)))s.archiveRoute=Provider.ARCHIVE_STANDARD;
                else if(Provider.ARCHIVE_HD.equals(i.getStringExtra("archiveRoute"))&&s.archive&&s.hd)s.archiveRoute=Provider.ARCHIVE_HD;
                else s.archiveRoute=Provider.ARCHIVE_NATIVE;
            }
            if(s.recordedHostedEligible())s.requestedPosition=i.getIntExtra("hostedResumePosition",-1);
            return s;
        }
        boolean recordedHostedEligible(){return archiveVideoAlternate()&&key.matches("[0-9]{4,64}");}
        boolean archiveVideoAlternate(){return (archive||publicNumericReplay)&&video&&!local&&!live;}
        String display(){return subtitle.isEmpty()?title:subtitle+", "+title;}
        boolean same(Spec x){return x!=null&&key.equals(x.key)&&source.equals(x.source)&&video==x.video&&live==x.live&&local==x.local;}
    }
    static final class Snapshot {
        final long id;final Spec spec;final State state;final int pos,duration,width,height;final boolean seekable,buffering,videoUnconfirmed;final String errorReason;
        Snapshot(long id,Spec spec,State state,int pos,int dur,boolean seekable,int width,int height,boolean buffering,String errorReason){this(id,spec,state,pos,dur,seekable,width,height,buffering,errorReason,false);}
        Snapshot(long id,Spec spec,State state,int pos,int dur,boolean seekable,int width,int height,boolean buffering,String errorReason,boolean videoUnconfirmed){this.id=id;this.spec=spec;this.state=state;this.pos=pos;duration=dur;this.seekable=seekable;this.width=width;this.height=height;this.buffering=buffering;this.errorReason=errorReason;this.videoUnconfirmed=videoUnconfirmed;}
        static Snapshot empty(){return new Snapshot(0,null,State.STOPPED,0,0,false,0,0,false,"");}
    }
    private HandlerThread thread;private Handler work;private AudioManager audio;private LegacyStore store;
    // Preserve the order of writes even if Android recreates the service between STOP and PLAY.
    private static final ThreadPoolExecutor disk=new ThreadPoolExecutor(1,1,15,TimeUnit.SECONDS,new LinkedBlockingQueue<Runnable>());
    static {disk.allowCoreThreadTimeOut(true);}
    private static final Map<String,Integer> recentPositions=new LinkedHashMap<String,Integer>(64,.75f,true){
        @Override protected boolean removeEldestEntry(Map.Entry<String,Integer> e){return size()>256;}
    };
    private volatile boolean destroyed;private Runnable prepareWatchdog;private MediaPlayer player;private Spec spec;private long generation;
    private int pos,duration,width,height;private int speedPercent=100;private Runnable sleepAction;private State state=State.STOPPED;private boolean prepared,wantPlay,focusResume,ringResume,ringing,answered,hasFocus,seeking,buffering;private String errorReason="";private int queuedSeek=-1,pendingSeek=-1;private long seekSequence,seekStart,bufferStart,playStart,playPosition,diagnosticTick;private boolean rendered,videoUnconfirmed,frameCheckDone;
    private final Runnable commitSeek=()->{if(pendingSeek>=0){int v=pendingSeek;pendingSeek=-1;if(seeking)queuedSeek=v;else beginSeek(v);}};
    private SurfaceHolder surface;private long surfaceToken,surfaceResumeGeneration;private int surfaceResume=-1;private int lastSaved=-1;private long lastSave;
    private TelephonyManager telephony;private PhoneStateListener calls;
    @Override public void onCreate(){
        super.onCreate();PlaybackDiagnostics.init(this);PlaybackDiagnostics.add("playback service created");instance=this;store=new LegacyStore(this);audio=(AudioManager)getSystemService(AUDIO_SERVICE);
        thread=new HandlerThread("KolPlayback",android.os.Process.THREAD_PRIORITY_AUDIO);thread.start();work=new Handler(thread.getLooper());setupCalls();
        if(Build.VERSION.SDK_INT>=26){NotificationManager n=(NotificationManager)getSystemService(NOTIFICATION_SERVICE);n.createNotificationChannel(new NotificationChannel(CHANNEL,"Kol Halashon playback",NotificationManager.IMPORTANCE_LOW));}
    }
    @Override public int onStartCommand(Intent i,int flags,int id){
        if(i==null){stopSelf();return START_NOT_STICKY;}
        if("toggle".equals(i.getAction())||"stop".equals(i.getAction())){
            long requested=i.getLongExtra("session",0);
            if(requested!=0&&snapshot.id==requested)command(requested,i.getAction(),0);
            else if(snapshot.id==0)stopSelfResult(id);
            return START_NOT_STICKY;
        }
        final Spec request;
        try{request=Spec.get(i);}catch(Exception e){stopSelf();return START_NOT_STICKY;}
        startForeground(NOTIFY_ID,notification(request,State.LOADING,0));
        work.post(()->start(request));return START_NOT_STICKY;
    }
    private Notification notification(Spec s,State state,long session){
        Intent open=new Intent(this,PlayerActivity.class).putExtra("return",true).addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP|Intent.FLAG_ACTIVITY_CLEAR_TOP);
        PendingIntent show=PendingIntent.getActivity(this,1,open,PendingIntent.FLAG_UPDATE_CURRENT|PendingIntent.FLAG_IMMUTABLE);
        // A stale notification must never pause or stop a newer selection. Unique
        // data keeps PendingIntent identity separate, rather than updating old tokens.
        PendingIntent toggle=actionIntent("toggle",session);
        PendingIntent stop=actionIntent("stop",session);
        Notification.Builder b=Build.VERSION.SDK_INT>=26?new Notification.Builder(this,CHANNEL):new Notification.Builder(this);
        b.setSmallIcon(android.R.drawable.ic_media_play).setContentTitle(s.title).setContentText(s.subtitle).setContentIntent(show).setOnlyAlertOnce(true).setOngoing(state==State.LOADING||state==State.PLAYING);
        if(session!=0){
            b.addAction(state==State.PLAYING?android.R.drawable.ic_media_pause:android.R.drawable.ic_media_play,state==State.PLAYING?"Pause":"Play",toggle);
            b.addAction(android.R.drawable.ic_menu_close_clear_cancel,"Stop",stop);
        }
        return b.build();
    }
    private PendingIntent actionIntent(String action,long session){
        Intent i=new Intent(this,PlaybackService.class).setAction(action)
            .setData(Uri.parse("kol-internal://media/"+session+"/"+action)).putExtra("session",session);
        return PendingIntent.getService(this,0,i,PendingIntent.FLAG_UPDATE_CURRENT|PendingIntent.FLAG_IMMUTABLE);
    }
    private void updateNotification(){if(destroyed||spec==null)return;try{((NotificationManager)getSystemService(NOTIFICATION_SERVICE)).notify(NOTIFY_ID,notification(spec,state,generation));}catch(RuntimeException ignored){}}
    private final AudioManager.OnAudioFocusChangeListener focusChange=change->{if(work!=null)work.post(()->{
        if(change==AudioManager.AUDIOFOCUS_GAIN){hasFocus=true;if(focusResume&&wantPlay&&!answered){focusResume=false;startPlay();}}
        else if(change==AudioManager.AUDIOFOCUS_LOSS){hasFocus=false;focusResume=false;wantPlay=false;pauseInternal();save(false);}
        else if(change==AudioManager.AUDIOFOCUS_LOSS_TRANSIENT||change==AudioManager.AUDIOFOCUS_LOSS_TRANSIENT_CAN_DUCK){hasFocus=false;focusResume=state==State.PLAYING&&wantPlay;pauseInternal();save(false);}
    });};
    private boolean takeFocus(){if(hasFocus)return true;if(audio==null)return true;hasFocus=audio.requestAudioFocus(focusChange,AudioManager.STREAM_MUSIC,AudioManager.AUDIOFOCUS_GAIN)==AudioManager.AUDIOFOCUS_REQUEST_GRANTED;return hasFocus;}
    private void abandonFocus(){if(audio!=null){try{audio.abandonAudioFocus(focusChange);}catch(RuntimeException ignored){}}hasFocus=false;}
    private void setupCalls(){
        if(Build.VERSION.SDK_INT>=23&&checkSelfPermission(Manifest.permission.READ_PHONE_STATE)!=PackageManager.PERMISSION_GRANTED)return;
        try{telephony=(TelephonyManager)getSystemService(TELEPHONY_SERVICE);if(telephony==null)return;
            callState(telephony.getCallState());
            calls=new PhoneStateListener(){@Override public void onCallStateChanged(int call,String ignored){if(work!=null)work.post(()->callState(call));}};telephony.listen(calls,PhoneStateListener.LISTEN_CALL_STATE);
        }catch(RuntimeException ignored){}
    }
    private void callState(int call){
        if(call==TelephonyManager.CALL_STATE_RINGING){
            if(!ringing)ringResume=wantPlay&&(state==State.PLAYING||state==State.LOADING);
            ringing=true;pauseInternal();save(false);
        }else if(call==TelephonyManager.CALL_STATE_OFFHOOK){
            ringing=false;answered=true;ringResume=false;focusResume=false;wantPlay=false;pauseInternal();save(false);
        }else if(call==TelephonyManager.CALL_STATE_IDLE){
            boolean resume=ringResume&&!answered&&wantPlay;ringing=false;ringResume=false;answered=false;if(resume)startPlay();
        }
    }
    static long prepareLimitMs(boolean local,boolean video){return local?25000L:video?150000L:90000L;}
    static long seekLimitMs(boolean local){return local?3000L:30000L;}
    private void start(Spec request){start(request,false);}
    private void start(Spec request,boolean force){
        if(destroyed)return;
        if(!force&&request.same(spec)&&(state==State.PLAYING||state==State.PAUSED||state==State.LOADING)){publish();updateNotification();return;}
        save(false);releasePlayer();clearSleep();speedPercent=100;surfaceResume=-1;spec=request;generation=SystemClock.elapsedRealtimeNanos();if(generation==0)generation=1;
        final long token=generation;prepared=false;seeking=false;queuedSeek=-1;seekSequence++;wantPlay=!answered;focusResume=false;ringResume=ringing&&wantPlay;state=State.LOADING;buffering=false;errorReason="";duration=0;width=0;height=0;rendered=false;videoUnconfirmed=false;frameCheckDone=false;playStart=0;bufferStart=0;diagnosticTick=0;
        PlaybackDiagnostics.add("start video="+request.video+" live="+request.live+" local="+request.local+" quality="+request.quality+" archive_route="+request.archiveRoute+(!request.live&&!request.local&&request.video?" source_kind="+Provider.recordedSourceKind(request.source):""));
        Integer immediate;
        synchronized(recentPositions){immediate=recentPositions.get(request.key);}
        final int hostedResume=request.requestedPosition;request.requestedPosition=-1;
        pos=request.live?0:hostedResume>=0?hostedResume:immediate!=null?immediate:store.position(request.key,request.display(),request.local);lastSaved=-1;lastSave=0;publish();updateNotification();
        String stage="decoder setup";
        try{
            player=new MediaPlayer();MediaPlayer p=player;
            if(Build.VERSION.SDK_INT>=21)p.setAudioAttributes(new AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA).setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build());else p.setAudioStreamType(AudioManager.STREAM_MUSIC);
            if(request.video&&surface!=null)p.setDisplay(surface);
            p.setOnVideoSizeChangedListener((m,w,h)->{if(matches(m,token)){width=w;height=h;PlaybackDiagnostics.add("video_size="+w+"x"+h+" resolution="+PlaybackPolicy.resolution(w,h));publish();}});
            p.setOnPreparedListener(m->{if(!matches(m,token))return;clearPrepareWatchdog();prepared=true;buffering=false;PlaybackDiagnostics.add("prepared");PlaybackDiagnostics.add(PlaybackDiagnostics.tracks(m));
                try{duration=Math.max(0,m.getDuration());int saved=pos;pos=hostedResume>=0&&duration>0?Math.min(hostedResume,Math.max(0,duration-1)):PlaybackPolicy.startupPosition(request.live,request.video,request.local,saved,duration);if(hostedResume>=0)PlaybackDiagnostics.add("hosted_return_resume target_ms="+pos);
                    if(saved!=pos)PlaybackDiagnostics.add("startup_resume_skipped saved_ms="+saved+" start_ms="+pos);
                    if(!request.live&&pos>0&&duration>0){PlaybackDiagnostics.add("startup_resume_exact target_ms="+pos);seek(pos);}}
                catch(RuntimeException err){duration=0;pos=0;}
                if(wantPlay&&!seeking&&!ringing&&!answered)startPlay();else if(!wantPlay||ringing||answered){state=State.PAUSED;publish();updateNotification();}work.removeCallbacks(tick);work.post(tick);
            });
            p.setOnSeekCompleteListener(m->{if(matches(m,token))completeSeek();});
            p.setOnCompletionListener(m->{if(!matches(m,token))return;pos=0;wantPlay=false;state=State.COMPLETED;save(true);releasePlayer();publish();abandonFocus();stopForeground(true);});
            p.setOnInfoListener((m,what,extra)->{
                if(matches(m,token)){
                    if(what==MediaPlayer.MEDIA_INFO_BUFFERING_START){buffering=true;bufferStart=SystemClock.elapsedRealtime();PlaybackDiagnostics.add("buffer_start");publish();}
                    else if(what==MediaPlayer.MEDIA_INFO_BUFFERING_END){buffering=false;PlaybackDiagnostics.add("buffer_end duration_ms="+(bufferStart==0?0:SystemClock.elapsedRealtime()-bufferStart));bufferStart=0;publish();}
                    else if(what==MediaPlayer.MEDIA_INFO_VIDEO_RENDERING_START){rendered=true;videoUnconfirmed=false;PlaybackDiagnostics.add("first_video_frame");PlaybackDiagnostics.add(PlaybackDiagnostics.metrics(m));publish();}
                    else if(what==MediaPlayer.MEDIA_INFO_VIDEO_NOT_PLAYING){
                        // Vendor decoder may supply no metrics (as on the Flip 2);
                        // retain its explicit missing-picture signal without an automatic restart.
                        if(spec.video&&!rendered){videoUnconfirmed=true;frameCheckDone=true;}
                        PlaybackDiagnostics.add("video_not_playing info="+extra+" size="+width+"x"+height+" resolution="+PlaybackPolicy.resolution(width,height)+" first_frame_confirmed="+rendered);publish();}
                }
                return false;
            });
            p.setOnErrorListener((m,what,extra)->{if(matches(m,token)){
                PlaybackDiagnostics.add("error code="+what+"/"+extra);PlaybackDiagnostics.add(PlaybackDiagnostics.metrics(m));
                String reason=extra==MediaPlayer.MEDIA_ERROR_IO?"io":extra==MediaPlayer.MEDIA_ERROR_TIMED_OUT?"timeout":
                    extra==MediaPlayer.MEDIA_ERROR_UNSUPPORTED?"unsupported":extra==MediaPlayer.MEDIA_ERROR_MALFORMED?"malformed":
                    what==MediaPlayer.MEDIA_ERROR_SERVER_DIED?"decoder":"playback";
                error(diagnosticReason(request,reason,prepared?"playback":"prepare callback","MediaPlayer "+what+"/"+extra));
            }return true;});
            stage="setDataSource";p.setDataSource(request.source);stage="prepareAsync";p.prepareAsync();
            // Bounded preparation only: once prepared, Android controls streaming buffers.
            // Do not delay successful onPrepared, and never expire an already working decoder.
            prepareWatchdog=()->{if(matches(p,token)&&!prepared&&state==State.LOADING)error(diagnosticReason(request,"timeout","prepare watchdog","deadline "+prepareLimitMs(request.local,request.video)+"ms"));};
            work.postDelayed(prepareWatchdog,prepareLimitMs(request.local,request.video));
        }catch(Exception e){error(diagnosticReason(request,"playback",stage,e.getClass().getSimpleName()));}
    }
    static String diagnosticReason(Spec request,String reason,String stage,String code){
        if(request==null||!request.live||request.local)return reason;
        String transport=LiveHls.allowed(request.source)?"HTTPS HLS":"HTTP";
        return reason+"|"+transport+" / "+(LiveHls.supported(request.key)?"alias":"other")+" / "+stage+" / "+code;
    }
    private boolean matches(MediaPlayer p,long g){return !destroyed&&p==player&&g==generation;}
    private void error(){error("playback");}
    private void error(String reason){state=State.ERROR;errorReason=reason;buffering=false;wantPlay=false;save(false);releasePlayer();abandonFocus();publish();updateNotification();stopForeground(true);}
    private void startPlay(){
        if(!prepared||player==null||answered||ringing||seeking&&state==State.LOADING)return;
        if(spec.video&&surface==null){state=State.PAUSED;publish();return;}
        if(!takeFocus()){state=State.PAUSED;publish();return;}
        try{player.start();if(playStart==0){playStart=SystemClock.elapsedRealtime();playPosition=pos;}if(!spec.video&&!spec.live&&Build.VERSION.SDK_INT>=23&&speedPercent!=100)applySpeed();state=State.PLAYING;publish();updateNotification();}catch(RuntimeException e){error();}
    }
    private void pauseInternal(){
        if(!prepared||player==null)return;
        try{if(player.isPlaying())player.pause();if(!seeking&&pendingSeek<0)pos=Math.max(0,player.getCurrentPosition());state=State.PAUSED;publish();updateNotification();}catch(RuntimeException ignored){}
    }
    private void seek(int value){
        if(!prepared||player==null||spec.live||duration<=0)return;
        pos=Math.max(0,Math.min(duration-1,value));publish();
        // Accumulate quick physical taps without starting a network request for each.
        if(!spec.local&&spec.video&&state!=State.LOADING){
            pendingSeek=pos;queuedSeek=-1;work.removeCallbacks(commitSeek);work.postDelayed(commitSeek,180);publish();return;
        }
        if(seeking){queuedSeek=pos;return;}beginSeek(pos);
    }
    private void beginSeek(int value){
        if(player==null)return;
        try{seeking=true;seekStart=SystemClock.elapsedRealtime();long seq=++seekSequence;
            // Restore 0.1.2 precision; there is no device evidence a keyframe-only
            // seek is faster here. Coalescing rapid user taps still avoids duplicate seeks.
            PlaybackDiagnostics.add("seek_start target_ms="+value+" mode=exact");
            if(Build.VERSION.SDK_INT>=26)player.seekTo((long)value,MediaPlayer.SEEK_CLOSEST);else player.seekTo(value);publish();
            work.postDelayed(()->{if(seeking&&seq==seekSequence){PlaybackDiagnostics.add("seek_watchdog");completeSeek();}},seekLimitMs(spec.local));
        }catch(RuntimeException e){seeking=false;queuedSeek=-1;PlaybackDiagnostics.add("seek_exception");if(wantPlay&&state==State.LOADING)startPlay();publish();}
    }
    private void completeSeek(){
        if(!seeking||player==null)return;seeking=false;PlaybackDiagnostics.add("seek_end duration_ms="+(SystemClock.elapsedRealtime()-seekStart));
        if(pendingSeek>=0)return;
        if(queuedSeek>=0){int next=queuedSeek;queuedSeek=-1;beginSeek(next);return;}
        if(wantPlay&&state==State.LOADING){if(ringing||answered)state=State.PAUSED;else startPlay();}publish();
    }
    private void publish(){snapshot=new Snapshot(generation,spec,state,pos,duration,prepared&&spec!=null&&!spec.live&&duration>0,width,height,buffering||seeking||pendingSeek>=0,errorReason,videoUnconfirmed);}
    private final Runnable tick=new Runnable(){public void run(){if(destroyed||!prepared||player==null)return;
      try{if(!seeking&&pendingSeek<0)pos=Math.max(0,player.getCurrentPosition());if(duration<=0&&!spec.live)duration=Math.max(0,player.getDuration());
        if(spec.video&&!rendered&&!frameCheckDone&&state==State.PLAYING&&!buffering&&!seeking&&pendingSeek<0&&surface!=null&&playStart>0&&SystemClock.elapsedRealtime()-playStart>=10000&&pos-playPosition>=3000){
            // No rendering callback is evidence of an unconfirmed picture, not proof of black output.
            frameCheckDone=true;videoUnconfirmed=videoUnconfirmed||PlaybackDiagnostics.noDecodedFrames(player);PlaybackDiagnostics.add("video_frame_unconfirmed position_ms="+pos);PlaybackDiagnostics.add(PlaybackDiagnostics.tracks(player));PlaybackDiagnostics.add(PlaybackDiagnostics.metrics(player));
        }
        if(spec.video&&state==State.PLAYING&&SystemClock.elapsedRealtime()-diagnosticTick>=15000){
            diagnosticTick=SystemClock.elapsedRealtime();PlaybackDiagnostics.add("sample pos_ms="+pos+" size="+width+"x"+height+" surface="+(surface!=null)+" rendered_callback="+rendered+" buffering="+buffering+" buffer_elapsed_ms="+(bufferStart==0?0:SystemClock.elapsedRealtime()-bufferStart));PlaybackDiagnostics.add(PlaybackDiagnostics.metrics(player));
        }
        publish();if(state==State.PLAYING&&SystemClock.uptimeMillis()-lastSave>=30000)save(false);}
      catch(RuntimeException ignored){}work.postDelayed(this,state==State.PLAYING?500:1500);
    }};
    private void save(boolean completed){
        if(spec==null||spec.live||!prepared&&!completed)return;
        int value=completed||duration>0&&duration-pos<=10000?0:Math.max(0,pos);
        if(value==lastSaved)return;lastSaved=value;lastSave=SystemClock.uptimeMillis();String key=spec.key,display=spec.display();
        synchronized(recentPositions){recentPositions.put(key,value);}
        final Spec saved=spec;final int savedDuration=duration;try{disk.execute(()->{try{store.savePosition(key,display,value);}catch(Exception ignored){}new ListeningHistory(store.ctx).save(saved,value,savedDuration);});}catch(RejectedExecutionException ignored){}
    }
    private void applySpeed(){try{player.setPlaybackParams(player.getPlaybackParams().setSpeed(speedPercent/100f));}catch(RuntimeException unsupported){speedPercent=100;}}
    private void clearSleep(){if(sleepAction!=null&&work!=null)work.removeCallbacks(sleepAction);sleepAction=null;}
    private void clearPrepareWatchdog(){if(work!=null&&prepareWatchdog!=null)work.removeCallbacks(prepareWatchdog);prepareWatchdog=null;}
    private void releasePlayer(){clearPrepareWatchdog();if(work!=null)work.removeCallbacks(commitSeek);pendingSeek=-1;if(work!=null)work.removeCallbacks(tick);MediaPlayer p=player;player=null;prepared=false;seeking=false;queuedSeek=-1;seekSequence++;if(p!=null){try{p.reset();}catch(Exception ignored){}try{p.release();}catch(Exception ignored){}}}
    static void command(long id,String name,int amount){PlaybackService s=instance;if(s!=null&&s.work!=null)s.work.post(()->s.act(id,name,amount));}
    private void act(long id,String name,int amount){
        if(destroyed||id!=generation||spec==null)return;
        if(name.matches("toggle|speed|sleep|seek|jump|pause-video|recover-video|retry|stop"))PlaybackDiagnostics.add("playback command="+name);
        if(name.equals("toggle")){if(state==State.ERROR||state==State.COMPLETED){start(spec);mainForeground();return;}wantPlay=!wantPlay;focusResume=false;ringResume=false;
            if(wantPlay)startPlay();else{pauseInternal();save(false);}return;}
        if(name.equals("speed")&&Build.VERSION.SDK_INT>=23&&!spec.video&&!spec.live&&amount>=75&&amount<=200){speedPercent=amount;if(state==State.PLAYING&&prepared)applySpeed();return;}
        if(name.equals("sleep")&&!spec.video){clearSleep();if(amount>0&&amount<=120){final long token=generation;sleepAction=()->{if(generation==token){wantPlay=false;focusResume=false;ringResume=false;pauseInternal();save(false);}sleepAction=null;};work.postDelayed(sleepAction,amount*60000L);}return;}
        if(name.equals("seek"))seek(amount);
        else if(name.equals("jump"))seek(pos+amount);
        else if(name.equals("pause-video")&&spec.video){wantPlay=false;pauseInternal();save(false);}
        else if(name.equals("recover-video")&&spec.video){
            // User-requested only; try a fresh decoder with existing source and seek position.
            PlaybackDiagnostics.add("manual_video_recovery");boolean resume=wantPlay;
            save(false);start(spec,true);wantPlay=resume;mainForeground();
        }
        else if(name.equals("retry")){boolean resume=wantPlay||state==State.ERROR||state==State.COMPLETED;start(spec,true);wantPlay=resume;mainForeground();}
        else if(name.equals("stop")){pauseInternal();save(false);wantPlay=false;state=State.STOPPED;releasePlayer();publish();abandonFocus();stopForeground(true);stopSelf();}
    }
    private void mainForeground(){if(spec!=null)startForeground(NOTIFY_ID,notification(spec,state,generation));}
    static void attachSurface(long token,SurfaceHolder h){
        PlaybackService s=instance;if(s!=null&&s.work!=null)s.work.post(()->{
            if(token<s.surfaceToken||h==null&&s.surfaceToken!=token)return;if(s.surfaceToken==token&&s.surface==h)return;
            if(h==null&&s.surface!=null&&s.prepared&&s.spec!=null&&s.spec.video&&!s.spec.live&&s.duration>0){
                // A genuine vendor surface recreation must not reset a seekable session.
                // Snapshot position before detaching; keep the same decoder and user pause state.
                try{s.surfaceResume=s.seeking?s.pos:Math.max(s.pos,s.player.getCurrentPosition());s.surfaceResumeGeneration=s.generation;}catch(RuntimeException ignored){}
            }
            s.surface=h;s.surfaceToken=token;
            if(s.player!=null&&s.spec!=null&&s.spec.video){try{
                s.player.setDisplay(h);PlaybackDiagnostics.add("surface "+(h==null?"detached":"attached"));
                if(h!=null&&s.surfaceResume>=0&&s.surfaceResumeGeneration==s.generation&&s.prepared&&!s.spec.live){
                    int saved=s.surfaceResume;s.surfaceResume=-1;int actual=Math.max(0,s.player.getCurrentPosition());
                    if(!s.seeking&&actual+1500<saved)s.seek(saved);
                }
                if(h!=null&&s.wantPlay&&s.state==State.PAUSED)s.startPlay();
            }catch(RuntimeException ignored){}}
        });
    }
    @Override public IBinder onBind(Intent i){return null;}
    @Override public void onDestroy(){
        PlaybackDiagnostics.add("playback service destroyed");PlaybackDiagnostics.checkpoint();destroyed=true;if(telephony!=null&&calls!=null)try{telephony.listen(calls,PhoneStateListener.LISTEN_NONE);}catch(RuntimeException ignored){}
        if(work!=null)work.post(()->{clearSleep();save(false);releasePlayer();abandonFocus();if(instance==this){instance=null;if(snapshot.state!=State.COMPLETED&&snapshot.state!=State.ERROR)snapshot=Snapshot.empty();}thread.quitSafely();});
        stopForeground(true);super.onDestroy();
    }
}
