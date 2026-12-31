package com.shomer.kolh2.qa;
import android.app.*;
import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.os.*;
import android.provider.MediaStore;
import android.view.*;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebResourceError;
import android.graphics.Bitmap;
import android.widget.*;
import java.io.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicReference;

/** Offline instrumentation only; generated test fixtures and synthetic HTML. */
public final class Journey extends Instrumentation{
    int checks;Activity activity;boolean prior,regression,navigationOnly;int fixtureNumber;WebViewClient originalClient;
    @Override public void onCreate(Bundle args){super.onCreate(args);prior="prior".equals(args.getString("phase"));regression="regression".equals(args.getString("phase"));navigationOnly="navigation".equals(args.getString("phase"));start();}
    void check(boolean pass,String label){if(!pass)throw new AssertionError(label);checks++;System.out.println("KOL2_QA_PASS "+label);}
    void waitFor(long ms){SystemClock.sleep(ms);waitForIdleSync();}
    void key(int k){long t=SystemClock.uptimeMillis();sendKeySync(new KeyEvent(t,t,KeyEvent.ACTION_DOWN,k,0));sendKeySync(new KeyEvent(t,SystemClock.uptimeMillis(),KeyEvent.ACTION_UP,k,0));waitFor(300);}
    Activity open(String cls,Intent extras){
        Intent i=extras==null?new Intent():extras;i.setClassName("com.shomer.kolh2","com.khl.www2."+cls);i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        Activity a=startActivitySync(i);waitFor(1500);activity=a;return a;
    }
    String val(String js,WebView w)throws Exception{
        CountDownLatch done=new CountDownLatch(1);AtomicReference<String> ref=new AtomicReference<>();
        runOnMainSync(()->w.evaluateJavascript(js,v->{ref.set(v);done.countDown();}));
        check(done.await(5,TimeUnit.SECONDS),"JS result delivered");
        return ref.get();
    }
    boolean has(View v,String label){if(v instanceof TextView&&label.contentEquals(((TextView)v).getText()))return true;if(v instanceof ViewGroup){ViewGroup g=(ViewGroup)v;for(int i=0;i<g.getChildCount();i++)if(has(g.getChildAt(i),label))return true;}return false;}
    boolean has(Activity a,String text){AtomicReference<Boolean> r=new AtomicReference<>();runOnMainSync(()->r.set(has(a.getWindow().getDecorView(),text)));return Boolean.TRUE.equals(r.get());}
    void finish(Activity a){runOnMainSync(a::finish);waitFor(300);}
    Object playerValue(Activity a,String name)throws Exception{
        AtomicReference<Object> r=new AtomicReference<>();AtomicReference<Exception> problem=new AtomicReference<>();
        runOnMainSync(()->{try{View v=a.findViewById(0x7f0a01b8);Object player=v.getClass().getMethod("getPlayer").invoke(v);r.set(player.getClass().getMethod(name).invoke(player));}catch(Exception e){problem.set(e);}});
        if(problem.get()!=null)throw problem.get();return r.get();
    }
    ListView findList(View view){
        if(view instanceof ListView)return (ListView)view;
        if(view instanceof ViewGroup){ViewGroup g=(ViewGroup)view;for(int i=0;i<g.getChildCount();i++){ListView l=findList(g.getChildAt(i));if(l!=null)return l;}}
        return null;
    }
    void screenshot(String name)throws Exception{
        android.graphics.Bitmap b=getUiAutomation().takeScreenshot();
        check(b!=null,"synthetic screenshot captured "+name);
        try(FileOutputStream out=new FileOutputStream(new File(getTargetContext().getFilesDir(),"qa-"+name+".png"))){
            check(b.compress(android.graphics.Bitmap.CompressFormat.PNG,100,out),"screenshot written "+name);
        }finally{b.recycle();}
    }
    boolean selectedRow(android.view.accessibility.AccessibilityNodeInfo n,String label){
        if(n==null)return false;
        try{
            CharSequence text=n.getText();
            if(text!=null&&label.contentEquals(text)&&n.isSelected())return true;
            for(int i=0;i<n.getChildCount();i++)if(selectedRow(n.getChild(i),label))return true;
            return false;
        }finally{n.recycle();}
    }
    void waitSelection(String label)throws Exception{
        long end=SystemClock.uptimeMillis()+3500;
        do{
            if(selectedRow(getUiAutomation().getRootInActiveWindow(),label)){check(true,"physical visible selection "+label);return;}
            waitFor(100);
        }while(SystemClock.uptimeMillis()<end);
        throw new AssertionError("visible native menu selection not found: "+label);
    }
    Boolean policy(Activity home,WebView w)throws Exception{
        AtomicReference<Boolean> activityValue=new AtomicReference<>(),webValue=new AtomicReference<>();
        AtomicReference<Throwable> problem=new AtomicReference<>();
        runOnMainSync(()->{
            try{
                java.lang.reflect.Field r=home.getClass().getDeclaredField("R"),o=w.getClass().getDeclaredField("o");
                r.setAccessible(true);o.setAccessible(true);activityValue.set((Boolean)r.get(home));webValue.set((Boolean)o.get(w));
            }catch(Throwable t){problem.set(t);}
        });
        if(problem.get()!=null)throw new AssertionError(problem.get());
        check(activityValue.get()!=null&&activityValue.get().equals(webValue.get()),"activity and WebView retain same non-null background policy");
        return activityValue.get();
    }
    Activity settingsFromShortcut(WebView w)throws Exception{
        ActivityMonitor monitor=addMonitor("com.khl.www2.PrefsActivity",null,false);option(3);
        Activity settings=waitForMonitorWithTimeout(monitor,5000);check(settings!=null,"native Settings shortcut invokes verified original toolbar action");
        waitFor(600);
        AtomicReference<Integer> visibility=new AtomicReference<>();
        runOnMainSync(()->visibility.set(w.getWindowVisibility()));
        check(visibility.get()!=View.VISIBLE,"original WebView window really backgrounded by Settings");
        return settings;
    }
    void returnFromSettings(Activity settings,WebView w){
        finish(settings);waitFor(800);
        AtomicReference<Integer> visibility=new AtomicReference<>();
        runOnMainSync(()->visibility.set(w.getWindowVisibility()));
        check(visibility.get()==View.VISIBLE,"original WebView returned to foreground");
    }
    Boolean toggleBackgroundPreference(SharedPreferences prefs,Boolean before){
        for(int attempt=0;attempt<2;attempt++){
            key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_CENTER);
            if(prefs.contains("background_play")&&(before==null||prefs.getBoolean("background_play",false)!=before)){
                Boolean value=prefs.getBoolean("background_play",false);check(true,"physical original Settings toggle persisted "+value);return value;
            }
        }
        throw new AssertionError("physical original Settings switch did not change");
    }
    void testNullVisibilityGuard(WebView w)throws Exception{
        AtomicReference<Throwable> problem=new AtomicReference<>();
        runOnMainSync(()->{
            try{
                java.lang.reflect.Field o=w.getClass().getDeclaredField("o");o.setAccessible(true);Object original=o.get(w);
                java.lang.reflect.Method callback=w.getClass().getMethod("onWindowVisibilityChanged",int.class);
                try{o.set(w,null);callback.invoke(w,View.INVISIBLE);}finally{o.set(w,original);callback.invoke(w,View.VISIBLE);}
            }catch(Throwable t){problem.set(t);}
        });
        check(problem.get()==null,"synthetic early null lifecycle invokes normal visibility without crash");
    }
    void option(int index)throws Exception{
        String[] rows={"Page controls","Search field","Downloads","Settings","Online playback keys","Theme","Export diagnostics"};
        key(KeyEvent.KEYCODE_SOFT_LEFT);waitSelection(rows[0]);
        for(int i=0;i<index;i++)key(KeyEvent.KEYCODE_DPAD_DOWN);
        waitSelection(rows[index]);key(KeyEvent.KEYCODE_DPAD_CENTER);
    }
    void chooseTheme(int option,int selection)throws Exception{
        option(option);String[] rows={"Follow system","Light","Dark"};waitSelection(rows[0]);
        for(int i=0;i<selection;i++)key(KeyEvent.KEYCODE_DPAD_DOWN);
        waitSelection(rows[selection]);key(KeyEvent.KEYCODE_DPAD_CENTER);
    }
    void load(WebView w,String html)throws Exception{
        // WebView159 can give synthetic loadDataWithBaseURL a special history
        // entry/origin. Use an actual ordinary provider-origin document URL,
        // with the HTML served solely by a temporary instrumentation client.
        // Every resource is intercepted; the emulator network fence is also
        // verified by the runner. Original production callbacks are delegated.
        final String url="https://www.kolhalashon.com/he/regularSite/home/app?shomer_qa="+(++fixtureNumber);
        runOnMainSync(()->{
            w.stopLoading();
            if(originalClient==null)originalClient=w.getWebViewClient();
            final WebViewClient delegate=originalClient;
            w.setWebViewClient(new WebViewClient(){
                WebResourceResponse fixture(String request,boolean main){
                    String body=main&&url.equals(request)?html:"";
                    return new WebResourceResponse(main&&url.equals(request)?"text/html":"text/plain","UTF-8",new ByteArrayInputStream(body.getBytes(java.nio.charset.StandardCharsets.UTF_8)));
                }
                @Override public WebResourceResponse shouldInterceptRequest(WebView view,WebResourceRequest request){
                    delegate.shouldInterceptRequest(view,request);return fixture(request.getUrl().toString(),request.isForMainFrame());
                }
                @Override public WebResourceResponse shouldInterceptRequest(WebView view,String request){
                    delegate.shouldInterceptRequest(view,request);return fixture(request,url.equals(request));
                }
                @Override public void onPageStarted(WebView view,String request,Bitmap icon){delegate.onPageStarted(view,request,icon);}
                @Override public void onPageFinished(WebView view,String request){delegate.onPageFinished(view,request);}
                @Override public boolean shouldOverrideUrlLoading(WebView view,WebResourceRequest request){return delegate.shouldOverrideUrlLoading(view,request);}
                @Override public boolean shouldOverrideUrlLoading(WebView view,String request){return delegate.shouldOverrideUrlLoading(view,request);}
                @Override public void onReceivedError(WebView view,WebResourceRequest request,WebResourceError error){delegate.onReceivedError(view,request,error);}
                @Override public void onReceivedHttpError(WebView view,WebResourceRequest request,WebResourceResponse response){delegate.onReceivedHttpError(view,request,response);}
            });
            w.loadUrl(url);
        });
        long end=SystemClock.uptimeMillis()+8000;boolean ready=false;
        do{
            AtomicReference<Boolean> exact=new AtomicReference<>();
            runOnMainSync(()->exact.set(url.equals(w.getUrl())));
            if(Boolean.TRUE.equals(exact.get())&&"true".equals(val("location.protocol==='https:'&&location.hostname==='www.kolhalashon.com'&&document.readyState==='complete'&&!!document.body",w))){ready=true;break;}
            waitFor(200);
        }while(SystemClock.uptimeMillis()<end);
        check(ready,"synthetic fixture loaded at exact ordinary first-party URL and JS origin");
        waitFor(500);
    }
    String selected(WebView w)throws Exception{
        return val("JSON.parse(window.__shomerKeypad3.run('inspect',0,0,'#1b57b0')).selected",w).replace("\"","");
    }
    String failureNavigationProof(){
        // Only the app's already redacted navigation/physical-key categories.
        // The isolated fixture never exposes provider or personal content.
        try{
            Class<?> cls=Class.forName("com.shomer.kolh2.nativeui.Diagnostics",false,getTargetContext().getClassLoader());
            java.lang.reflect.Field f=cls.getDeclaredField("events");f.setAccessible(true);
            java.util.ArrayList<String> lines=new java.util.ArrayList<>();
            synchronized(cls){for(Object entry:(Iterable<?>)f.get(null)){
                String line=String.valueOf(entry);
                if(line.contains(" navigation action=")||line.contains(" navigation inventory")||line.contains(" navigation result=")||line.contains(" physical_key="))lines.add(line);
            }}
            StringBuilder b=new StringBuilder();
            for(int i=Math.max(0,lines.size()-36);i<lines.size();i++)b.append(lines.get(i)).append('\n');
            return b.toString();
        }catch(Throwable ignored){return "Navigation proof unavailable\n";}
    }
    @Override public void onStart(){
        Bundle result=new Bundle();
        try{
            if(!regression){
            Activity home=open("MainActivity",null);
            check(has(home,"Options")&&has(home,"Back"),"in-app main and visible native softkeys");
            if(prior){
                // Seed synthetic prior app data through its actual preference
                // API, rather than depend on the known-broken 0.0.2 menu on
                // modern WebView. The new version's actual physical menu is
                // separately exercised through selected row + action checks.
                check(getTargetContext().getSharedPreferences("ShomerV2",0).edit().putInt("theme",2).commit(),"synthetic prior 0.0.2 preference committed");
                check(getTargetContext().getSharedPreferences("ShomerV2",0).getInt("theme",0)==2,"synthetic prior 0.0.2 preference read back");
                try(FileOutputStream marker=new FileOutputStream(new File(getTargetContext().getFilesDir(),"qa-upgrade-marker"))){marker.write("retained".getBytes("UTF-8"));}
                finish(home);result.putString("stream","PASS prior release "+checks+" checks\n");finish(Activity.RESULT_OK,result);return;
            }
            check(getTargetContext().getSharedPreferences("ShomerV2",0).getInt("theme",0)==2,"prior synthetic theme value retained through ordinary in-place upgrade");
            check(new File(getTargetContext().getFilesDir(),"qa-upgrade-marker").isFile(),"prior app data retained through ordinary in-place upgrade");
            WebView w=home.findViewById(0x7f0a025f);check(w!=null,"dedicated WebView retained on Android 11");
            chooseTheme(5,1);check(getTargetContext().getSharedPreferences("ShomerV2",0).getInt("theme",0)==1,"Light theme chosen through scrollable native options");
            key(KeyEvent.KEYCODE_SOFT_LEFT);waitSelection("Page controls");key(KeyEvent.KEYCODE_DPAD_DOWN);waitSelection("Search field");
            key(KeyEvent.KEYCODE_DPAD_UP);waitSelection("Page controls");screenshot("native-options-selection");
            key(KeyEvent.KEYCODE_SOFT_RIGHT);check(has(home,"Options")&&getTargetContext().getSharedPreferences("ShomerV2",0).getInt("theme",0)==1,"physical Back leaves menu without changing theme");
            SharedPreferences background=getTargetContext().getSharedPreferences(getTargetContext().getPackageName()+"_preferences",0);
            check(!background.contains("background_play"),"prior synthetic app has no explicit background setting");
            Boolean initial=policy(home,w);check(initial,"original TRUE constructor policy retained when preference absent");
            Activity openedSettings=settingsFromShortcut(w);returnFromSettings(openedSettings,w);
            Boolean afterUntouched=background.contains("background_play")?background.getBoolean("background_play",false):initial;
            check(policy(home,w).equals(afterUntouched),"returning from untouched Settings retains original known/default policy");
            openedSettings=settingsFromShortcut(w);
            Boolean oldValue=background.contains("background_play")?background.getBoolean("background_play",false):null;
            Boolean first=toggleBackgroundPreference(background,oldValue);returnFromSettings(openedSettings,w);
            check(policy(home,w).equals(first),"first explicit background switch value reaches both original fields");
            openedSettings=settingsFromShortcut(w);Boolean second=toggleBackgroundPreference(background,first);returnFromSettings(openedSettings,w);
            check(!first.equals(second)&&policy(home,w).equals(second),"both explicit true/false switch policies preserved");
            testNullVisibilityGuard(w);
            ActivityMonitor downloadsMonitor=addMonitor("com.khl.www2.LocalFilesBrowser",null,false);
            option(2);
            Activity downloaded=waitForMonitorWithTimeout(downloadsMonitor,5000);
            check(downloaded!=null,"native Downloads shortcut opens verified original activity");
            check(second.equals(downloaded.getIntent().getSerializableExtra("playInBackground")),"Downloads receives exact original background policy");
            removeMonitor(downloadsMonitor);finish(downloaded);check(has(home,"Options"),"returning from Downloads restores portal");
            load(w,"<html dir='rtl'><meta name='viewport' content='width=device-width,initial-scale=1'><style>body{margin:4px}button,input,[role=button],a{display:block;width:200px;height:32px;margin:3px;border:1px solid #888}</style><body>"+
                "<button id='first' onclick='window.hit=1'><span tabindex='0'>First control</span></button><input id='q' type='search' value='PRIVATE_NAV_INPUT' placeholder='Find synthetic lesson'>"+
                "<div id='role' role='button' onclick='window.hit=2'>Role control</div><a href='https://outside.invalid/' onclick='window.hit=99'>External link</a></body></html>");
            val("console.error('Uncaught SyntaxError: Unexpected token PRIVATE_QA_FIXTURE');true",w);
            check("undefined".equals(val("typeof window.AndroidGoogleSignIn",w).replace("\"","")),"Google sign-in bridge absent");
            check("object".equals(val("typeof window.AndroidPdfViewer",w).replace("\"","")),"PDF bridge preserved");
            check("object".equals(val("typeof window.AndroidBlobDownload",w).replace("\"","")),"blob bridge preserved");
            key(KeyEvent.KEYCODE_DPAD_DOWN);
            String selectedRole=selected(w);
            check("button".equals(selectedRole),"actual physical Down selects first semantic control (observed "+(selectedRole.matches("[a-z-]{1,24}")?selectedRole:"unavailable")+")");
            check("true".equals(val("JSON.parse(window.__shomerKeypad3.run('inspect',0,0,'#1b57b0')).total===4",w)),"nested decorative tabindex does not create duplicate stop");
            check("true".equals(val("Array.from(document.documentElement.children).some(e=>e.style.pointerEvents==='none'&&e.style.display==='block')",w)),"visible focus outline rendered");screenshot("home-light");
            key(KeyEvent.KEYCODE_DPAD_CENTER);check("1".equals(val("window.hit||0",w)),"physical OK activates original handler");
            key(KeyEvent.KEYCODE_DPAD_DOWN);check("search".equals(selected(w)),"Down highlights search field");
            check("false".equals(val("document.activeElement.id==='q'",w)),"search highlight does not enter edit");
            key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_CENTER);check("2".equals(val("window.hit||0",w)),"role without tabindex activates and search did not trap keys");
            key(KeyEvent.KEYCODE_DPAD_UP);check("search".equals(selected(w)),"Up returns to search");
            key(KeyEvent.KEYCODE_DPAD_CENTER);check("true".equals(val("document.activeElement.id==='q'",w)),"explicit physical OK enters search");
            waitFor(400);check("true".equals(val("document.activeElement.id==='q'&&JSON.parse(window.__shomerKeypad3.run('inspect',0,0,'#1b57b0')).editing",w)),"DOM edit focus remains stable after native keyboard connection");
            check(has(home,"Done"),"native footer exposes Done in edit mode");
            key(KeyEvent.KEYCODE_MOVE_END);key(KeyEvent.KEYCODE_A);
            check("true".equals(val("document.querySelector('#q').value!=='PRIVATE_NAV_INPUT'",w)),"physical text key reaches original field while editing");
            key(KeyEvent.KEYCODE_SOFT_RIGHT);check("false".equals(val("document.activeElement.id==='q'",w)),"Done exits edit without navigating away");
            check("true".equals(val("document.querySelector('#q').value!=='PRIVATE_NAV_INPUT'",w)),"Done preserves typed search");
            key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_CENTER);
            check("2".equals(val("window.hit||0",w)),"external anchor cannot be activated");
            option(0);waitSelection("First control");screenshot("native-page-controls");key(KeyEvent.KEYCODE_DPAD_CENTER);
            check("1".equals(val("window.hit||0",w)),"native Page controls chooses actual visible original item");
            option(1);check("true".equals(val("document.activeElement.id==='q'",w)),"Search field action opens unique semantic field after native menu dismiss");
            key(KeyEvent.KEYCODE_BACK);check("false".equals(val("document.activeElement.id==='q'",w))&&has(home,"Back"),"physical Back exits editing without leaving page");
            option(1);check("true".equals(val("document.activeElement.id==='q'",w)),"edit before provider auto-navigation");
            val("history.pushState({},'', '/he/regularSite/search/app');document.body.innerHTML=\"<button id='auto' onclick='window.autoHit=1'>Auto result</button>\";true",w);
            waitFor(1100);check(has(home,"Back")&&!has(home,"Done"),"provider auto-navigation releases stale edit mode");
            key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_CENTER);
            check("1".equals(val("window.autoHit||0",w)),"physical navigation recovered after provider auto-route");
            load(w,"<html><meta name='viewport' content='width=device-width,initial-scale=1'><style>body{margin:0}button{display:block;width:198px;height:32px;margin:2px}#drawer{position:fixed;top:0;left:0;bottom:0;width:92%;background:white;z-index:100}#pane{height:105px;overflow-y:auto}</style>"+
                "<button id='background' onclick='window.bad=1'>Background</button><div id='drawer'><input type='search' placeholder='Search fixture' style='height:26px;width:190px'>"+
                "<button onclick=\"document.querySelector('#drawer').remove()\">Close</button><div id='pane'><button onclick='window.hit=1'>Item 1</button><button onclick='window.hit=2'>Item 2</button><button onclick='window.hit=3'>Item 3</button><button onclick='window.hit=4'>Item 4</button><button onclick='window.hit=5'>Item 5</button><button onclick='window.hit=6'>Item 6</button><button onclick='window.hit=7'>Item 7</button></div></div></html>");
            key(KeyEvent.KEYCODE_DPAD_DOWN);check("search".equals(selected(w)),"front drawer receives initial navigation");
            key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_DOWN);
            for(int i=0;i<9;i++)key(KeyEvent.KEYCODE_DPAD_DOWN);
            check("true".equals(val("document.querySelector('#pane').scrollTop>0",w)),"nested scroll container actually scrolls with physical Down");
            key(KeyEvent.KEYCODE_DPAD_CENTER);check("true".equals(val("window.hit>=4&&!window.bad",w)),"later nested item activates without background click");screenshot("drawer-scroll");
            val("history.pushState({},'', '/he/regularSite/search/app');document.body.innerHTML=\"<button id='resultrow' style='display:block' onclick='window.routeHit=1'>Search result</button>\";window.routeHit=0;true",w);
            check("none".equals(selected(w)),"same-document route resets stale selection");
            key(KeyEvent.KEYCODE_DPAD_DOWN);check("button".equals(selected(w)),"new search-results route receives fresh logical selection");
            key(KeyEvent.KEYCODE_DPAD_CENTER);check("1".equals(val("window.routeHit",w)),"provider original action on new results route delivered");screenshot("route-results");
            val("document.querySelector('#resultrow').remove();document.body.innerHTML=\"<button id='newrow' style='display:block' onclick='window.routeHit=2'>New result</button>\";true",w);
            key(KeyEvent.KEYCODE_DPAD_DOWN);check("button".equals(selected(w)),"reactive DOM replacement without route change reselects live control");
            key(KeyEvent.KEYCODE_DPAD_CENTER);check("2".equals(val("window.routeHit",w)),"newly inserted original action delivered after replacement");
            option(0);waitSelection("New result");
            val("history.pushState({},'', '/he/regularSite/lesson/app');document.body.innerHTML=\"<button id='lessonrow' style='display:block' onclick='window.routeHit=3'>Lesson detail</button>\";true",w);
            key(KeyEvent.KEYCODE_DPAD_CENTER);check("2".equals(val("window.routeHit",w)),"native chooser cannot activate stale action after same-document route change");
            key(KeyEvent.KEYCODE_DPAD_DOWN);check("button".equals(selected(w)),"lesson-detail route receives fresh selection after stale chooser");
            key(KeyEvent.KEYCODE_DPAD_CENTER);check("3".equals(val("window.routeHit",w)),"actual lesson-detail original action delivered");
            // Native theme and diagnostic actions remain accessible when the
            // options list itself scrolls on a 240x320 keypad screen.
            chooseTheme(5,2);check(getTargetContext().getSharedPreferences("ShomerV2",0).getInt("theme",0)==2,"Dark theme persisted by physical keys");screenshot("home-dark");
            option(6);
            waitFor(1800);
            String data=null;
            try(Cursor c=getTargetContext().getContentResolver().query(MediaStore.Downloads.EXTERNAL_CONTENT_URI,new String[]{"_id","_display_name"},"_display_name LIKE ?",new String[]{"Kol-Haloshon-v2-0.0.3-%.txt"},"_id DESC")){
                if(c!=null&&c.moveToFirst()){Uri u=ContentUris.withAppendedId(MediaStore.Downloads.EXTERNAL_CONTENT_URI,c.getLong(0));try(InputStream in=getTargetContext().getContentResolver().openInputStream(u)){ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] b=new byte[4096];for(int n;(n=in.read(b))>0;)out.write(b,0,n);data=out.toString("UTF-8");}}
            }
            check(data!=null&&data.contains("Kol Haloshon v2 0.0.3")&&data.contains(" / 5000,")&&data.contains("webview=")&&data.contains("physical_key=")&&data.contains("category=syntax-error")&&data.contains("startup ready=")&&data.contains("navigation action=down result=")&&data.contains("navigation inventory")&&data.contains("result=edit")&&data.contains("result=delivered"),"actual diagnostic export contains technical observations");
            check(!data.contains("https://www.kolhalashon.com/he/regularSite/home/app")&&!data.contains("window.hit")&&!data.contains("AndroidGoogleSignIn")&&!data.contains("PRIVATE_QA_FIXTURE")&&!data.contains("PRIVATE_NAV_INPUT")&&!data.contains("First control")&&!data.contains("Find synthetic lesson")&&!data.contains("outside.invalid"),"diagnostic output excludes raw URLs and page code");
            finish(home);
            }
            if(!navigationOnly){
            getTargetContext().getSharedPreferences("ShomerV2",0).edit().putInt("theme",2).commit();
            Activity prefs=open("PrefsActivity",null);check(has(prefs,"Options")&&has(prefs,"Back"),"settings native footer");screenshot("settings-dark");finish(prefs);
            Activity list=open("LocalFilesBrowser",new Intent().putExtra("playInBackground",false));check(has(list,"Options")&&has(list,"Back"),"local downloads native footer");finish(list);
            String files=getTargetContext().getFilesDir().getAbsolutePath();
            Activity player=open("MediaPlayer",new Intent().putExtra("shiur","file://"+files+"/qa-video.mp4").putExtra("playInBackground",false));
            waitFor(2500);
            check(has(player,"Options")&&has(player,"Back"),"local Media3 player native footer");screenshot("player-dark");
            check(((Long)playerValue(player,"z"))>5000,"synthetic video duration decoded");
            long pos=(Long)playerValue(player,"u");check(pos>0,"native video advanced");
            key(KeyEvent.KEYCODE_DPAD_CENTER);check(!((Boolean)playerValue(player,"A")),"physical OK pauses native playback");
            long paused=(Long)playerValue(player,"u");key(KeyEvent.KEYCODE_DPAD_RIGHT);
            check((Long)playerValue(player,"u")>paused+5000,"physical Right seeks native video");
            key(KeyEvent.KEYCODE_DPAD_CENTER);check((Boolean)playerValue(player,"A"),"physical OK resumes native playback");finish(player);
            Activity pdf=open("PdfViewerActivity",new Intent().putExtra("pdf_file",files+"/qa-pages.pdf"));waitFor(1200);
            check(has(pdf,"Next page")&&has(pdf,"Back"),"native PDF footer");
            AtomicReference<ListView> pages=new AtomicReference<>();runOnMainSync(()->pages.set(findList(pdf.getWindow().getDecorView())));
            check(pages.get()!=null&&pages.get().getCount()==2,"synthetic PDF opens with both pages");screenshot("pdf-dark");
            key(KeyEvent.KEYCODE_DPAD_CENTER);check(pages.get().getSelectedItemPosition()==1,"physical OK turns PDF page");finish(pdf);
            }
            result.putString("stream","PASS "+checks+" Android offline diagnostic checks\n");
            finish(Activity.RESULT_OK,result);
        }catch(Throwable t){try{screenshot("failure");}catch(Throwable ignored){}result.putString("stream","FAIL "+checks+" checks: "+t.getClass().getSimpleName()+": "+t.getMessage()+"\n"+failureNavigationProof());finish(Activity.RESULT_CANCELED,result);}
    }
}
