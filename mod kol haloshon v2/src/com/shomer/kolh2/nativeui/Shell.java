package com.shomer.kolh2.nativeui;

import android.app.*;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.database.DataSetObserver;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.Drawable;
import org.json.JSONArray;
import org.json.JSONObject;
import android.os.*;
import android.text.TextUtils;
import android.view.*;
import android.widget.*;
import android.webkit.WebView;
import java.util.*;

/** Native Shomer chrome and physical actions layered over the actual original
 * views/engine. No replacement catalog or provider resolver. */
public final class Shell implements Application.ActivityLifecycleCallbacks {
    private static final Map<Activity,Screen> screens=new IdentityHashMap<>();
    private static final Handler main=new Handler(Looper.getMainLooper());
    private static final int WEB=0x7f0a025f, TOOLBAR=0x7f0a0183, PLAYER=0x7f0a01b8;
    // Exact frozen 0.0.2 res/menu/title_buttons.xml IDs, not guessed routes.
    private static final int DOWNLOADS=0x7f0a003f, SETTINGS=0x7f0a0045;
    private static final String PREFIX="com.khl.www2.";
    private static boolean registered;
    private Shell(){}
    public static void init(Application app){if(!registered){registered=true;app.registerActivityLifecycleCallbacks(new Shell());}}
    static int dp(Activity a,float n){return Math.round(n*a.getResources().getDisplayMetrics().density);}
    static final class Palette{
        final boolean dark;final int page,card,text,accent,ring,secondary;
        Palette(Activity a){
            int theme=a.getSharedPreferences("ShomerV2",0).getInt("theme",0);
            dark=theme==2||(theme==0&&(a.getResources().getConfiguration().uiMode&Configuration.UI_MODE_NIGHT_MASK)==Configuration.UI_MODE_NIGHT_YES);
            page=dark?0xff0b0e13:0xffe2ecf7;card=dark?0xff161b22:0xfff1f7fd;text=dark?0xfff2f4f7:0xff14202e;
            accent=dark?0xff3d8bff:0xff1b57b0;ring=dark?0xff1e2a3c:0xffa9cbf1;secondary=dark?0xffaeb9c6:0xff43566b;
        }
    }
    static GradientDrawable shape(Activity a,int color,int stroke){
        GradientDrawable g=new GradientDrawable();g.setColor(color);g.setCornerRadius(dp(a,6));if(stroke!=0)g.setStroke(dp(a,2),stroke);return g;
    }
    static TextView label(Activity a,String text,int color,int size){
        TextView t=new TextView(a);t.setText(text);t.setTextColor(color);t.setTextSize(size);t.setGravity(Gravity.CENTER_VERTICAL);t.setSingleLine(true);t.setEllipsize(TextUtils.TruncateAt.END);return t;
    }
    static boolean target(Activity a){return a.getClass().getName().startsWith(PREFIX);}
    public void onActivityPreCreated(Activity a,Bundle b){if(target(a))TclMenuBar.beforeContent(a);}
    public void onActivityCreated(Activity a,Bundle b){}
    public void onActivityStarted(Activity a){}
    public void onActivityResumed(Activity a){
        if(!target(a))return;
        Screen s=screens.get(a);if(s==null){s=new Screen(a);screens.put(a,s);Diagnostics.screen(a);}
        s.visible=true;s.install();if(s.p!=null&&s.p.dark!=new Palette(a).dark)s.apply();main.removeCallbacks(s.tick);main.post(s.tick);
    }
    public void onActivityPaused(Activity a){Screen s=screens.get(a);if(s!=null){s.visible=false;s.pressed=-1;s.preImePending=-1;s.portal.pause();main.removeCallbacks(s.tick);}}
    public void onActivityStopped(Activity a){}
    public void onActivitySaveInstanceState(Activity a,Bundle b){}
    public void onActivityDestroyed(Activity a){Screen s=screens.remove(a);if(s!=null){s.visible=false;main.removeCallbacks(s.tick);s.clearAdapter();s.portal.close();}}
    static boolean softLeft(int k){return k==KeyEvent.KEYCODE_SOFT_LEFT||k==KeyEvent.KEYCODE_F1||k==KeyEvent.KEYCODE_MENU;}
    static boolean softRight(int k){return k==KeyEvent.KEYCODE_SOFT_RIGHT||k==KeyEvent.KEYCODE_F2;}
    static boolean ok(int k){return k==KeyEvent.KEYCODE_DPAD_CENTER||k==KeyEvent.KEYCODE_ENTER||k==KeyEvent.KEYCODE_NUMPAD_ENTER;}
    static boolean direction(int k){return k==19||k==20||k==21||k==22;}
    public static boolean handle(Activity a,KeyEvent e){
        Screen s=screens.get(a);if(s==null||!s.visible||s.dialog!=null&&s.dialog.isShowing())return false;
        // Defensive: never process the same Android Back event twice if it
        // was already consumed by the dedicated WebView's pre-IME callback.
        if(e.getKeyCode()==KeyEvent.KEYCODE_BACK&&e.getDownTime()==s.preImeHandled)return true;
        return s.handle(e);
    }
    public static boolean handlePreIme(WebView w,int key,KeyEvent e){
        if(w==null||key!=KeyEvent.KEYCODE_BACK||e==null||e.getKeyCode()!=key)return false;
        for(Screen s:screens.values()){
            if(!s.web()||s.webView()!=w||!s.visible||s.dialog!=null&&s.dialog.isShowing())continue;
            if(e.getAction()==KeyEvent.ACTION_DOWN){
                if(s.preImePending==e.getDownTime())return true;
                if(e.getRepeatCount()!=0||!s.webEditable||!Diagnostics.providerPage(w.getUrl()))return false;
                s.preImePending=e.getDownTime();s.preImeHandled=e.getDownTime();return true;
            }
            if(e.getAction()==KeyEvent.ACTION_UP&&s.preImePending==e.getDownTime()){
                s.preImePending=-1;
                if(!e.isCanceled()&&s.webEditable&&Diagnostics.providerPage(w.getUrl())){
                    Diagnostics.key(key,"release-pre-ime");s.back();
                }
                return true; // consume the paired release even if edit ended meanwhile
            }
            return false; // ordinary Back or unrelated event: original WebView
        }
        return false;
    }
    static final class Screen{
        final Activity a;final String kind;final PortalNav portal;
        Palette p;LinearLayout shell,chrome,footer;FrameLayout body;TextView title,center,backLabel,info;ProgressBar progress;ListView list;Rows rows;Dialog dialog;
        boolean visible,full,onlineMedia,webEditable,repeated;int pressed=-1;long lastRepeat,lastSample,pressTime,preImePending=-1,preImeHandled=-1;
        Screen(Activity a){this.a=a;kind=a.getClass().getSimpleName();portal=new PortalNav(a);}
        boolean player(){return kind.equals("MediaPlayer");}
        boolean pdf(){return kind.equals("PdfViewerActivity");}
        boolean web(){return kind.equals("MainActivity");}
        WebView webView(){View v=a.findViewById(WEB);return v instanceof WebView?(WebView)v:null;}
        void clearAdapter(){if(rows!=null){rows.close();rows=null;}list=null;}
        final Runnable tick=new Runnable(){public void run(){
            if(!visible||a.isFinishing()||a.isDestroyed())return;
            install();if(player())refreshPlayer();
            if(web()&&SystemClock.elapsedRealtime()-lastSample>=8000){lastSample=SystemClock.elapsedRealtime();Diagnostics.sample(webView());if(!onlineMedia)portal.send(webView(),"inspect",p.accent,Screen.this::webState);}
            else if(web()&&webEditable&&!onlineMedia)portal.send(webView(),"edit-status",p.accent,Screen.this::webState);
            main.postDelayed(this,500);
        }};
        void install(){
            FrameLayout content=a.findViewById(android.R.id.content);if(content==null||content.getChildCount()==0)return;
            if(shell!=null&&shell.getParent()==content){return;}
            clearAdapter();
            p=new Palette(a);
            List<View> children=new ArrayList<>();List<ViewGroup.LayoutParams> params=new ArrayList<>();
            while(content.getChildCount()>0){View v=content.getChildAt(0);children.add(v);params.add(v.getLayoutParams());content.removeViewAt(0);}
            shell=new LinearLayout(a);shell.setOrientation(LinearLayout.VERTICAL);shell.setBackgroundColor(p.page);
            title=label(a,web()?"Kol Haloshon v2":player()?"Video / Audio":pdf()?"PDF reader":kind.equals("PrefsActivity")?"Settings":"Downloads",p.text,15);
            title.setTypeface(null,android.graphics.Typeface.BOLD);title.setPadding(dp(a,6),0,dp(a,6),0);
            if(!web())shell.addView(title,new LinearLayout.LayoutParams(-1,dp(a,32)));
            body=new FrameLayout(a);body.setBackgroundColor(p.page);
            for(int i=0;i<children.size();i++){
                ViewGroup.LayoutParams old=params.get(i);
                FrameLayout.LayoutParams fp=old instanceof FrameLayout.LayoutParams?(FrameLayout.LayoutParams)old:new FrameLayout.LayoutParams(old==null?-1:old.width,old==null?-1:old.height);
                body.addView(children.get(i),fp);
            }
            shell.addView(body,new LinearLayout.LayoutParams(-1,0,1));
            chrome=new LinearLayout(a);chrome.setOrientation(LinearLayout.VERTICAL);chrome.setBackgroundColor(p.card);
            if(player()){
                info=label(a,"Preparing…",p.text,13);info.setPadding(dp(a,4),0,dp(a,4),0);
                chrome.addView(info,new LinearLayout.LayoutParams(-1,dp(a,20)));
                progress=new ProgressBar(a,null,android.R.attr.progressBarStyleHorizontal);progress.setMax(1000);progress.setProgressTintList(ColorStateList.valueOf(p.accent));
                chrome.addView(progress,new LinearLayout.LayoutParams(-1,dp(a,5)));
            }
            footer=new LinearLayout(a);footer.setGravity(Gravity.CENTER_VERTICAL);footer.setBackgroundColor(p.card);
            TextView left=label(a,"Options",p.accent,13),right=label(a,"Back",p.accent,13);left.setGravity(Gravity.CENTER);right.setGravity(Gravity.CENTER);backLabel=right;
            center=label(a,player()?"Play/Pause":pdf()?"Next page":"OK",p.text,13);center.setGravity(Gravity.CENTER);
            footer.addView(left,new LinearLayout.LayoutParams(0,-1,1));footer.addView(center,new LinearLayout.LayoutParams(0,-1,1));footer.addView(right,new LinearLayout.LayoutParams(0,-1,1));
            left.setOnClickListener(v->options());right.setOnClickListener(v->back());center.setOnClickListener(v->activate());
            for(View v:new View[]{left,right,center})v.setFocusable(false);
            chrome.addView(footer,new LinearLayout.LayoutParams(-1,dp(a,32)));shell.addView(chrome,new LinearLayout.LayoutParams(-1,-2));
            content.addView(shell,new FrameLayout.LayoutParams(-1,-1));TclMenuBar.afterContent(a);apply();
            if(player())disableStockController();
            Diagnostics.screen(a);
        }
        void apply(){
            p=new Palette(a);shell.setBackgroundColor(p.page);body.setBackgroundColor(p.page);chrome.setBackgroundColor(p.card);footer.setBackgroundColor(p.card);
            title.setTextColor(p.text);styleText(chrome);center.setTextColor(p.text);
            a.getWindow().setStatusBarColor(p.page);a.getWindow().setNavigationBarColor(p.card);
            View decor=a.getWindow().getDecorView();int flags=decor.getSystemUiVisibility();decor.setSystemUiVisibility(p.dark?flags&~View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR:flags|View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR);
            if(web()){
                View toolbar=a.findViewById(TOOLBAR);if(toolbar!=null){ViewGroup.LayoutParams lp=toolbar.getLayoutParams();lp.height=dp(a,32);toolbar.setLayoutParams(lp);toolbar.setBackgroundColor(p.card);styleText(toolbar);}
                WebView w=webView();if(w!=null){ViewGroup.LayoutParams lp=w.getLayoutParams();if(lp instanceof ViewGroup.MarginLayoutParams){((ViewGroup.MarginLayoutParams)lp).topMargin=dp(a,32);w.setLayoutParams(lp);}w.setBackgroundColor(p.page);}
                if(!onlineMedia)portal.send(w,"inspect",p.accent,this::webState);
            } else if(!player()){
                styleText(body);
                if(kind.equals("PrefsActivity"))body.postDelayed(()->{if(visible&&!a.isFinishing())styleText(body);},600);
                ListView candidate=findList(body);
                if(candidate!=null&&candidate!=list){
                    clearAdapter();list=candidate;list.setDividerHeight(dp(a,4));list.setPadding(dp(a,4),dp(a,4),dp(a,4),dp(a,4));list.setClipToPadding(false);
                    if(!pdf()&&list.getAdapter()!=null&&!(list.getAdapter() instanceof Rows)){rows=new Rows(list.getAdapter(),this);list.setAdapter(rows);}
                    list.setFocusable(true);list.requestFocus();
                }
                if(list!=null){list.setBackgroundColor(p.page);list.setDrawSelectorOnTop(true);list.setSelector(shape(a,0x00000000,p.accent));}
                if(rows!=null)rows.notifyDataSetChanged();
            }
        }
        void styleText(View x){
            if(x instanceof WebView)return;
            if(x instanceof ImageView){if(web())((ImageView)x).setColorFilter(p.text);return;}
            if(x instanceof TextView){TextView t=(TextView)x;t.setTextColor(p.text);if(web())for(Drawable d:t.getCompoundDrawablesRelative())if(d!=null)d.mutate().setTint(p.text);if(t.getTextSize()>dp(a,17))t.setTextSize(15);
                int id=t.getId();if(id==0x7f0a024e||id==0x7f0a022f){ViewGroup.LayoutParams lp=t.getLayoutParams();lp.height=dp(a,32);t.setLayoutParams(lp);t.setGravity(Gravity.CENTER_VERTICAL);t.setSingleLine(true);t.setEllipsize(TextUtils.TruncateAt.END);}}
            if(x instanceof ViewGroup){ViewGroup g=(ViewGroup)x;for(int i=0;i<g.getChildCount();i++)styleText(g.getChildAt(i));}
        }
        ListView findList(View x){if(x instanceof ListView)return (ListView)x;if(x instanceof ViewGroup){ViewGroup g=(ViewGroup)x;for(int i=0;i<g.getChildCount();i++){ListView l=findList(g.getChildAt(i));if(l!=null)return l;}}return null;}
        boolean ownedKey(int k){
            return softLeft(k)||softRight(k)||(full&&k==KeyEvent.KEYCODE_BACK)||(player()&&(ok(k)||direction(k)))||
                    (list!=null&&(ok(k)||direction(k)))||(web()&&Diagnostics.providerPage(webView()==null?null:webView().getUrl())&&((webEditable&&k==KeyEvent.KEYCODE_BACK)||(!webEditable&&(ok(k)||direction(k)))));
        }
        boolean handle(KeyEvent e){
            int k=e.getKeyCode();if(!ownedKey(k))return false;
            if(e.getAction()==KeyEvent.ACTION_DOWN){
                if(e.getRepeatCount()==0){pressed=k;pressTime=e.getDownTime();repeated=false;lastRepeat=SystemClock.uptimeMillis();return true;}
                if(pressed==k&&pressTime==e.getDownTime()&&(k==21||k==22||(!player()&&(k==19||k==20)))&&SystemClock.uptimeMillis()-lastRepeat>=140){
                    lastRepeat=SystemClock.uptimeMillis();repeated=true;action(k,true);
                }return true;
            }
            if(e.getAction()==KeyEvent.ACTION_UP){boolean valid=pressed==k&&pressTime==e.getDownTime()&&!e.isCanceled();pressed=-1;if(valid&&!repeated)action(k,false);return true;}
            return true;
        }
        void action(int k,boolean repeat){
            Diagnostics.key(k,repeat?"repeat":"release");
            if(softLeft(k)){options();return;}if(softRight(k)||(full&&k==KeyEvent.KEYCODE_BACK)||(web()&&webEditable&&k==KeyEvent.KEYCODE_BACK)){back();return;}
            if(player()){if(ok(k))toggle();else if(k==21||k==22)seek(k==21?-10000:10000);else if(k==19)fullscreen();else if(k==20)rotate();return;}
            if(web()){if(onlineMedia)webAction(k);else webNav(k);return;}
            if(list!=null){if(ok(k)){activate();return;}if(direction(k))move(k==19||k==21?-1:1);}
        }
        void back(){if(full){fullscreen();return;}if(web()&&webEditable){portal.send(webView(),"exit-edit",p.accent,this::webState);PortalNav.keyboard(a,webView(),false);return;}a.onBackPressed();}
        void activate(){
            if(player()){toggle();return;}if(web()){if(onlineMedia)webAction(23);else if(webEditable){WebView w=webView();if(w!=null){long t=SystemClock.uptimeMillis();w.dispatchKeyEvent(new KeyEvent(t,t,KeyEvent.ACTION_DOWN,KeyEvent.KEYCODE_ENTER,0));w.dispatchKeyEvent(new KeyEvent(t,t,KeyEvent.ACTION_UP,KeyEvent.KEYCODE_ENTER,0));}}else webNav(23);return;}
            if(list!=null){if(pdf()){move(1);return;}int pos=list.getSelectedItemPosition();if(pos<0)pos=list.getFirstVisiblePosition();
                if(pos>=0&&pos<list.getCount()){View child=list.getChildAt(pos-list.getFirstVisiblePosition());if(child!=null)list.performItemClick(child,pos,list.getItemIdAtPosition(pos));}return;}
            View v=a.getCurrentFocus();if(v!=null&&v.isClickable())v.performClick();
        }
        void move(int n){if(list==null||list.getCount()==0)return;int i=list.getSelectedItemPosition();if(i<0)i=list.getFirstVisiblePosition();list.setSelection(Math.max(0,Math.min(list.getCount()-1,i+n)));list.requestFocus();}
        Object playerObject()throws Exception{View v=a.findViewById(PLAYER);return v==null?null:v.getClass().getMethod("getPlayer").invoke(v);}
        Object call(Object o,String m,Class<?>[] types,Object... args)throws Exception{return o.getClass().getMethod(m,types).invoke(o,args);}
        void disableStockController(){try{View v=a.findViewById(PLAYER);if(v!=null)v.getClass().getMethod("setUseController",boolean.class).invoke(v,false);}catch(Exception e){Diagnostics.media("native_controller_unavailable",false);}}
        void toggle(){try{Object o=playerObject();if(o==null)return;boolean ready=(Boolean)call(o,"A",new Class<?>[0]);if((Boolean)call(o,"c",new Class<?>[]{int.class},1))call(o,"P",new Class<?>[]{boolean.class},!ready);Diagnostics.media("native_toggle",true);refreshPlayer();}catch(Exception e){Diagnostics.media("native_toggle",false);}}
        void seek(long delta){try{Object o=playerObject();if(o==null)return;int cmd=delta<0?11:12;if((Boolean)call(o,"c",new Class<?>[]{int.class},cmd))call(o,"i",new Class<?>[]{int.class,long.class},cmd,delta);Diagnostics.media("native_seek",true);refreshPlayer();}catch(Exception e){Diagnostics.media("native_seek",false);}}
        String clock(long n){if(n<0)return "--:--";long s=n/1000;return String.format(Locale.US,"%02d:%02d",s/60,s%60);}
        void refreshPlayer(){if(info==null)return;try{Object o=playerObject();if(o==null)return;long pos=(Long)call(o,"u",new Class<?>[0]),dur=(Long)call(o,"z",new Class<?>[0]);boolean play=(Boolean)call(o,"A",new Class<?>[0]);info.setText(clock(pos)+" / "+clock(dur));center.setText(play?"Pause":"Play");progress.setProgress(dur>0?(int)Math.min(1000,pos*1000/dur):0);if(SystemClock.elapsedRealtime()-lastSample>=5000){lastSample=SystemClock.elapsedRealtime();Diagnostics.nativeSample(play,pos,dur);}}catch(Exception ignored){}}
        void fullscreen(){full=!full;title.setVisibility(full?View.GONE:View.VISIBLE);chrome.setVisibility(full?View.GONE:View.VISIBLE);
            a.getWindow().getDecorView().setSystemUiVisibility(full?5894:0);Diagnostics.media("fullscreen",full);}
        void rotate(){boolean land=a.getResources().getConfiguration().orientation==Configuration.ORIENTATION_LANDSCAPE;a.setRequestedOrientation(land?android.content.pm.ActivityInfo.SCREEN_ORIENTATION_PORTRAIT:android.content.pm.ActivityInfo.SCREEN_ORIENTATION_LANDSCAPE);}
        void webState(JSONObject value){
            if(!web()||onlineMedia||!visible)return;
            if(value==null){webEditable=false;center.setText("OK");backLabel.setText("Back");return;}
            boolean editing=value.optBoolean("editing");webEditable=editing;
            String role=value.optString("selected"),result=value.optString("result");
            if(editing){center.setText("Enter");backLabel.setText("Done");if("edit".equals(result))PortalNav.keyboard(a,webView(),true);}
            else {
                backLabel.setText("Back");
                center.setText("search".equals(role)||"edit".equals(role)||"select".equals(role)?"Edit":value.optBoolean("selectedVisible")?"Open":"OK");
                if("edit-exit".equals(result))PortalNav.keyboard(a,webView(),false);
            }
            if("blocked".equals(result))Toast.makeText(a,"External page unavailable",Toast.LENGTH_SHORT).show();
            if("stale".equals(result))Toast.makeText(a,"Page changed. Select again.",Toast.LENGTH_SHORT).show();
            if("search-unavailable".equals(result))Toast.makeText(a,"Use Page controls or the search button",Toast.LENGTH_SHORT).show();
            if("delivered".equals(result))main.postDelayed(()->{if(visible&&!onlineMedia)portal.send(webView(),"inspect",p.accent,this::webState);},350);
        }
        void webNav(int k){
            WebView w=webView();if(w==null||!Diagnostics.providerPage(w.getUrl()))return;
            // A physical tap only changes logical selection. Explicit OK is
            // needed to enter edit mode; actual text/caret keys then go to
            // the original WebView and Done/Back exits without leaving the site.
            String op=ok(k)?"ok":k==19?"up":k==20?"down":k==21?"left":"right";
            portal.send(w,op,p.accent,this::webState);
        }
        void pageControls(){
            WebView w=webView();
            portal.send(w,"controls",p.accent,value->{
                if(!visible||value==null)return;
                JSONObject controls=value.optJSONObject("controls");if(controls==null)return;
                JSONArray items=controls.optJSONArray("items");int token=controls.optInt("token",-1);
                if(items==null||items.length()==0||token<0){Toast.makeText(a,"No visible page controls. Use arrows to scroll.",Toast.LENGTH_SHORT).show();return;}
                ArrayList<String> names=new ArrayList<>();ArrayList<Runnable> actions=new ArrayList<>();
                for(int i=0;i<Math.min(80,items.length());i++){
                    JSONObject item=items.optJSONObject(i);if(item==null)continue;
                    final int index=item.optInt("i",-1);if(index<0||index>=80)continue;
                    String role=item.optString("kind"),label=item.optString("label");
                    // These labels are displayed only in this temporary menu.
                    // They are not persisted or passed to Diagnostics.
                    String type="link".equals(role)?"Link":"search".equals(role)?"Search":"edit".equals(role)||"select".equals(role)?"Edit":"toggle".equals(role)?"Toggle":"Action";
                    if(label.length()>96)label=label.substring(0,96);
                    label=label.replaceAll("[\\x00-\\x1f\\x7f]"," ").trim();
                    names.add(label.isEmpty()?type+" "+(i+1):label);
                    actions.add(()->portal.send(webView(),"choose",index,token,p.accent,this::webState));
                }
                if(!names.isEmpty())menu(nativeLabel("Page controls","פקדי העמוד"),names,actions);
            });
        }
        String nativeLabel(String en,String he){
            String language=a.getResources().getConfiguration().getLocales().get(0).getLanguage();
            return "he".equals(language)||"iw".equals(language)?he:en;
        }
        String toolbarLabel(int id,CharSequence original){
            if(id==DOWNLOADS)return nativeLabel("Downloads","הורדות");
            if(id==SETTINGS)return nativeLabel("Settings","הגדרות");
            return original==null?"":original.toString();
        }
        void toolbarAction(int id){
            View action=a.findViewById(id);
            if(action!=null&&action.isShown()&&action.isEnabled()&&action.isClickable()&&action.performClick())return;
            View toolbar=a.findViewById(TOOLBAR);
            try{
                Object raw=toolbar==null?null:toolbar.getClass().getMethod("getMenu").invoke(toolbar);
                if(raw instanceof android.view.Menu){
                    android.view.Menu m=(android.view.Menu)raw;
                    android.view.MenuItem item=m.findItem(id);
                    if(item!=null&&item.isVisible()&&item.isEnabled()&&m.performIdentifierAction(id,0))return;
                }
            }catch(Exception ignored){}
            appMenu();
        }
        void appMenu(){
            View toolbar=a.findViewById(TOOLBAR);
            ArrayList<String> labels=new ArrayList<>();ArrayList<Runnable> actions=new ArrayList<>();
            if(toolbar!=null){
                try{
                    Object raw=toolbar.getClass().getMethod("getMenu").invoke(toolbar);
                    if(raw instanceof android.view.Menu){
                        android.view.Menu m=(android.view.Menu)raw;
                        for(int i=0;i<m.size();i++){
                            android.view.MenuItem item=m.getItem(i);
                            if(!item.isVisible()||!item.isEnabled()||item.getTitle()==null||item.getTitle().length()==0)continue;
                            final int id=item.getItemId();labels.add(toolbarLabel(id,item.getTitle()));
                            actions.add(()->{if(!m.performIdentifierAction(id,0)){View v=a.findViewById(id);if(v!=null&&v.isShown()&&v.isClickable())v.performClick();}});
                        }
                    }
                }catch(Exception ignored){}
                if(labels.isEmpty())toolbarActions(toolbar,labels,actions);
            }
            if(!labels.isEmpty()){menu("App menu",labels,actions);return;}
            try{if(toolbar!=null)toolbar.getClass().getMethod("showOverflowMenu").invoke(toolbar);else a.openOptionsMenu();}catch(Exception e){a.openOptionsMenu();}
        }
        void toolbarActions(View v,ArrayList<String> labels,ArrayList<Runnable> actions){
            if(!v.isShown()||!v.isEnabled()||labels.size()>=12)return;
            if(v.isClickable()){
                CharSequence text=v.getContentDescription();
                if((text==null||text.length()==0)&&v instanceof TextView)text=((TextView)v).getText();
                if((text==null||text.length()==0))text=v.getTooltipText();
                if(text!=null&&text.length()>0){labels.add(toolbarLabel(v.getId(),text));actions.add(v::performClick);return;}
            }
            if(v instanceof ViewGroup){ViewGroup g=(ViewGroup)v;for(int i=0;i<g.getChildCount();i++)toolbarActions(g.getChildAt(i),labels,actions);}
        }
        void webAction(int k){WebView w=webView();if(w==null||!Diagnostics.providerPage(w.getUrl()))return;
            String op=ok(k)?"toggle":k==21?"back":k==22?"forward":k==19?"fullscreen":"rotate";
            if("rotate".equals(op)){rotate();return;}
            // Only the selected standard media element; never infer or export credentials
            // or fetch alternate streams. If ambiguous, leave original control intact.
            String js="(function(){let m=Array.from(document.querySelectorAll('video,audio')).filter(x=>!x.paused||x.readyState>0||x.getClientRects().length>0);if(m.length!==1)return false;let e=m[0];"+
                    (op.equals("toggle")?"if(e.paused)e.play().catch(()=>{});else e.pause();":op.equals("fullscreen")?"if(e.tagName!=='VIDEO')return false;if(document.fullscreenElement)document.exitFullscreen();else if(e.requestFullscreen)e.requestFullscreen().catch(()=>{});else return false;":"if(!e.seekable.length)return false;e.currentTime=Math.max(e.seekable.start(0),Math.min(e.seekable.end(e.seekable.length-1),e.currentTime+"+(op.equals("back")?"-10":"10")+"));")+
                    "return true;})()";
            w.evaluateJavascript(js,v->Diagnostics.media("web_"+op,"true".equals(v)));
        }
        void options(){
            ArrayList<String> names=new ArrayList<>();ArrayList<Runnable> actions=new ArrayList<>();
            if(web()){
                if(webEditable){portal.send(webView(),"exit-edit",p.accent,this::webState);PortalNav.keyboard(a,webView(),false);}
                names.add(nativeLabel("Page controls","פקדי העמוד"));actions.add(()->{onlineMedia=false;pageControls();});
                names.add(nativeLabel("Search field","שדה חיפוש"));actions.add(()->{onlineMedia=false;portal.send(webView(),"search",p.accent,this::webState);});
                names.add(nativeLabel("Downloads","הורדות"));actions.add(()->toolbarAction(DOWNLOADS));
                names.add(nativeLabel("Settings","הגדרות"));actions.add(()->toolbarAction(SETTINGS));
                names.add(onlineMedia?"Online navigation mode":"Online playback keys");actions.add(()->{
                    onlineMedia=!onlineMedia;
                    if(onlineMedia){portal.send(webView(),"exit-edit",p.accent,null);PortalNav.keyboard(a,webView(),false);webEditable=false;center.setText("Play/Pause");backLabel.setText("Back");}
                    else portal.send(webView(),"inspect",p.accent,this::webState);
                });
            }
            if(list!=null&&!pdf()){names.add("Item actions");actions.add(()->{int i=list.getSelectedItemPosition();if(i<0)i=list.getFirstVisiblePosition();View v=list.getChildAt(i-list.getFirstVisiblePosition());if(v!=null&&list.getOnItemLongClickListener()!=null)list.getOnItemLongClickListener().onItemLongClick(list,v,i,list.getItemIdAtPosition(i));});}
            if(player()){names.add("Restart");actions.add(()->{try{Object o=playerObject();if(o!=null)seek(-Math.max(0L,(Long)call(o,"u",new Class<?>[0])));}catch(Exception ignored){}});names.add("Fullscreen");actions.add(this::fullscreen);names.add("Rotate");actions.add(this::rotate);}
            names.add("Theme");actions.add(this::theme);names.add("Export diagnostics");actions.add(()->{if(web())Diagnostics.sample(webView(),()->Diagnostics.export(a));else Diagnostics.export(a);});
            menu("Options",names,actions);
        }
        void theme(){ArrayList<String> n=new ArrayList<>(Arrays.asList("Follow system","Light","Dark"));ArrayList<Runnable> acts=new ArrayList<>();for(int i=0;i<n.size();i++){final int j=i;acts.add(()->{a.getSharedPreferences("ShomerV2",0).edit().putInt("theme",j).apply();apply();});}menu("Theme",n,acts);}
        void menu(String titleText,ArrayList<String> names,ArrayList<Runnable> actions){
            Dialog d=new Dialog(a);dialog=d;d.requestWindowFeature(Window.FEATURE_NO_TITLE);
            LinearLayout l=new LinearLayout(a);l.setOrientation(LinearLayout.VERTICAL);l.setBackgroundColor(p.page);l.setPadding(dp(a,4),0,dp(a,4),dp(a,4));
            TextView heading=label(a,titleText,p.text,15);heading.setTypeface(null,android.graphics.Typeface.BOLD);l.addView(heading,new LinearLayout.LayoutParams(-1,dp(a,32)));
            ListView lv=new ListView(a);lv.setDividerHeight(dp(a,4));lv.setSelector(shape(a,0x00000000,p.accent));lv.setDrawSelectorOnTop(true);
            final int[] chosen={0},confirm={-1};
            BaseAdapter adapter=new BaseAdapter(){public int getCount(){return names.size();}public Object getItem(int i){return names.get(i);}public long getItemId(int i){return i;}public View getView(int i,View old,ViewGroup parent){
                TextView row=label(a,names.get(i),p.text,15);row.setTextDirection(View.TEXT_DIRECTION_FIRST_STRONG);row.setTextAlignment(View.TEXT_ALIGNMENT_TEXT_START);row.setPadding(dp(a,8),0,dp(a,8),0);
                // Physical selection remains visible even when Android's
                // touch-mode ListView has no framework focus selection.
                boolean selected=i==chosen[0];row.setSelected(selected);row.setBackground(shape(a,selected?p.ring:p.card,selected?p.accent:0));
                row.setAccessibilityDelegate(new View.AccessibilityDelegate(){@Override public void onInitializeAccessibilityNodeInfo(View host,android.view.accessibility.AccessibilityNodeInfo node){super.onInitializeAccessibilityNodeInfo(host,node);node.setSelected(i==chosen[0]);}});
                row.setLayoutParams(new AbsListView.LayoutParams(-1,dp(a,44)));return row;}};
            lv.setAdapter(adapter);
            l.addView(lv,new LinearLayout.LayoutParams(-1,Math.min(dp(a,44*names.size()+4*(names.size()-1)),dp(a,192))));
            TextView hints=label(a,"             OK             Back",p.accent,13);hints.setGravity(Gravity.CENTER);hints.setFocusable(false);l.addView(hints,new LinearLayout.LayoutParams(-1,dp(a,32)));
            d.setContentView(l);
            lv.setOnItemClickListener((parent,v,i,id)->{d.dismiss();actions.get(i).run();});d.setOnDismissListener(x->{if(dialog==d)dialog=null;});
            d.show();Window w=d.getWindow();if(w!=null){w.setBackgroundDrawableResource(android.R.color.transparent);w.setLayout(-1,-2);w.setGravity(Gravity.BOTTOM);}
            lv.requestFocusFromTouch();lv.setSelection(0);lv.requestFocus();
            d.setOnKeyListener((x,k,e)->{
                if(softRight(k)){if(e.getAction()==KeyEvent.ACTION_UP)d.dismiss();return true;}
                if(k==KeyEvent.KEYCODE_DPAD_UP||k==KeyEvent.KEYCODE_DPAD_DOWN){
                    if(e.getAction()==KeyEvent.ACTION_DOWN){
                        int next=Math.max(0,Math.min(names.size()-1,chosen[0]+(k==KeyEvent.KEYCODE_DPAD_UP?-1:1)));
                        if(next!=chosen[0]){
                            chosen[0]=next;adapter.notifyDataSetChanged();lv.setSelection(next);
                        }
                    }return true;
                }
                if(ok(k)){
                    if(e.getAction()==KeyEvent.ACTION_DOWN&&e.getRepeatCount()==0)confirm[0]=k;
                    else if(e.getAction()==KeyEvent.ACTION_UP){boolean valid=confirm[0]==k&&!e.isCanceled();confirm[0]=-1;
                        if(valid&&!names.isEmpty()){int i=chosen[0];d.dismiss();actions.get(i).run();}}
                    return true;
                }
                return false; // Android Back, original touch actions, other keys.
            });
        }
    }
    static final class Rows extends BaseAdapter{
        final ListAdapter base;final Screen s;final DataSetObserver obs=new DataSetObserver(){public void onChanged(){notifyDataSetChanged();}public void onInvalidated(){notifyDataSetInvalidated();}};
        Rows(ListAdapter a,Screen s){base=a;this.s=s;base.registerDataSetObserver(obs);}
        void close(){base.unregisterDataSetObserver(obs);}
        public int getCount(){return base.getCount();}public Object getItem(int i){return base.getItem(i);}public long getItemId(int i){return base.getItemId(i);}
        public boolean hasStableIds(){return base.hasStableIds();}public boolean areAllItemsEnabled(){return base.areAllItemsEnabled();}public boolean isEnabled(int i){return base.isEnabled(i);}
        public int getViewTypeCount(){return base.getViewTypeCount();}public int getItemViewType(int i){return base.getItemViewType(i);}
        public View getView(int pos,View convert,ViewGroup parent){
            View row=base.getView(pos,convert,parent);Palette p=s.p;Activity a=s.a;
            row.setBackground(shape(a,p.card,0));row.setMinimumHeight(dp(a,44));row.setLayoutParams(new AbsListView.LayoutParams(-1,dp(a,48)));
            if(row instanceof RelativeLayout){RelativeLayout r=(RelativeLayout)row;for(int i=0;i<r.getChildCount();i++){
                View ch=r.getChildAt(i);ViewGroup.LayoutParams raw=ch.getLayoutParams();if(!(raw instanceof RelativeLayout.LayoutParams))continue;
                RelativeLayout.LayoutParams lp=(RelativeLayout.LayoutParams)raw;
                if(ch instanceof ImageView){lp.width=dp(a,32);lp.height=dp(a,32);lp.topMargin=dp(a,8);lp.setMarginStart(dp(a,6));ch.setMinimumWidth(0);ch.setMinimumHeight(0);}
                else if(ch instanceof TextView){TextView t=(TextView)ch;lp.height=dp(a,44);lp.topMargin=dp(a,2);lp.setMarginStart(dp(a,44));lp.setMarginEnd(dp(a,6));t.setTextSize(15);t.setTextColor(p.text);t.setMaxHeight(dp(a,44));t.setMaxLines(2);t.setEllipsize(TextUtils.TruncateAt.END);t.setGravity(Gravity.CENTER_VERTICAL);}
                ch.setLayoutParams(lp);
            }}return row;
        }
    }
}
