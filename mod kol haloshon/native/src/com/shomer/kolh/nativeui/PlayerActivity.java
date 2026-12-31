package com.shomer.kolh.nativeui;
import android.app.*;
import android.content.*;
import android.content.pm.ActivityInfo;
import android.content.res.Configuration;
import android.graphics.Color;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.io.IOException;
import java.util.Locale;

public final class PlayerActivity extends Activity {
    private final Handler main=new Handler(Looper.getMainLooper());
    private PlaybackService.Spec expected;private Look look;private boolean full,landscape,closed,started,he,routeSwitching;
    private TextView title,sub,state,times,softCenter;private SeekBar progress;private LinearLayout controls,root,body,bar;private SurfaceView surface;private FrameLayout videoFrame;private SurfaceHolder attached;private long surfaceToken;
    private long id;private int pressed=-1,pressedDevice;private long pressedId,pressedTime;private int screenEpoch,keyEpoch;
    private boolean holding;private long touchSession;private int preview=-1;private long holdStarted;
    private final Runnable holdTick=new Runnable(){public void run(){
        PlaybackService.Snapshot ss=PlaybackService.snapshot;
        if(!validSeekPress(ss)){cancelPress();return;}
        if(!holding){holding=true;holdStarted=SystemClock.uptimeMillis();preview=ss.pos;advancePreview(25000);}
        else{long elapsed=SystemClock.uptimeMillis()-holdStarted;advancePreview(elapsed<1200?5000:elapsed<3000?10000:30000);}
        renderState();main.postDelayed(this,220);
    }};
    private final Runnable update=new Runnable(){public void run(){if(closed||!started)return;renderState();main.postDelayed(this,300);}};
    private String t(String en,String heb){return he?heb:en;}
    @Override public void onCreate(Bundle b){
        setTheme(Look.activityTheme(this));super.onCreate(b);PlaybackDiagnostics.init(this);PlaybackDiagnostics.add("native player created");requestWindowFeature(Window.FEATURE_NO_TITLE);TclMenuBar.beforeContent(this);getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);setVolumeControlStream(android.media.AudioManager.STREAM_MUSIC);
        he=Boolean.TRUE.equals(new LegacyStore(this).app.UseHebrew());Intent i=getIntent();
        if(i.getBooleanExtra("return",false)){expected=PlaybackService.snapshot.spec;if(expected==null){finish();return;}}
        else try{expected=PlaybackService.Spec.get(i);Intent svc=new Intent(this,PlaybackService.class).putExtras(i.getExtras());
            if(Build.VERSION.SDK_INT>=26)startForegroundService(svc);else startService(svc);
        }catch(Exception e){Toast.makeText(this,t("Invalid playback selection","בחירת נגן שגויה"),Toast.LENGTH_SHORT).show();finish();return;}
        if(b!=null){full=b.getBoolean("full");landscape=b.getBoolean("landscape");}
        createView();
    }
    @Override protected void onNewIntent(Intent i){super.onNewIntent(i);if(i.getBooleanExtra("return",false)){PlaybackService.Spec s=PlaybackService.snapshot.spec;if(s!=null&&!s.same(expected)){expected=s;id=0;createView();}}}
    @Override protected void onSaveInstanceState(Bundle b){b.putBoolean("full",full);b.putBoolean("landscape",landscape);super.onSaveInstanceState(b);}
    @Override protected void onStart(){super.onStart();PlaybackDiagnostics.add("native player started");started=true;main.post(update);}
    @Override protected void onStop(){PlaybackDiagnostics.add("native player stopped");PlaybackDiagnostics.checkpoint();started=false;main.removeCallbacks(update);cancelPress();if(expected!=null&&expected.video&&!isChangingConfigurations()&&!closed)PlaybackService.command(id,"pause-video",0);super.onStop();}
    @Override protected void onDestroy(){PlaybackDiagnostics.add("native player destroyed");closed=true;main.removeCallbacksAndMessages(null);PlaybackService.attachSurface(surfaceToken,null);super.onDestroy();}
    @Override public void onConfigurationChanged(Configuration c){super.onConfigurationChanged(c);cancelPress();screenEpoch++;applyLayout();}
    private void createView(){
        if(expected==null)return;screenEpoch++;cancelPress();PlaybackService.attachSurface(surfaceToken,null);attached=null;surfaceToken=SystemClock.elapsedRealtimeNanos();final long token=surfaceToken;
        look=new Look(this);look.systemBars(this);root=look.vertical();root.setFocusableInTouchMode(true);body=look.vertical();
        title=look.label(expected.title,15,look.text,true);title.setPadding(look.dp(8),look.dp(4),look.dp(8),look.dp(2));title.setMaxLines(expected.video?1:2);title.setEllipsize(android.text.TextUtils.TruncateAt.END);
        sub=look.label(expected.subtitle,11,look.secondary,false);sub.setPadding(look.dp(8),0,look.dp(8),look.dp(3));sub.setMaxLines(1);sub.setEllipsize(android.text.TextUtils.TruncateAt.END);
        if(expected.video){
            root.addView(title);root.addView(sub);root.addView(body,new LinearLayout.LayoutParams(-1,0,1));
            surface=new SurfaceView(this);surface.setFocusable(false);surface.getHolder().addCallback(new SurfaceHolder.Callback(){
                public void surfaceCreated(SurfaceHolder h){if(surfaceToken!=token)return;attached=h;PlaybackService.attachSurface(token,h);}
                public void surfaceChanged(SurfaceHolder h,int f,int w,int hgt){if(surfaceToken==token){attached=h;PlaybackService.attachSurface(token,h);}}
                public void surfaceDestroyed(SurfaceHolder h){if(surfaceToken==token)attached=null;PlaybackService.attachSurface(token,null);}
            });
            videoFrame=new FrameLayout(this);videoFrame.setBackgroundColor(Color.BLACK);FrameLayout.LayoutParams vp=new FrameLayout.LayoutParams(-1,-1,Gravity.CENTER);videoFrame.addView(surface,vp);
            body.addView(videoFrame,new LinearLayout.LayoutParams(-1,0,1));root.setBackgroundColor(look.page);
        }else{
            TextView glyph=look.label("♫",38,look.accent,true);glyph.setGravity(Gravity.CENTER);glyph.setContentDescription(t("Audio","אודיו"));root.addView(title);root.addView(sub);root.addView(body,new LinearLayout.LayoutParams(-1,0,1));body.addView(glyph,new LinearLayout.LayoutParams(-1,0,1));
        }
        // Keep status and elapsed/duration on one slim line above the seek bar.
        // No on-screen keypad or instruction overlay competes with the video.
        controls=look.vertical();controls.setPadding(look.dp(6),look.dp(1),look.dp(6),look.dp(1));
        LinearLayout statusLine=look.horizontal();statusLine.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        state=look.label("",11,look.accent,true);state.setMaxLines(1);state.setEllipsize(android.text.TextUtils.TruncateAt.END);statusLine.addView(state,new LinearLayout.LayoutParams(0,look.dp(18),1));
        times=look.label("",11,look.text,false);times.setGravity(Gravity.RIGHT|Gravity.CENTER_VERTICAL);times.setSingleLine(true);statusLine.addView(times,new LinearLayout.LayoutParams(-2,look.dp(18)));
        controls.addView(statusLine,new LinearLayout.LayoutParams(-1,-2));
        // Original player had a directly draggable seek bar; preserve optional touch
        // interaction without giving it focus or introducing a persistent key hint.
        progress=new SeekBar(this);progress.setMax(1000);progress.setFocusable(false);
        progress.setPadding(look.dp(2),0,look.dp(2),0);progress.setThumb(null);
        progress.setProgressTintList(android.content.res.ColorStateList.valueOf(look.accent));
        progress.setProgressBackgroundTintList(android.content.res.ColorStateList.valueOf(look.secondary));
        progress.setOnTouchListener((v,event)->{if(event.getActionMasked()==MotionEvent.ACTION_CANCEL){touchSession=0;preview=-1;renderState();}return false;});
        progress.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener(){
            public void onStartTrackingTouch(SeekBar b){cancelPress();PlaybackService.Snapshot ss=PlaybackService.snapshot;if(ss.id==id&&ss.seekable)touchSession=id;}
            public void onProgressChanged(SeekBar b,int value,boolean fromUser){
                PlaybackService.Snapshot ss=PlaybackService.snapshot;if(fromUser&&touchSession!=0&&touchSession==ss.id&&ss.seekable){preview=(int)Math.min(ss.duration-1,(long)ss.duration*value/1000);renderState();}
            }
            public void onStopTrackingTouch(SeekBar b){long session=touchSession;int target=preview;touchSession=0;preview=-1;if(session!=0&&session==id&&target>=0)act("seek",target);renderState();}
        });
        controls.addView(progress,new LinearLayout.LayoutParams(-1,look.dp(12)));
        body.addView(controls,new LinearLayout.LayoutParams(-1,-2));
        bar=look.horizontal();bar.setBackgroundColor(look.bar);bar.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
        bar.addView(look.soft(t("Options","אפשרויות"),this::options),new LinearLayout.LayoutParams(0,look.dp(27),1));
        softCenter=look.soft(t("OK","אישור"),()->act("toggle",0));bar.addView(softCenter,new LinearLayout.LayoutParams(0,look.dp(27),1));
        bar.addView(look.soft(t("Back","חזור"),this::backPlayer),new LinearLayout.LayoutParams(0,look.dp(27),1));root.addView(bar);
        root.setContentDescription(t("Player. OK play or pause. Left right seek. Options and Back.","נגן. אישור לנגינה והשהיה. שמאל ימין לדילוג. אפשרויות וחזרה."));setContentView(root);TclMenuBar.afterContent(this);root.requestFocus();applyLayout();renderState();
    }
    // Keep the existing SurfaceView attached. Fullscreen and orientation change layout only;
    // never reconstruct the player hierarchy or release/restart the MediaPlayer.
    private void applyLayout(){
        if(root==null)return;
        boolean wide=getResources().getConfiguration().orientation==Configuration.ORIENTATION_LANDSCAPE;
        boolean immersive=expected.video&&full;
        title.setVisibility(immersive||wide&&expected.video?View.GONE:View.VISIBLE);sub.setVisibility(expected.video?View.GONE:View.VISIBLE);
        controls.setVisibility(View.VISIBLE);bar.setVisibility(View.VISIBLE);
        if(expected.video){
            body.setOrientation(LinearLayout.VERTICAL);
            videoFrame.setLayoutParams(new LinearLayout.LayoutParams(-1,0,1));
            controls.setLayoutParams(new LinearLayout.LayoutParams(-1,-2));
        }
        if(immersive){getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN,WindowManager.LayoutParams.FLAG_FULLSCREEN);
            getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_FULLSCREEN|View.SYSTEM_UI_FLAG_HIDE_NAVIGATION|View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
        }else{getWindow().clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);look.systemBars(this);}
        root.requestLayout();renderState();
    }
    private boolean seekKey(int code){return code==KeyEvent.KEYCODE_DPAD_LEFT||code==KeyEvent.KEYCODE_DPAD_RIGHT;}
    private boolean validSeekPress(PlaybackService.Snapshot ss){return started&&!closed&&seekKey(pressed)&&pressedId==ss.id&&keyEpoch==screenEpoch&&ss.seekable;}
    private void advancePreview(int amount){
        PlaybackService.Snapshot ss=PlaybackService.snapshot;int direction=pressed==KeyEvent.KEYCODE_DPAD_LEFT?-1:1;
        preview=(int)Math.max(0,Math.min((long)Math.max(0,ss.duration-1),(long)preview+direction*amount));
    }
    private void cancelPress(){main.removeCallbacks(holdTick);pressed=-1;holding=false;touchSession=0;preview=-1;}
    @Override public void onWindowFocusChanged(boolean focus){super.onWindowFocusChanged(focus);if(!focus)cancelPress();else if(look!=null&&expected!=null){applyLayout();TclMenuBar.afterContent(this);}}
    private String clock(int ms){long v=Math.max(0,ms)/1000;return v>=3600?String.format(Locale.ROOT,"%d:%02d:%02d",v/3600,v/60%60,v%60):String.format(Locale.ROOT,"%02d:%02d",v/60,v%60);}
    private void renderState(){
        if(expected==null||state==null)return;PlaybackService.Snapshot ss=PlaybackService.snapshot;
        if(ss.spec==null||!expected.same(ss.spec)){state.setText(t("Connecting…","מתחבר…"));return;}
        id=ss.id;
        if(attached!=null&&expected.video){PlaybackService.attachSurface(surfaceToken,attached);if(videoFrame!=null&&ss.width>0&&ss.height>0&&videoFrame.getWidth()>0&&videoFrame.getHeight()>0){
            float scale=Math.min(videoFrame.getWidth()/(float)ss.width,videoFrame.getHeight()/(float)ss.height);int w=Math.round(ss.width*scale),h=Math.round(ss.height*scale);
            android.view.ViewGroup.LayoutParams current=surface.getLayoutParams();if(current.width!=w||current.height!=h)surface.setLayoutParams(new FrameLayout.LayoutParams(w,h,Gravity.CENTER));
        }}
        String status;
        switch(ss.state){case PLAYING:status=ss.buffering?t("Buffering…","טוען…"):ss.videoUnconfirmed?t("Picture unconfirmed","תמונה לא אומתה"):t("Playing","מנגן");break;case PAUSED:status=t("Paused","מושהה");break;case ERROR:status=Provider.ARCHIVE_STANDARD.equals(expected.archiveRoute)?t("Standard failed","המקור הרגיל נכשל"):errorLabel(ss.errorReason);break;case COMPLETED:status=t("Finished","הסתיים");break;case STOPPED:status=t("Stopped","נעצר");break;default:status=t("Buffering…","טוען…");}
        String mode=expected.local?t("OFFLINE","ללא רשת"):expected.live?t("LIVE","חי"):expected.video?t("VIDEO","וידאו"):t("AUDIO","אודיו");
        state.setText(preview>=0?t("Seeking…","מדלג…"):mode+" • "+status);progress.setVisibility(ss.seekable?View.VISIBLE:View.GONE);
        String play=ss.state==PlaybackService.State.PLAYING?t("Ⅱ Pause","השהה"):ss.state==PlaybackService.State.ERROR?t("↻ Retry","נסה שוב"):t("▶ Play","נגן");
        softCenter.setText(play);
        if(ss.seekable){int shown=preview>=0?preview:ss.pos;progress.setProgress((int)Math.min(1000,(long)shown*1000/Math.max(1,ss.duration)));times.setText(clock(shown)+"   /   "+clock(ss.duration));}
        else times.setText(expected.live?t("Live stream","שידור חי"):clock(ss.pos));
    }
    private String errorLabel(String reason){
        switch(reason.split("\\|",2)[0]){
            case "timeout":return t("Timed out","תם זמן ההמתנה");
            case "io":return t("Connection error","שגיאת חיבור");
            case "unsupported":return t("Unsupported media","סוג מדיה לא נתמך");
            case "malformed":return t("Invalid media","מדיה לא תקינה");
            case "decoder":return t("Decoder error","שגיאת פענוח");
            default:return t("Unavailable","לא זמין");
        }
    }
    private String errorDetails(String reason){
        int at=reason.indexOf('|');return (Provider.ARCHIVE_STANDARD.equals(expected.archiveRoute)?t("Standard source failed","המקור הרגיל נכשל")+"\n":"")+errorLabel(reason)+(expected.live&&at>=0?"\n"+reason.substring(at+1):"");
    }
    private void act(String action,int amount){
        if(id==0)return;
        PlaybackService.Snapshot ss=PlaybackService.snapshot;
        // If Android killed the non-foreground service after an error/completion,
        // a deliberate Retry/Replay must still work with the authorized selection.
        if(PlaybackService.instance==null&&expected!=null&&expected.same(ss.spec)&&ss.id==id&&
                (action.equals("toggle")||action.equals("retry")||action.equals("recover-video"))&&
                (ss.state==PlaybackService.State.ERROR||ss.state==PlaybackService.State.COMPLETED)){
            Intent i=new Intent(this,PlaybackService.class).putExtra("source",expected.source).putExtra("key",expected.key)
                .putExtra("title",expected.title).putExtra("subtitle",expected.subtitle).putExtra("video",expected.video)
                .putExtra("archive",expected.archive).putExtra("hd",expected.hd).putExtra("live",expected.live).putExtra("local",expected.local).putExtra("quality",expected.quality).putExtra("archiveRoute",expected.archiveRoute).putExtra("publicNumericReplay",expected.publicNumericReplay).putExtra("replayVideo",expected.replayVideo);
            id=0;cancelPress();
            try{if(Build.VERSION.SDK_INT>=26)startForegroundService(i);else startService(i);}
            catch(RuntimeException e){Toast.makeText(this,t("Playback unavailable","הנגן אינו זמין"),Toast.LENGTH_SHORT).show();}
            return;
        }
        PlaybackService.command(id,action,amount);
    }
    private boolean mapped(int code){return code==KeyEvent.KEYCODE_SOFT_LEFT||code==KeyEvent.KEYCODE_F1||code==KeyEvent.KEYCODE_MENU||code==KeyEvent.KEYCODE_SOFT_RIGHT||code==KeyEvent.KEYCODE_F2||code==KeyEvent.KEYCODE_DPAD_CENTER||code==KeyEvent.KEYCODE_ENTER||code==KeyEvent.KEYCODE_NUMPAD_ENTER||code==KeyEvent.KEYCODE_DPAD_LEFT||code==KeyEvent.KEYCODE_DPAD_RIGHT||code==KeyEvent.KEYCODE_DPAD_UP||code==KeyEvent.KEYCODE_DPAD_DOWN;}
    @Override public boolean dispatchKeyEvent(KeyEvent e){if(mapped(e.getKeyCode())){if(e.getAction()==KeyEvent.ACTION_DOWN)return onKeyDown(e.getKeyCode(),e);if(e.getAction()==KeyEvent.ACTION_UP)return onKeyUp(e.getKeyCode(),e);return true;}return super.dispatchKeyEvent(e);}
    @Override public boolean onKeyDown(int code,KeyEvent e){
        if(!mapped(code))return super.onKeyDown(code,e);
        if(e.getRepeatCount()!=0)return true;cancelPress();pressed=code;pressedId=id;keyEpoch=screenEpoch;pressedDevice=e.getDeviceId();pressedTime=e.getDownTime();
        if(seekKey(code)&&validSeekPress(PlaybackService.snapshot))main.postDelayed(holdTick,450);
        return true;
    }
    @Override public boolean onKeyUp(int code,KeyEvent e){
        if(!mapped(code))return super.onKeyUp(code,e);
        boolean same=pressed==code&&pressedDevice==e.getDeviceId()&&pressedTime==e.getDownTime()&&keyEpoch==screenEpoch&&!e.isCanceled();
        boolean transport=pressedId==id;boolean longSeek=holding;int target=preview;cancelPress();
        if(!same)return true;
        if(code==KeyEvent.KEYCODE_SOFT_RIGHT||code==KeyEvent.KEYCODE_F2)backPlayer();
        else if(code==KeyEvent.KEYCODE_SOFT_LEFT||code==KeyEvent.KEYCODE_F1||code==KeyEvent.KEYCODE_MENU)options();
        else if(seekKey(code)){
            PlaybackService.Snapshot ss=PlaybackService.snapshot;
            if(transport&&ss.seekable){if(longSeek&&target>=0)act("seek",target);else act("jump",code==KeyEvent.KEYCODE_DPAD_LEFT?-jumpMillis():jumpMillis());}
            else Toast.makeText(this,t("Seeking unavailable","דילוג אינו זמין"),Toast.LENGTH_SHORT).show();
        }else if(code==KeyEvent.KEYCODE_DPAD_UP&&expected.video)fullscreen();
        else if(code==KeyEvent.KEYCODE_DPAD_DOWN&&expected.video)rotate();
        else if(transport&&(code==KeyEvent.KEYCODE_DPAD_CENTER||code==KeyEvent.KEYCODE_ENTER||code==KeyEvent.KEYCODE_NUMPAD_ENTER)){act("toggle",0);}
        renderState();return true;
    }
    private void fullscreen(){if(expected.video){cancelPress();screenEpoch++;full=!full;applyLayout();}}
    private void rotate(){if(expected.video){cancelPress();landscape=getResources().getConfiguration().orientation!=Configuration.ORIENTATION_LANDSCAPE;setRequestedOrientation(landscape?ActivityInfo.SCREEN_ORIENTATION_LANDSCAPE:ActivityInfo.SCREEN_ORIENTATION_PORTRAIT);}}
    private void backPlayer(){if(full)fullscreen();else exitPlayer();}
    private int jumpMillis(){int seconds=getSharedPreferences("ShomerNative",0).getInt("jumpSeconds",25);return Math.max(5,Math.min(120,seconds))*1000;}
    private void choices(String title,String[] labels,int[] values,String action){new AlertDialog.Builder(this,look.dialogTheme()).setTitle(title).setItems(labels,(d,w)->act(action,values[w])).setNegativeButton(t("Back","חזור"),null).show();}
    private void options(){
        PlaybackService.Snapshot ss=PlaybackService.snapshot;java.util.List<String> items=new java.util.ArrayList<>();java.util.List<Runnable> actions=new java.util.ArrayList<>();
        items.add(t("Play / Pause","נגן / השהה"));actions.add(()->act("toggle",0));
        items.add(t("Export diagnostics","ייצוא אבחון"));actions.add(this::exportDiagnostics);
        if(expected.live&&LiveHls.matches(expected.source,expected.key,expected.video)||expected.recordedHostedEligible()){items.add(t("Open hosted player","פתח נגן מקורי"));actions.add(this::openHostedFallback);}
        if(expected.archiveVideoAlternate()){
            if(!Provider.ARCHIVE_STANDARD.equals(expected.archiveRoute)){items.add(t("Try standard video route","נסה נתיב וידאו רגיל"));actions.add(()->switchArchiveVideo(Provider.ARCHIVE_STANDARD));}
            if(!Provider.ARCHIVE_NATIVE.equals(expected.archiveRoute)){items.add(t("Try provider resolver","נסה מקור שרת"));actions.add(()->switchArchiveVideo(Provider.ARCHIVE_NATIVE));}
            if(expected.archive&&expected.hd&&!Provider.ARCHIVE_HD.equals(expected.archiveRoute)){items.add(t("Try HD compatibility route","נסה נתיב תואם HD"));actions.add(()->switchArchiveVideo(Provider.ARCHIVE_HD));}
        }
        if(ss.seekable){items.add(t("Go to time","דלג לזמן"));actions.add(this::seekDialog);items.add(t("Start over","התחל מחדש"));actions.add(()->act("seek",0));}
        if(expected.video){items.add(t("Recover video","שחזר וידאו"));actions.add(()->act("recover-video",0));items.add(t("Full screen","מסך מלא"));actions.add(this::fullscreen);items.add(t("Rotate","סובב"));actions.add(this::rotate);}
        if(!expected.video){
            if(!expected.live&&Build.VERSION.SDK_INT>=23){items.add(t("Playback speed","מהירות נגינה"));actions.add(()->choices(t("Playback speed","מהירות נגינה"),new String[]{"0.75×","1×","1.25×","1.5×","1.75×","2×"},new int[]{75,100,125,150,175,200},"speed"));}
            items.add(t("Sleep timer","טיימר שינה"));actions.add(()->choices(t("Sleep timer","טיימר שינה"),new String[]{t("Off","כבוי"),"15 min","30 min","45 min","60 min","90 min"},new int[]{0,15,30,45,60,90},"sleep"));
            items.add(t("Browse while playing","עיון בזמן נגינה"));actions.add(()->{closed=true;finish();});
        }
        if(expected.live){items.add(t("Retry stream","נסה שידור שוב"));actions.add(()->act("retry",0));}
        items.add(t("Details","פרטים"));actions.add(()->new AlertDialog.Builder(this,look.dialogTheme()).setTitle(expected.title).setMessage(expected.subtitle+"\n"+(ss.state==PlaybackService.State.ERROR?errorDetails(ss.errorReason):ss.seekable?clock(ss.duration):"")+videoDetails(ss)+(expected.live&&expected.video?"\n"+t("Quality: ","איכות: ")+(expected.quality.equals("low")?t("Low","נמוכה"):expected.quality.equals("high")?t("High","גבוהה"):t("Automatic","אוטומטית")):"")).setPositiveButton(t("OK","אישור"),null).show());
        items.add(t("Playback diagnostics","אבחון נגן"));actions.add(this::diagnostics);
        items.add(t("Stop and return","עצור וחזור"));actions.add(this::exitPlayer);
        new AlertDialog.Builder(this,look.dialogTheme()).setTitle(t("Player options","אפשרויות נגן")).setItems(items.toArray(new String[0]),(d,w)->actions.get(w).run()).setNegativeButton(t("Back","חזור"),null).show();
    }
    private String videoDetails(PlaybackService.Snapshot ss){
        if(!expected.video)return "";
        String route=Provider.ARCHIVE_STANDARD.equals(expected.archiveRoute)?t("Standard/direct (server selects quality)","נתיב רגיל (השרת קובע איכות)"):
            Provider.ARCHIVE_HD.equals(expected.archiveRoute)?t("HD compatibility route","נתיב תואם HD"):t("Provider resolver","נתיב שרת");
        return (expected.archiveVideoAlternate()?"\n"+t("Source: ","מקור: ")+route:expected.replayVideo?"\n"+t("Original replay source only","מקור שידור מקורי בלבד"):"")+
            (ss.width>0&&ss.height>0?"\n"+t("Resolution: ","רזולוציה: ")+ss.width+" x "+ss.height:"")+
            (ss.videoUnconfirmed?"\n"+t("Picture unconfirmed. Try an alternate video source.","התמונה לא אומתה. נסה מקור וידאו חלופי."):"");
    }
    private void switchArchiveVideo(String route){
        if(routeSwitching||!expected.archiveVideoAlternate()||Provider.ARCHIVE_HD.equals(route)&&!expected.archive)return;
        final PlaybackService.Snapshot current=PlaybackService.snapshot;
        if(current.spec==null||!expected.same(current.spec)){PlaybackDiagnostics.route("switch from="+expected.archiveRoute+" to="+route+" result=not-ready");return;}
        final PlaybackService.Spec selection=expected;final long session=current.id;
        routeSwitching=true;
        PlaybackDiagnostics.route("switch from="+selection.archiveRoute+" to="+route+" result=attempt");
        Toast.makeText(this,t("Opening alternate source…","פותח מקור חלופי…"),Toast.LENGTH_SHORT).show();
        // One explicit, bounded resolver operation; never cycle through routes
        // automatically, and discard a response to a stale or closed player.
        new Thread(()->{
            try{
                String uri=new Provider().archiveVideoUri(selection.key,selection.hd,route);
                main.post(()->{
                    routeSwitching=false;
                    PlaybackService.Snapshot latest=PlaybackService.snapshot;
                    if(closed||!started||expected!=selection||latest.id!=session||!selection.same(latest.spec)){PlaybackDiagnostics.route("switch to="+route+" result=discarded");return;}
                    if(uri.equals(selection.source)){PlaybackDiagnostics.route("switch to="+route+" result=same-source");Toast.makeText(this,t("Provider returned the same source","השרת החזיר אותו מקור"),Toast.LENGTH_SHORT).show();return;}
                    try{
                        Intent i=new Intent(this,PlayerActivity.class).putExtra("source",uri).putExtra("key",selection.key)
                            .putExtra("title",selection.title).putExtra("subtitle",selection.subtitle).putExtra("video",true)
                            .putExtra("archive",selection.archive).putExtra("hd",selection.hd).putExtra("archiveRoute",route).putExtra("publicNumericReplay",selection.publicNumericReplay).putExtra("replayVideo",selection.replayVideo).putExtra("quality","adaptive");
                        closed=true;cancelPress();startActivity(i);PlaybackDiagnostics.route("switch to="+route+" result=opened");finish();
                    }catch(Exception e){PlaybackDiagnostics.route("switch to="+route+" result=launch-failed");closed=false;Toast.makeText(this,t("Video unavailable","וידאו אינו זמין"),Toast.LENGTH_SHORT).show();}
                });
            }catch(Exception e){PlaybackDiagnostics.route("switch to="+route+" result=resolve-failed");main.post(()->{routeSwitching=false;if(!closed&&started)Toast.makeText(this,t("Alternate source unavailable","המקור החלופי אינו זמין"),Toast.LENGTH_SHORT).show();});}
        },"KolArchiveRoute").start();
    }
    private void diagnostics(){
        new AlertDialog.Builder(this,look.dialogTheme()).setTitle(t("Playback diagnostics","אבחון נגן"))
          .setMessage(PlaybackDiagnostics.report()).setNegativeButton(t("Back","חזור"),null)
          .setPositiveButton(t("Export TXT","ייצוא TXT"),(d,w)->exportDiagnostics()).show();
    }
    private void exportDiagnostics(){
        if(Build.VERSION.SDK_INT>=23&&checkSelfPermission(android.Manifest.permission.WRITE_EXTERNAL_STORAGE)!=android.content.pm.PackageManager.PERMISSION_GRANTED){
            requestPermissions(new String[]{android.Manifest.permission.WRITE_EXTERNAL_STORAGE},781);return;
        }
        PlaybackDiagnostics.checkpoint();final String report=PlaybackDiagnostics.report();
        new Thread(()->{
            try{
                java.io.File dir=Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
                if(!dir.isDirectory()&&!dir.mkdirs())throw new IOException("directory");
                java.io.File file=new java.io.File(dir,"Kol-Haloshon-playback-0.1.7-"+System.currentTimeMillis()+".txt");
                try(java.io.FileOutputStream out=new java.io.FileOutputStream(file)){out.write(report.getBytes("UTF-8"));}
                android.media.MediaScannerConnection.scanFile(this,new String[]{file.getAbsolutePath()},new String[]{"text/plain"},null);
                main.post(()->Toast.makeText(this,t("Saved to Downloads","נשמר בהורדות"),Toast.LENGTH_LONG).show());
            }catch(Exception e){main.post(()->Toast.makeText(this,t("Could not export report","לא ניתן לייצא"),Toast.LENGTH_LONG).show());}
        },"KolDiagExport").start();
    }
    @Override public void onRequestPermissionsResult(int req,String[] permissions,int[] grants){
        super.onRequestPermissionsResult(req,permissions,grants);
        if(req==781&&grants.length>0&&grants[0]==android.content.pm.PackageManager.PERMISSION_GRANTED)exportDiagnostics();
    }
    private void openHostedFallback(){
        final boolean recorded=expected.recordedHostedEligible();
        if(!recorded&&(!expected.live||!LiveHls.matches(expected.source,expected.key,expected.video)))return;
        PlaybackService.Snapshot current=PlaybackService.snapshot;
        if(current.spec!=null&&!expected.same(current.spec))return;
        try{
            int position=recorded?Math.max(0,current.pos):0;
            String mode=recorded?(expected.publicNumericReplay?"replay":"archive"):"live";
            String page=recorded?HostedRoute.recorded(expected.key,position,expected.publicNumericReplay):HostedRoute.fromId(expected.key,expected.video);
            Intent hosted=new Intent(this,HostedPlayerActivity.class).putExtra("page",page).putExtra("title",expected.title).putExtra("video",expected.video).putExtra("hostedMode",mode).putExtra("hostedPosition",position);
            if(recorded){Bundle selection=new Bundle();selection.putString("source",expected.source);selection.putString("key",expected.key);selection.putString("title",expected.title);selection.putString("subtitle",expected.subtitle);selection.putBoolean("video",true);selection.putBoolean("archive",expected.archive);selection.putBoolean("hd",expected.hd);selection.putString("archiveRoute",expected.archiveRoute);selection.putBoolean("publicNumericReplay",expected.publicNumericReplay);selection.putBoolean("replayVideo",expected.replayVideo);selection.putString("quality",expected.quality);hosted.putExtra("nativeReturn",selection);}
            PlaybackDiagnostics.route("open hosted mode="+mode+" position_ms="+position+" result=attempt");
            if(!recorded&&current.id!=0)PlaybackService.command(current.id,"stop",0);
            closed=true;cancelPress();
            startActivity(hosted);PlaybackDiagnostics.route("open hosted mode="+mode+" result=opened");
            finish();
        }catch(Exception e){PlaybackDiagnostics.route("open hosted result=failed");closed=false;Toast.makeText(this,t("Player unavailable","הנגן אינו זמין"),Toast.LENGTH_SHORT).show();}
    }
    private void seekDialog(){
        EditText edit=new EditText(this);edit.setSingleLine(true);edit.setInputType(android.text.InputType.TYPE_CLASS_TEXT);edit.setHint("mm:ss");
        new AlertDialog.Builder(this,look.dialogTheme()).setTitle(t("Go to time (hh:mm:ss)","דלג לזמן")).setView(edit).setNegativeButton(t("Cancel","בטל"),null).setPositiveButton(t("Go","עבור"),(d,w)->{
            try{String[] parts=edit.getText().toString().trim().split(":");long sec=0;for(String part:parts){int n=Integer.parseInt(part);if(n<0||n>99999)throw new NumberFormatException();sec=sec*60+n;}if(sec>Integer.MAX_VALUE/1000)throw new NumberFormatException();act("seek",(int)sec*1000);}catch(Exception e){Toast.makeText(this,t("Invalid time","זמן שגוי"),Toast.LENGTH_SHORT).show();}
        }).show();
    }
    private void exitPlayer(){closed=true;if(id==0)stopService(new Intent(this,PlaybackService.class));else act("stop",0);finish();}
    @Override public void onBackPressed(){backPlayer();}
}
