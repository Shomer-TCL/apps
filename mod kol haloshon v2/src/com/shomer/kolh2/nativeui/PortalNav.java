package com.shomer.kolh2.nativeui;

import android.app.Activity;
import android.webkit.WebView;
import android.view.inputmethod.InputMethodManager;
import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.Objects;
import org.json.JSONObject;
import org.json.JSONTokener;

/** Serializes app-owned semantic actions; no JavaScript interface, URL creation,
 * fetching, raw console/DOM export or general browser facilities. */
final class PortalNav {
    interface Reply { void result(JSONObject value); }
    private static String source;
    private final Activity a;
    private final ArrayDeque<Action> queue=new ArrayDeque<>();
    private boolean busy,closed,waiting;
    private static final int MAX_QUEUE=8;
    PortalNav(Activity a){this.a=a;}
    private static final class Action {
        final WebView view;final String op,color;final int arg,token;final Reply reply;int focusWaits;
        Action(WebView view,String op,int arg,int token,int accent,Reply reply){
            this.view=view;this.op=op;this.arg=arg;this.token=token;this.color=String.format(java.util.Locale.US,"#%06x",accent&0xffffff);this.reply=reply;
        }
    }
    private String program(){
        if(source==null)try(InputStream in=a.getAssets().open("shomer-keypad.js")){
            ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buf=new byte[4096];for(int n;(n=in.read(buf))>0;){out.write(buf,0,n);if(out.size()>65536)throw new IllegalStateException();}
            source=new String(out.toByteArray(),StandardCharsets.UTF_8);
        }catch(Exception ignored){}
        return source;
    }
    void pause(){queue.clear();waiting=false;}
    void close(){closed=true;pause();}
    void send(WebView w,String op,int accent,Reply done){send(w,op,0,0,accent,done);}
    void send(WebView w,String op,int arg,int token,int accent,Reply done){
        if(closed||w==null||!Diagnostics.providerPage(w.getUrl())){if(done!=null)done.result(null);return;}
        // Periodic samples must never delay actual keypad input.
        if(("inspect".equals(op)||"edit-status".equals(op))&&(!queue.isEmpty()||busy||waiting))return;
        if(queue.size()>=MAX_QUEUE){Diagnostics.navUnavailable("queue-full");if(done!=null)done.result(null);return;}
        queue.addLast(new Action(w,op,arg,token,accent,done));pump();
    }
    private void pump(){
        if(busy||waiting||closed||queue.isEmpty())return;Action c=queue.peekFirst();
        boolean focusAction="ok".equals(c.op)||"search".equals(c.op)||"choose".equals(c.op)||"up".equals(c.op)||"down".equals(c.op)||"left".equals(c.op)||"right".equals(c.op);
        // A native chooser may just have dismissed. Wait for its original
        // Activity window before requesting the WebView's native focus, then
        // invoke DOM focus. Never re-request native focus AFTER the DOM edit
        // target is focused: WebView159 resets the browser focus in that case.
        if(focusAction&&!c.view.hasWindowFocus()){
            if(c.focusWaits++<8){waiting=true;c.view.postDelayed(()->{waiting=false;pump();},40);return;}
            queue.removeFirst();Diagnostics.navUnavailable("window-inactive");if(c.reply!=null)c.reply.result(null);pump();return;
        }
        queue.removeFirst();
        if(focusAction&&!c.view.hasFocus())c.view.requestFocus();
        String src=program();
        if(src==null||!Diagnostics.providerPage(c.view.getUrl())){Diagnostics.navUnavailable("unavailable");if(c.reply!=null)c.reply.result(null);pump();return;}
        busy=true;String page=c.view.getUrl();
        String js="(function(){"+src+"\nif(!window.__shomerKeypad3)return null;return window.__shomerKeypad3.run("+JSONObject.quote(c.op)+","+c.arg+","+c.token+","+JSONObject.quote(c.color)+");})()";
        try{
            c.view.evaluateJavascript(js,raw->{
                JSONObject result=null;
                try{
                    if(!closed&&Diagnostics.providerPage(c.view.getUrl())&&raw!=null&&raw.length()<32000){
                        Object outer=new JSONTokener(raw).nextValue();
                        if(outer instanceof String)result=new JSONObject((String)outer);
                    }
                }catch(Exception ignored){}
                boolean changed=!Objects.equals(page,c.view.getUrl());
                if(changed)queue.clear();
                try{
                    if(!closed){
                        if(result==null)Diagnostics.navUnavailable("unavailable");
                        else if(!"edit-status".equals(c.op)||!result.optBoolean("editing")||changed)Diagnostics.navigation(c.op,result,changed);
                        if(c.reply!=null)c.reply.result(changed?null:result);
                    }
                }finally{busy=false;pump();}
            });
        }catch(Exception e){busy=false;Diagnostics.navUnavailable("unavailable");if(c.reply!=null)c.reply.result(null);pump();}
    }
    static void keyboard(Activity a,WebView w,boolean show){
        if(w==null)return;
        InputMethodManager imm=(InputMethodManager)a.getSystemService(Context.INPUT_METHOD_SERVICE);
        if(imm==null)return;
        if(show){
            android.content.res.Configuration config=a.getResources().getConfiguration();
            boolean hardware=config.keyboard!=android.content.res.Configuration.KEYBOARD_NOKEYS&&
                config.keyboard!=android.content.res.Configuration.KEYBOARD_UNDEFINED&&
                config.hardKeyboardHidden!=android.content.res.Configuration.HARDKEYBOARDHIDDEN_YES;
            // Keypad hardware uses the original WebView input connection;
            // don't force a redundant on-screen keyboard or reset its focus.
            // Touch-only configurations may still use the normal IME.
            if(!hardware&&w.hasFocus()&&w.hasWindowFocus())w.post(()->{
                if(w.hasFocus()&&w.hasWindowFocus())imm.showSoftInput(w,InputMethodManager.SHOW_IMPLICIT);
            });
        }else imm.hideSoftInputFromWindow(w.getWindowToken(),0);
    }
}
