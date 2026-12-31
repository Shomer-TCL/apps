package com.shomer.kolh2.qa;
import android.app.*;
import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.os.*;
import android.provider.MediaStore;
import android.view.*;
import android.webkit.WebView;
import android.widget.*;
import java.io.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicReference;

/** Offline instrumentation only; generated test fixtures and synthetic HTML. */
public final class Journey extends Instrumentation{
    int checks;Activity activity;
    @Override public void onCreate(Bundle args){super.onCreate(args);start();}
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
    @Override public void onStart(){
        Bundle result=new Bundle();
        try{
            Activity home=open("MainActivity",null);
            check(has(home,"Options")&&has(home,"Back"),"in-app main and visible native softkeys");
            WebView w=home.findViewById(0x7f0a025f);check(w!=null,"dedicated WebView retained on Android 11");
            runOnMainSync(()->w.loadDataWithBaseURL("https://www.kolhalashon.com/he/regularSite/home/app",
                "<html><body><button style='display:block' id='first' onclick='window.hit=1'>One</button><button style='display:block' id='second' onclick='window.hit=2'>Two</button></body></html>","text/html","UTF-8",null));
            waitFor(1200);
            val("console.error('Uncaught SyntaxError: Unexpected token PRIVATE_QA_FIXTURE');true",w);
            check("undefined".equals(val("typeof window.AndroidGoogleSignIn",w).replace("\"","")),"Google sign-in bridge absent");
            check("object".equals(val("typeof window.AndroidPdfViewer",w).replace("\"","")),"PDF bridge preserved");
            check("object".equals(val("typeof window.AndroidBlobDownload",w).replace("\"","")),"blob bridge preserved");
            key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_CENTER);
            check("1".equals(val("window.hit||0",w)),"semantic D-pad OK activates original button");
            key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_CENTER);
            check("2".equals(val("window.hit||0",w)),"semantic D-pad down selects next control");screenshot("home-light");
            // Theme menu is first-class native: Options -> original menu, online keys, Theme, diagnostics.
            key(KeyEvent.KEYCODE_SOFT_LEFT);key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_CENTER);
            key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_CENTER);
            check(getTargetContext().getSharedPreferences("ShomerV2",0).getInt("theme",0)==2,"Dark preference persisted by physical keys");screenshot("home-dark");
            key(KeyEvent.KEYCODE_SOFT_LEFT);key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_DOWN);key(KeyEvent.KEYCODE_DPAD_CENTER);
            waitFor(1800);
            String data=null;
            try(Cursor c=getTargetContext().getContentResolver().query(MediaStore.Downloads.EXTERNAL_CONTENT_URI,new String[]{"_id","_display_name"},"_display_name LIKE ?",new String[]{"Kol-Haloshon-v2-0.0.2-%.txt"},"_id DESC")){
                if(c!=null&&c.moveToFirst()){Uri u=ContentUris.withAppendedId(MediaStore.Downloads.EXTERNAL_CONTENT_URI,c.getLong(0));try(InputStream in=getTargetContext().getContentResolver().openInputStream(u)){ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] b=new byte[4096];for(int n;(n=in.read(b))>0;)out.write(b,0,n);data=out.toString("UTF-8");}}
            }
            check(data!=null&&data.contains("Kol Haloshon v2 0.0.2")&&data.contains("webview=")&&data.contains("physical_key=")&&data.contains("category=syntax-error")&&data.contains("startup ready="),"actual diagnostic export contains technical observations");
            check(!data.contains("https://www.kolhalashon.com/he/regularSite/home/app")&&!data.contains("window.hit")&&!data.contains("AndroidGoogleSignIn")&&!data.contains("PRIVATE_QA_FIXTURE"),"diagnostic output excludes raw URLs and page code");
            finish(home);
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
            result.putString("stream","PASS "+checks+" Android offline diagnostic checks\n");
            finish(Activity.RESULT_OK,result);
        }catch(Throwable t){result.putString("stream","FAIL "+checks+" checks: "+t.getClass().getSimpleName()+": "+t.getMessage()+"\n");finish(Activity.RESULT_CANCELED,result);}
    }
}
