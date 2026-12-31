package com.shomer.kolh.nativeui;

import android.Manifest;
import android.app.*;
import android.content.*;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.Color;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.*;
import android.view.*;
import android.view.inputmethod.EditorInfo;
import android.widget.*;
import com.khl.kiosk.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.*;

public final class HomeActivity extends Activity {
    private final Handler main=new Handler(Looper.getMainLooper());
    private final ThreadPoolExecutor io=(ThreadPoolExecutor)Executors.newFixedThreadPool(2);
    // Playback resolution must not wait behind catalog downloads or slow list requests.
    private final ThreadPoolExecutor mediaIo=new ThreadPoolExecutor(0,1,10,TimeUnit.SECONDS,new LinkedBlockingQueue<Runnable>());
    private final ArrayDeque<Screen> stack=new ArrayDeque<>();
    private Provider provider=new Provider();
    private ListeningHistory history;private LegacyStore store; private Downloads downloads; private Catalog catalog; private Look look;
    private ListView list; private boolean active,he,videoOnly;private volatile boolean closed;private int epoch,keyEpoch,pressed=-1;
    private boolean downloadReceiverRegistered;private Runnable afterPermission;private Screen permissionScreen;private int permissionGeneration;private Catalog.Update availableUpdate;private boolean catalogChecked,catalogUpdating;
    private final boolean[] languages={true,true,true,false,false,false};
    private boolean shortFiles=false;private String query="";private boolean exact=false,include=false;
    private static final int STORAGE=41;
    private static final class WarmSearch {final long time=SystemClock.elapsedRealtime();final SearchPage page;WarmSearch(SearchPage p){page=p;}}
    private final LinkedHashMap<String,WarmSearch> warmSearch=new LinkedHashMap<>(8,.75f,true);
    private int warmVersion;
    private SearchPage warmPage(String key,Callable<SearchPage> work)throws Exception{
        int version;synchronized(warmSearch){WarmSearch e=warmSearch.get(key);if(e!=null&&SystemClock.elapsedRealtime()-e.time<120000)return e.page;version=warmVersion;}
        SearchPage page=work.call();synchronized(warmSearch){if(warmVersion==version&&page.fallback.isEmpty()){warmSearch.put(key,new WarmSearch(page));while(warmSearch.size()>6)warmSearch.remove(warmSearch.keySet().iterator().next());}}return page;
    }
    private void expireSearch(String key){synchronized(warmSearch){warmVersion++;if(key==null)warmSearch.clear();else warmSearch.remove(key);}}
    static class Row {
        final String id,title,sub;final Runnable press;Runnable bookmark,delete;String deleteName;
        Row(String id,String title,String sub,Runnable press){this.id=id;this.title=title;this.sub=sub;this.press=press;}
    }
    static class Screen {
        final String key,title;String subtitle="",leftLabel="",rightLabel="";
        List<Row> rows=new ArrayList<>();Runnable left,right,refresh,filterAction;boolean filter,loading,busy,displayVideo;volatile int generation;int selection;
        String selectedId; Future<?> future;
        Screen(String key,String title){this.key=key;this.title=title;}
    }
    // Refresh invalidation must not let cancelled network work refill a newer query cache.
    static class QueryCache<T>{private int version;private T value;
        synchronized void clear(){version++;value=null;}
        T get(Callable<T> work)throws Exception{int stamp;synchronized(this){if(value!=null)return value;stamp=version;}T loaded=work.call();synchronized(this){if(version==stamp)value=loaded;}return loaded;}
    }
    static class SearchPage {final List<Provider.Hit> hits;final String fallback;final Set<String> failedFolderChecks=Collections.synchronizedSet(new HashSet<>());
        SearchPage(List<Provider.Hit> h,String f){hits=h;fallback=f;}
    }
    // Original MainMenu/FileDetails registered for these DownloadManager events.
    // Accept only jobs confirmed to belong to this package and current download roots.
    private final BroadcastReceiver downloadEvents=new BroadcastReceiver(){@Override public void onReceive(Context context,Intent intent){
        String action=intent.getAction();boolean clicked=DownloadManager.ACTION_NOTIFICATION_CLICKED.equals(action);
        final long[] ids=clicked?intent.getLongArrayExtra(DownloadManager.EXTRA_NOTIFICATION_CLICK_DOWNLOAD_IDS):new long[]{intent.getLongExtra(DownloadManager.EXTRA_DOWNLOAD_ID,-1)};
        if(ids==null||ids.length==0||closed||!active)return;
        io.execute(()->{try{for(Downloads.Job j:downloads.jobs())for(long id:ids)if(id==j.id){
            main.post(()->{if(closed||!active)return;
                if(clicked){if(curr().key.equals("queue"))queueRows(curr());else downloadQueue();}
                else{if(curr().key.equals("queue"))queueRows(curr());if(j.status==DownloadManager.STATUS_SUCCESSFUL)notice(t("Download completed","ההורדה הושלמה"));else if(j.status==DownloadManager.STATUS_FAILED)notice(t("Download failed","ההורדה נכשלה"));}
            });return;
        }}catch(RuntimeException ignored){}});
    }};
    private String t(String en,String heb){return he?heb:en;}
    private Row row(String id,String title,String sub,Runnable action){return new Row(id,title,sub,action);}
    private Screen curr(){return stack.peek();}
    @Override public void onCreate(Bundle state){
        setTheme(Look.activityTheme(this));super.onCreate(state);PlaybackDiagnostics.homeOpen(this);requestWindowFeature(Window.FEATURE_NO_TITLE);TclMenuBar.beforeContent(this);
        store=new LegacyStore(this);history=new ListeningHistory(this);downloads=new Downloads(this);catalog=new Catalog(this);
        store.app.getSettings();he=Boolean.TRUE.equals(store.app.UseHebrew());
        home();String startup=getSharedPreferences("ShomerNative",0).getString("startup","home");if("search".equals(startup))searchMenu();else if("live".equals(startup))liveMenu();else if("library".equals(startup))library();PlayerGuide.showFirst(this,he);io.execute(()->{try{catalog.installIfMissing();main.post(()->maybeCatalog());}catch(Exception e){main.post(()->{if(!closed)notice(t("Catalog could not be initialized","לא ניתן להכין את המאגר"));});}});
    }
    @Override protected void onResume(){super.onResume();PlaybackDiagnostics.add("home resumed");active=true;if(!downloadReceiverRegistered){IntentFilter events=new IntentFilter(DownloadManager.ACTION_DOWNLOAD_COMPLETE);events.addAction(DownloadManager.ACTION_NOTIFICATION_CLICKED);registerReceiver(downloadEvents,events);downloadReceiverRegistered=true;}if(!stack.isEmpty()&&curr().key.equals("queue"))queueRows(curr()); if(curr()!=null&&curr().key.equals("home")){homeRows(curr());render();maybeCatalog();}}
    @Override protected void onPause(){PlaybackDiagnostics.add("home paused");PlaybackDiagnostics.checkpoint();active=false;pressed=-1;super.onPause();}
    @Override protected void onDestroy(){if(isFinishing()&&!isChangingConfigurations())PlaybackDiagnostics.homeClose();else PlaybackDiagnostics.add("home destroyed");closed=true;io.shutdownNow();mediaIo.shutdownNow();main.removeCallbacksAndMessages(null);super.onDestroy();}
    @Override public void onWindowFocusChanged(boolean focus){super.onWindowFocusChanged(focus);if(focus&&look!=null){look.systemBars(this);TclMenuBar.afterContent(this);if(list!=null&&getCurrentFocus()==null)list.requestFocus();}}
    @Override public void onConfigurationChanged(Configuration c){super.onConfigurationChanged(c);remember();render();}
    private void remember(){Screen s=curr();if(s!=null&&list!=null&&!s.loading){int p=list.getSelectedItemPosition();if(p>=0&&p<s.rows.size()){s.selection=p;s.selectedId=s.rows.get(p).id;}}}
    private void push(Screen s){PlaybackDiagnostics.add("screen enter="+s.key);remember();stack.push(s);render();}
    private void invalidate(Screen s){s.generation++;s.busy=false;if(s.future!=null)s.future.cancel(true);io.purge();mediaIo.purge();}
    private void pop(){if(stack.size()>1){Screen old=stack.pop();PlaybackDiagnostics.add("screen leave="+old.key);invalidate(old);Screen parent=curr();if(parent.key.equals("home")){videoOnly=false;homeRows(parent);}if(parent.filter&&parent.displayVideo!=videoOnly){if(parent.filterAction!=null)parent.filterAction.run();else refresh(parent);}else render();}else finish();}
    private void refresh(Screen s){if(curr()==s&&s.refresh!=null)s.refresh.run();}
    private boolean alive(Screen s,int g){return s!=null&&!closed&&stack.contains(s)&&s.generation==g;}
    private void load(Screen s,Callable<List<Row>> work){
        PlaybackDiagnostics.add("load screen="+s.key+" result=started");if(curr()==s)remember();invalidate(s);final int g=s.generation;s.loading=true;s.displayVideo=videoOnly;
        s.rows=new ArrayList<>(Collections.singletonList(row("loading",t("Loading…","טוען…"),t("Back to cancel","חזרה לביטול"),null)));
        if(curr()==s)render();s.future=io.submit(()->{
            try{List<Row> result=work.call();main.post(()->{if(!alive(s,g))return;PlaybackDiagnostics.add("load screen="+s.key+" result=success count="+result.size());s.loading=false;s.rows=result;
                if(result.isEmpty())s.rows=new ArrayList<>(Collections.singletonList(row("empty",t("No items found","לא נמצאו פריטים"),t("Retry or go back","נסה שוב או חזור"),s.refresh)));if(curr()==s)render();
            });}catch(Exception e){main.post(()->{if(!alive(s,g))return;PlaybackDiagnostics.add("load screen="+s.key+" result=failed");s.loading=false;s.rows=new ArrayList<>(Collections.singletonList(row("error",t("Could not load","לא ניתן לטעון"),(e.getMessage()!=null&&e.getMessage().matches("Provider HTTP [0-9]{3}")?e.getMessage()+" • "+t("Retry","נסה שוב"):(e instanceof java.net.SocketTimeoutException?t("Provider timed out • Retry","תם זמן ההמתנה • נסה שוב"):t("Check connection • Retry","בדוק חיבור • נסה שוב"))),s.refresh)));if(curr()==s)render();});}
        });
    }
    private final class Adapter extends BaseAdapter{
        final Screen s;final Look l;Adapter(Screen s,Look l){this.s=s;this.l=l;}
        public int getCount(){return s.rows.size();}public Object getItem(int p){return s.rows.get(p);}public long getItemId(int p){return s.rows.get(p).id.hashCode();}
        @Override public boolean isEnabled(int p){return s.rows.get(p).press!=null;}
        public View getView(int pos,View convert,ViewGroup parent){
            LinearLayout box;TextView title,sub;
            if(convert==null){box=l.vertical();box.setPadding(l.dp(10),l.dp(5),l.dp(10),l.dp(5));box.setMinimumHeight(l.dp(44));box.setBackground(l.rowBackground());
                title=l.label("",15,l.text,true);title.setMaxLines(2);title.setEllipsize(android.text.TextUtils.TruncateAt.END);
                sub=l.label("",12,l.secondary,false);sub.setMaxLines(2);sub.setEllipsize(android.text.TextUtils.TruncateAt.END);
                box.addView(title,new LinearLayout.LayoutParams(-1,-2));box.addView(sub,new LinearLayout.LayoutParams(-1,-2));box.setGravity(Gravity.CENTER_VERTICAL);
                box.setTag(new TextView[]{title,sub});
            }else{box=(LinearLayout)convert;TextView[] views=(TextView[])box.getTag();title=views[0];sub=views[1];}
            Row r=s.rows.get(pos);title.setText(r.title);sub.setText(r.sub);sub.setVisibility(r.sub.isEmpty()?View.GONE:View.VISIBLE);
            int gravity=Boolean.TRUE.equals(store.app.RightJustify())?Gravity.RIGHT|Gravity.CENTER_VERTICAL:Gravity.LEFT|Gravity.CENTER_VERTICAL;
            title.setGravity(gravity);sub.setGravity(gravity);
            title.setTextDirection(he?View.TEXT_DIRECTION_RTL:View.TEXT_DIRECTION_FIRST_STRONG);sub.setTextDirection(he?View.TEXT_DIRECTION_RTL:View.TEXT_DIRECTION_FIRST_STRONG);
            box.setContentDescription(r.title+(r.sub.isEmpty()?"":", "+r.sub));return box;
        }
    }
    private void render(){
        if(closed||curr()==null)return;pressed=-1;epoch++;Screen s=curr();look=new Look(this);look.systemBars(this);LinearLayout root=look.vertical();
        TextView heading=look.label(s.title,18,look.text,true);heading.setPadding(look.dp(10),0,look.dp(10),0);heading.setBackgroundColor(look.bar);heading.setSingleLine(true);heading.setEllipsize(android.text.TextUtils.TruncateAt.END);root.addView(heading,new LinearLayout.LayoutParams(-1,look.dp(32)));
        if(!s.subtitle.isEmpty()){TextView meta=look.label(s.subtitle,12,look.secondary,false);meta.setPadding(look.dp(10),look.dp(4),look.dp(10),look.dp(3));meta.setMaxLines(2);root.addView(meta,new LinearLayout.LayoutParams(-1,-2));}
        list=new ListView(this);list.setCacheColorHint(Color.TRANSPARENT);list.setBackgroundColor(look.page);list.setPadding(look.dp(6),look.dp(4),look.dp(6),look.dp(4));list.setDivider(new android.graphics.drawable.ColorDrawable(look.page));list.setDividerHeight(look.dp(3));list.setSelector(new android.graphics.drawable.ColorDrawable(Color.TRANSPARENT));list.setItemsCanFocus(false);list.setAdapter(new Adapter(s,look));list.setFocusable(true);
        list.setOnItemClickListener((p,v,i,id)->{if(curr()==s)select(s,i);});
        list.setOnItemSelectedListener(new android.widget.AdapterView.OnItemSelectedListener(){public void onItemSelected(android.widget.AdapterView<?> p,View v,int i,long id){if(curr()==s&&!s.loading&&i>=0&&i<s.rows.size()){s.selection=i;s.selectedId=s.rows.get(i).id;}}public void onNothingSelected(android.widget.AdapterView<?> p){}});
        root.addView(list,new LinearLayout.LayoutParams(-1,0,1));
        LinearLayout bar=look.horizontal();bar.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);bar.setBackgroundColor(look.bar);
        String l=s.leftLabel.isEmpty()?t("Options","אפשרויות"):s.leftLabel;
        String r=s.rightLabel.isEmpty()?t("Back","חזור"):s.rightLabel;
        bar.addView(look.soft(l,()->left(s)),new LinearLayout.LayoutParams(0,look.dp(32),1));
        bar.addView(look.soft(t("OK","בחר"),()->select(s,list.getSelectedItemPosition())),new LinearLayout.LayoutParams(0,look.dp(32),1));
        bar.addView(look.soft(r,()->right(s)),new LinearLayout.LayoutParams(0,look.dp(32),1));root.addView(bar);
        setContentView(root);TclMenuBar.afterContent(this);list.requestFocus();
        int pos=Math.max(0,Math.min(s.selection,s.rows.size()-1));if(s.selectedId!=null)for(int i=0;i<s.rows.size();i++)if(s.selectedId.equals(s.rows.get(i).id)){pos=i;break;}
        if(!s.rows.isEmpty()){list.setSelection(pos);s.selection=pos;}
    }
    private void select(Screen s,int i){if(s!=curr()||s.loading||s.busy||i<0||i>=s.rows.size())return;remember();Runnable press=s.rows.get(i).press;if(press!=null){PlaybackDiagnostics.add("screen select="+s.key);press.run();}}
    private boolean custom(int code){return code==KeyEvent.KEYCODE_SOFT_LEFT||code==KeyEvent.KEYCODE_F1||code==KeyEvent.KEYCODE_MENU||code==KeyEvent.KEYCODE_SOFT_RIGHT||code==KeyEvent.KEYCODE_F2||code==KeyEvent.KEYCODE_DPAD_CENTER||code==KeyEvent.KEYCODE_ENTER||code==KeyEvent.KEYCODE_NUMPAD_ENTER;}
    @Override public boolean dispatchKeyEvent(KeyEvent e){if(custom(e.getKeyCode())){if(e.getAction()==KeyEvent.ACTION_DOWN)return onKeyDown(e.getKeyCode(),e);if(e.getAction()==KeyEvent.ACTION_UP)return onKeyUp(e.getKeyCode(),e);return true;}return super.dispatchKeyEvent(e);}
    @Override public boolean onKeyDown(int code,KeyEvent e){if(custom(code)){if(e.getRepeatCount()==0){pressed=code;keyEpoch=epoch;}return true;}return super.onKeyDown(code,e);}
    @Override public boolean onKeyUp(int code,KeyEvent e){
        if(custom(code)){boolean ok=pressed==code&&keyEpoch==epoch&&!e.isCanceled();pressed=-1;if(ok&&curr()!=null){Screen s=curr();if(code==KeyEvent.KEYCODE_SOFT_LEFT||code==KeyEvent.KEYCODE_F1||code==KeyEvent.KEYCODE_MENU)left(s);else if(code==KeyEvent.KEYCODE_SOFT_RIGHT||code==KeyEvent.KEYCODE_F2)right(s);else select(s,list.getSelectedItemPosition());}return true;}
        return super.onKeyUp(code,e);
    }
    @Override public void onBackPressed(){if(curr()!=null)right(curr());else finish();}
    private void left(Screen s){if(curr()!=s)return;remember();if(s.left!=null){s.left.run();return;}options(s);}
    private void right(Screen s){if(curr()!=s)return;if(s.right!=null)s.right.run();else pop();}
    private void notice(String title){Toast.makeText(this,title,Toast.LENGTH_SHORT).show();}
    private void confirm(String title,String message,Runnable action){AlertDialog d=new AlertDialog.Builder(this,look.dialogTheme()).setTitle(title).setMessage(message).setNegativeButton(t("Cancel","בטל"),null).setPositiveButton(t("OK","אישור"),(dialog,w)->action.run()).show();look.dialog(d);}
    interface TextAction{void accept(String text);}
    private void input(String title,String value,boolean secret,TextAction action){
        EditText field=new EditText(this);field.setSingleLine(true);field.setText(value);if(secret)field.setInputType(android.text.InputType.TYPE_CLASS_TEXT|android.text.InputType.TYPE_TEXT_VARIATION_PASSWORD);field.setImeOptions(EditorInfo.IME_ACTION_DONE);
        AlertDialog d=new AlertDialog.Builder(this,look.dialogTheme()).setTitle(title).setView(field).setNegativeButton(t("Cancel","בטל"),null).setPositiveButton(t("OK","אישור"),(dlg,w)->action.accept(field.getText().toString())).create();
        d.setOnShowListener(x->{field.requestFocus();field.setSelection(field.length());});field.setOnEditorActionListener((v,id,event)->{if(id==EditorInfo.IME_ACTION_DONE){String s=field.getText().toString();d.dismiss();action.accept(s);return true;}return false;});d.show();look.dialog(d);
    }
    private void menuItem(Screen menu,String id,String title,Runnable action){menu.rows.add(row(id,title,"",()->{pop();action.run();}));}
    private void options(Screen original){
        Screen menu=new Screen("options",t("Options","אפשרויות"));menu.leftLabel=t("Close","סגור");menu.left=()->pop();
        Row item=original.selection>=0&&original.selection<original.rows.size()?original.rows.get(original.selection):null;
        if(item!=null&&item.bookmark!=null)menuItem(menu,"bookmark",t("Save bookmark","שמור סימניה"),item.bookmark);
        if(item!=null&&item.delete!=null)menuItem(menu,"delete",Provider.first(item.deleteName,t("Delete","מחק")),item.delete);
        if(original.filter)menuItem(menu,"video",videoOnly?t("Show audio & video","הצג אודיו ווידאו"):t("Video only","וידאו בלבד"),()->{videoOnly=!videoOnly;if(original.filterAction!=null)original.filterAction.run();else refresh(original);});
        if(original.refresh!=null)menuItem(menu,"retry",t("Refresh","רענן"),()->refresh(original));
        if(!original.key.equals("settings"))menuItem(menu,"settings",t("Settings","הגדרות"),this::settings);
        if(!original.key.equals("home"))menuItem(menu,"home",t("Home","בית"),()->{while(stack.size()>1)invalidate(stack.pop());videoOnly=false;render();});
        if(PlaybackService.hasActiveSession())menuItem(menu,"playing",t("Now playing","מנגן כעת"),this::returnToPlayer);
        menuItem(menu,"diagnostics",t("Export diagnostics","ייצוא אבחון"),()->exportSession(false));
        menuItem(menu,"previousdiagnostics",t("Export previous diagnostics","ייצוא אבחון קודם"),()->exportSession(true));
        push(menu);
    }
    private void exportSession(boolean previous){
        requireStorage(()->{
            final String report=previous?PlaybackDiagnostics.previousReport():PlaybackDiagnostics.report();
            if(report.isEmpty()){notice(t("No previous diagnostics","אין אבחון קודם"));return;}
            PlaybackDiagnostics.checkpoint();
            new Thread(()->{try{
                File dir=Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);if(!dir.isDirectory()&&!dir.mkdirs())throw new IOException("directory");
                File file=new File(dir,"Kol-Haloshon-"+(previous?"previous":"session")+"-0.1.6-"+System.currentTimeMillis()+".txt");
                try(FileOutputStream out=new FileOutputStream(file)){out.write(report.getBytes("UTF-8"));}
                android.media.MediaScannerConnection.scanFile(this,new String[]{file.getAbsolutePath()},new String[]{"text/plain"},null);
                main.post(()->{if(!closed)notice(t("Saved to Downloads","נשמר בהורדות"));});
            }catch(Exception e){main.post(()->{if(!closed)notice(t("Could not export report","לא ניתן לייצא"));});}},"KolSessionExport").start();
        },true);
    }
    private boolean online(){ConnectivityManager cm=(ConnectivityManager)getSystemService(CONNECTIVITY_SERVICE);NetworkInfo n=cm==null?null:cm.getActiveNetworkInfo();return n!=null&&n.isConnected();}
    private void home(){
        for(Screen old:stack)invalidate(old);stack.clear();he=Boolean.TRUE.equals(store.app.UseHebrew());videoOnly=false;
        Screen s=new Screen("home",t("Kol Halashon","קול הלשון"));homeRows(s);push(s);
    }
    private void homeRows(Screen s){s.rows=new ArrayList<>();
        if(PlaybackService.hasActiveSession())s.rows.add(row("playing",t("Now playing","מנגן כעת"),PlaybackService.snapshot.spec.title,this::returnToPlayer));
        List<ListeningHistory.Entry> recents=history.entries();if(!recents.isEmpty()){ListeningHistory.Entry e=recents.get(0);s.rows.add(row("continue",e.pos>0?t("Continue listening / watching","המשך האזנה / צפייה"):t("Last played","נוגן לאחרונה"),e.title+progress(e),()->playHistory(e)));}
        s.rows.add(row("search",t("Search","חיפוש"),t("Topics • Rabbis • Daily study","נושאים • רבנים • יומי"),this::searchMenu));
        s.rows.add(row("live",t("Live shiurim","שיעורים חיים"),t("Live and replay","חיים ומאגר"),this::liveMenu));
        s.rows.add(row("library",t("My library","הספרייה שלי"),t("History • Bookmarks • Downloads","היסטוריה • סימניות • הורדות"),this::library));
        s.rows.add(row("downloads",t("Downloads","שיעורים שהורדו"),t("Listen offline","האזנה ללא רשת"),()->requireStorage(()->local(null),false)));
        s.rows.add(row("browse",t("Browse archive","חיפוש במאגר"),t("Folders and shiurim","תיקיות ושיעורים"),()->browse(0,null,"",t("Browse archive","מאגר"),0)));
        s.rows.add(row("books",t("Bookmarks","סימניות"),t("Saved folders and shiurim","תיקיות ושיעורים שמורים"),()->bookmarks(null)));
        s.leftLabel=t("Settings","הגדרות");s.left=this::settings;s.rightLabel=t("Exit","יציאה");
    }
    private String progress(ListeningHistory.Entry e){return e.pos>0?" • "+duration(e.pos/1000)+(e.duration>0?" / "+duration(e.duration/1000):""):"";}
    private void library(){Screen s=new Screen("library",t("My library","הספרייה שלי"));s.rows.add(row("recent",t("Recently played","נוגן לאחרונה"),"",this::recent));s.rows.add(row("books",t("Bookmarks","סימניות"),"",()->bookmarks(null)));s.rows.add(row("downloads",t("Downloads","שיעורים שהורדו"),"",()->requireStorage(()->local(null),false)));push(s);}
    private void recent(){Screen s=new Screen("recent",t("Recently played","נוגן לאחרונה"));recentRows(s);push(s);}
    private void recentRows(Screen s){s.rows=new ArrayList<>();for(ListeningHistory.Entry e:history.entries())s.rows.add(row(e.identity(),e.title,e.subtitle+progress(e),()->playHistory(e)));if(s.rows.isEmpty())s.rows.add(row("empty",t("No listening history yet","אין היסטוריית האזנה"),"",null));else s.rows.add(row("clear",t("Clear history","נקה היסטוריה"),"",()->confirm(t("Clear history?","לנקות היסטוריה?"),t("Bookmarks and downloads remain","סימניות והורדות נשארות"),()->{history.clear();recentRows(s);render();}))); }
    private void playHistory(ListeningHistory.Entry e){if(e.local){requireStorage(()->playLocal(new File(e.path),e.video),false);return;}FileData f=new FileData();f.FileName=e.key;f.Title=e.title;f.Name=e.subtitle;f.Name_English=e.subtitle;f.HD=e.hd;f.Audio=!e.video;f.Video=e.video;playArchive(f,e.video);}
    private void browse(int parent,String path,String desc,String title,int level){
        Screen s=new Screen("folders",title);s.filter=true;s.subtitle=desc;s.refresh=()->{boolean video=videoOnly;boolean lang=he;load(s,()->{
            List<Row> rows=new ArrayList<>();List<FolderData> folders;String category=Provider.category(path,title);
            try{folders=provider.folders(parent,path,desc,video,lang);}catch(Exception error){
                folders=catalog.folders(parent,path,desc,video,lang);
                if(folders.isEmpty()&&!category.isEmpty()){
                    String alias=Provider.savedCategoryPath(category,path,desc);
                    if(!alias.isEmpty())folders=catalog.folders(parent,alias,desc,video,lang);
                }
                if(folders.isEmpty()&&category.isEmpty())throw error;
                if(!category.isEmpty())rows.add(categorySearch(category,path,desc));
                rows.add(row("cached",t("Saved folder catalog","מאגר תיקיות שמור"),t("Online list unavailable • Retry","הרשימה המקוונת אינה זמינה • נסה שוב"),s.refresh));
            }
            if(folders.isEmpty()){
                folders=catalog.folders(parent,path,desc,video,lang);
                if(folders.isEmpty()&&!category.isEmpty()){String alias=Provider.savedCategoryPath(category,path,desc);if(!alias.isEmpty())folders=catalog.folders(parent,alias,desc,video,lang);}
                if(!category.isEmpty()&&rows.isEmpty())rows.add(categorySearch(category,path,desc));
                if(!folders.isEmpty())rows.add(row("cached",t("Saved folder catalog","מאגר תיקיות שמור"),t("Online list empty • Retry","הרשימה המקוונת ריקה • נסה שוב"),s.refresh));
            }
            for(FolderData f:folders){
                String name=Provider.folderName(f,lang);boolean leaf=Boolean.TRUE.equals(f.TreeEdge);
                int count=video?f.NumberOfLeavesVideo:f.NumberOfLeaves;
                Row r=row("f:"+f.Path,name,leaf?count+" "+t("shiurim","שיעורים"):t("Folder","תיקייה"),()->openFolder(f,level+1));
                if(level>1)r.bookmark=()->saveBookmark(f.Path,new BookmarkItem(f,null));rows.add(r);
            }return rows;
        });};push(s);s.refresh.run();
    }
    private Row categorySearch(String category,String path,String desc){
        String label=category.equals("PARASHA")?t("Search current Parasha","חיפוש פרשת השבוע"):t("Search Moadim","חיפוש מועדי השנה");
        return row("category-search",label,t("Provider search • alternate route","חיפוש במאגר המקוון"),()->search(category,label,"",false,false,Provider.categoryLanguages(path,desc,languageParam())));
    }
    private void openFolder(FolderData f,int level){if(Boolean.TRUE.equals(f.TreeEdge))fileList(f.Path,f.PathDesc,Provider.folderName(f,he));else browse(f.TreeID,f.Path,f.PathDesc,Provider.folderName(f,he),level);}
    private void fileList(String path,String desc,String title){
        Screen s=new Screen("files",title);s.filter=true;s.subtitle=desc;final QueryCache<List<FileData>> cached=new QueryCache<>();
        s.filterAction=()->{boolean video=videoOnly;load(s,()->{List<Row> rows=new ArrayList<>();for(FileData f:cached.get(()->provider.files(path,desc)))if(!video||f.Video)rows.add(fileRow(f));return rows;});};
        s.refresh=()->{cached.clear();s.filterAction.run();};
        push(s);s.refresh.run();
    }
    private Row fileRow(FileData f){
        Row r=row("m:"+f.FileName,Provider.first(f.Title,Provider.name(f,he)),(f.Video&&!f.Audio?duration(f.FileLengthVideo):duration(f.FileLength))+" • "+(f.Video?(f.Audio?t("Audio / Video","אודיו / וידאו"):t("Video","וידאו")):(f.Audio?t("Audio","אודיו"):t("Unavailable","לא זמין"))),()->details(f));
        r.bookmark=()->saveBookmark(f.FileName,new BookmarkItem(null,f));return r;
    }
    private String duration(int seconds){long n=Math.max(0,seconds);return n>=3600?String.format(Locale.ROOT,"%d:%02d:%02d",n/3600,n/60%60,n%60):String.format(Locale.ROOT,"%02d:%02d",n/60,n%60);}
    private String size(int bytes){return bytes>0?String.format(Locale.ROOT,"%.1f MB",bytes/1048576.0):t("Size unavailable","גודל לא ידוע");}
    private void details(FileData f){
        Screen s=new Screen("details",Provider.first(f.Title,t("Shiur details","פרטי שיעור")));s.subtitle=Provider.name(f,he);
        if(f.Audio){s.rows.add(row("audio",t("Play audio","נגן אודיו"),duration(f.FileLength)+" • "+size(f.FileSize),()->playArchive(f,false)));
            s.rows.add(row("audio-download",t("Download audio","הורד אודיו"),size(f.FileSize),()->download(f,false)));}
        if(f.Video){s.rows.add(row("video",t("Play video","נגן וידאו"),(f.FileLengthVideo>0?duration(f.FileLengthVideo)+" • ":"")+size(f.FileSizeVideo),()->playArchive(f,true)));
            s.rows.add(row("video-download",t("Download video","הורד וידאו"),size(f.FileSizeVideo),()->download(f,true)));
            s.rows.add(row("video-alternate",t("Play video (alternate source)","נגן וידאו (מקור חלופי)"),t("Provider resolver / HD route","נתיב שרת / HD"),()->archiveVideoChoices(f)));}
        if(!f.Audio&&!f.Video)s.rows.add(row("unavailable",t("No media available","אין מדיה זמינה"),"",null));
        s.rows.add(row("bookmark",t("Save bookmark","שמור סימניה"),"",()->saveBookmark(f.FileName,new BookmarkItem(null,f))));
        push(s);
    }
    private void saveBookmark(String key,BookmarkItem item){io.execute(()->{try{boolean saved=store.add(key,item);main.post(()->notice(saved?t("Bookmark saved","הסימניה נשמרה"):t("Already bookmarked","הסימניה כבר נשמרה")));}catch(Exception e){main.post(()->notice(t("Could not save bookmark","לא ניתן לשמור סימניה")));}});}
    private void searchMenu(){
        Screen s=new Screen("search",t("Search","חיפוש"));s.refresh=()->searchMenuRows(s);searchMenuRows(s);push(s);
    }
    private void searchMenuRows(Screen s){s.rows=new ArrayList<>();
        s.rows.add(row("quick",t("Quick search","חיפוש מהיר"),t("Topic, rabbi or shiur","נושא, רב או שיעור"),()->quickSearch()));
        s.rows.add(row("search-history",t("Recent searches","חיפושים אחרונים"),"",this::searchHistory));
        String[] ids={"TOPIC","RABBI","DAFYOMI","PARASHA","MOADIM","HH"};
        String[] titles={t("Topic search","חיפוש נושאים"),t("Rabbis search","חיפוש רבנים"),t("Daf HaYomi","הדף היומי"),t("Parashat HaShavua","פרשת השבוע"),t("Moadim","מועדי השנה"),t("Daily Hafetz Haim","חפץ חיים היומי")};
        for(int i=0;i<ids.length;i++){final String type=ids[i],title=titles[i];s.rows.add(row(type,title,"",()->{if(type.equals("TOPIC")||type.equals("RABBI")){query="";exact=false;include=false;searchForm(type,title);}else search(type,title,"",false,false);}));}
        s.rows.add(row("languages",t("Content languages","שפות תוכן"),languageSummary(),()->languageMenu(s)));
        s.rows.add(row("short",t("Short shiurim","שיעורים קצרים"),(shortFiles?t("On","פעיל"):t("Off","כבוי"))+" • ≤15 min",()->{shortFiles=!shortFiles;searchMenuRows(s);render();}));
        if(curr()==s)render();
    }
    private void quickSearch(){input(t("Quick search","חיפוש מהיר"),"",false,v->{if(v.trim().isEmpty())return;query=v.trim();Screen s=new Screen("quick",t("Search","חיפוש"));s.subtitle=query;final String text=query;s.rows.add(row("topic",t("Topic","נושא"),"",()->search("TOPIC",t("Topic search","חיפוש נושאים"),text,false,false)));s.rows.add(row("rabbi",t("Rabbi","רב"),"",()->search("RABBI",t("Rabbis search","חיפוש רבנים"),text,false,false)));s.rows.add(row("shiur",t("Shiur / topic","שיעור / נושא"),"",()->search("TOPIC",t("Shiur search","חיפוש שיעורים"),text,false,true)));s.rows.add(row("offline",t("Saved folders (offline)","תיקיות שמורות"),"",()->offlineFolders(text)));push(s);});}
    private void offlineFolders(String text){Screen s=new Screen("offline-search",t("Saved folders","תיקיות שמורות"));s.subtitle=text;final String langs=languageParam();if(langs.isEmpty()){notice(t("Select at least one language","בחר לפחות שפה אחת"));return;}final boolean lang=he;s.refresh=()->load(s,()->resultGroups(catalog.searchFolders(text,langs,false,lang,false),false));push(s);s.refresh.run();}
    private org.json.JSONArray savedSearches(){try{return new org.json.JSONArray(getSharedPreferences("ShomerNative",0).getString("searchHistory","[]"));}catch(Exception e){return new org.json.JSONArray();}}
    private void rememberSearch(String type,String title,String text,boolean exact,boolean files){if(text.isEmpty())return;try{org.json.JSONObject next=new org.json.JSONObject().put("type",type).put("title",title).put("text",text).put("exact",exact).put("files",files);org.json.JSONArray items=new org.json.JSONArray().put(next),old=savedSearches();for(int i=0;i<old.length()&&items.length()<20;i++){org.json.JSONObject o=old.optJSONObject(i);if(o!=null&&!(type.equals(o.optString("type"))&&text.equals(o.optString("text"))&&exact==o.optBoolean("exact")&&files==o.optBoolean("files")))items.put(o);}getSharedPreferences("ShomerNative",0).edit().putString("searchHistory",items.toString()).apply();}catch(Exception ignored){}}
    private void searchHistory(){Screen s=new Screen("search-history",t("Recent searches","חיפושים אחרונים"));org.json.JSONArray a=savedSearches();for(int i=0;i<a.length();i++){org.json.JSONObject o=a.optJSONObject(i);if(o==null)continue;String type=o.optString("type"),title=o.optString("title"),text=o.optString("text");if(!type.equals("TOPIC")&&!type.equals("RABBI"))continue;s.rows.add(row("search:"+i,text,title,()->search(type,title,text,o.optBoolean("exact"),o.optBoolean("files"))));}if(s.rows.isEmpty())s.rows.add(row("empty",t("No recent searches","אין חיפושים אחרונים"),"",null));else s.rows.add(row("clear",t("Clear searches","נקה חיפושים"),"",()->{getSharedPreferences("ShomerNative",0).edit().remove("searchHistory").apply();pop();searchHistory();}));push(s);}
    private String languageSummary(){int n=0;for(boolean b:languages)if(b)n++;return n==6?t("All languages","כל השפות"):n+" "+t("selected","נבחרו");}
    private String languageParam(){String[] tags={"Hebrew","English","Idish","Franch","Spanish","OtherLang"};StringBuilder b=new StringBuilder();int n=0;for(int i=0;i<6;i++)if(languages[i]){if(n++>0)b.append('|');b.append(tags[i]);}return n==6?"ALL":b.toString();}
    private void languageMenu(Screen parent){Screen s=new Screen("languages",t("Content languages","שפות תוכן"));s.rightLabel=t("Done","סיום");s.right=()->{searchMenuRows(parent);pop();};languageRows(s);push(s);}
    private void languageRows(Screen s){
        String[] names={t("Hebrew","עברית"),t("English","אנגלית"),t("Yiddish","אידיש"),t("French","צרפתית"),t("Spanish","ספרדית"),t("Other","אחרות")};
        s.rows=new ArrayList<>();for(int i=0;i<6;i++){final int idx=i;s.rows.add(row("lang"+i,(languages[i]?"✓  ":"○  ")+names[i],"",()->{languages[idx]=!languages[idx];languageRows(s);render();}));}
        s.rows.add(row("all",t("Select all","בחר הכול"),"",()->{Arrays.fill(languages,true);languageRows(s);render();}));
    }
    private void searchForm(String type,String title){Screen s=new Screen("form",title);s.leftLabel=t("Search","חפש");s.left=()->executeSearchForm(type,title);formRows(s,type,title);push(s);}
    private void formRows(Screen s,String type,String title){s.rows=new ArrayList<>();
        s.rows.add(row("query",t("Search text","מילות חיפוש"),query.isEmpty()?t("Press OK to type","לחץ אישור להקלדה"):query,()->input(title,query,false,v->{query=v;formRows(s,type,title);render();})));
        s.rows.add(row("exact",(exact?"✓  ":"○  ")+t("Exact search","חיפוש מדויק"),"",()->{exact=!exact;formRows(s,type,title);render();}));
        if(type.equals("TOPIC"))s.rows.add(row("include",(include?"✓  ":"○  ")+t("Include individual files","חפש גם בשמות קבצים"),"",()->{include=!include;formRows(s,type,title);render();}));
        s.rows.add(row("go",t("Search","חפש"),"",()->executeSearchForm(type,title)));
    }
    private void executeSearchForm(String type,String title){if(query.trim().isEmpty()){notice(t("Enter search text","הקלד מילות חיפוש"));return;}search(type,title,query.trim(),exact,include);}
    private void search(String type,String title,String text,boolean match,boolean includeFiles){search(type,title,text,match,includeFiles,languageParam());}
    private void search(String type,String title,String text,boolean match,boolean includeFiles,String langs){
        if(langs.isEmpty()){notice(t("Select at least one language","בחר לפחות שפה אחת"));return;}
        rememberSearch(type,title,text,match,includeFiles);final boolean shortOnly=shortFiles,lang=he;Screen s=new Screen("results",title);s.subtitle=text;s.filter=true;
        final String cacheKey=type+":"+text.length()+":"+text+":"+langs+"|"+shortOnly+"|"+match+"|"+includeFiles+"|"+lang;final QueryCache<SearchPage> cache=new QueryCache<>();
        s.filterAction=()->{boolean video=videoOnly;load(s,()->{
            SearchPage page=cache.get(()->warmPage(cacheKey,()->searchPage(type,text,langs,shortOnly,match,includeFiles,lang)));
            List<Row> rows=new ArrayList<>();
            if(!page.fallback.isEmpty())rows.add(row("search-note",page.fallback,t("Retry original search","נסה שוב חיפוש מקורי"),s.refresh));
            if(video)verifySomeFolders(page);
            rows.addAll(resultGroups(page.hits,video));
            if(video){int unknown=0;for(Provider.Hit h:page.hits)if(Provider.needsFolderCheck(h)&&!page.failedFolderChecks.contains(h.path))unknown++;
                if(unknown>0)rows.add(row("verify-more",t("Check more folders for video","בדוק תיקיות נוספות לווידאו"),unknown+" "+t("not yet verified","טרם נבדקו"),s.filterAction));if(!page.failedFolderChecks.isEmpty())rows.add(row("verify-errors",t("Some folders could not be checked","לא ניתן היה לבדוק חלק מהתיקיות"),t("Retry checks","נסה שוב"),()->{page.failedFolderChecks.clear();s.filterAction.run();}));}
            return rows;
        });};s.refresh=()->{expireSearch(cacheKey);cache.clear();s.filterAction.run();};push(s);s.filterAction.run();
    }
    private SearchPage searchPage(String type,String text,String langs,boolean shortOnly,boolean match,boolean includeFiles,boolean lang)throws Exception{
        Exception failure=null;List<Provider.Hit> hits=Collections.emptyList();
        try{hits=provider.search(type,text,langs,shortOnly,match,includeFiles,lang);}catch(Exception e){failure=e;}
        if(!hits.isEmpty())return new SearchPage(hits,"");
        String daily=Provider.dailyArchiveTerm(type);
        if(!daily.isEmpty()){
            // Original daily feeds can legitimately be empty. Related archive search is not today's lesson.
            String label=t("Daily feed unavailable • Archive results","העדכון היומי לא זמין • תוצאות מהמאגר");
            try{hits=provider.search("TOPIC",daily,langs,false,false,false,lang);}catch(Exception ignored){}
            if(!hits.isEmpty())return new SearchPage(hits,label);
            List<Provider.Hit> local=catalog.searchFolders(daily,langs,false,lang,false);
            if(!local.isEmpty())return new SearchPage(local,t("Daily feed unavailable • Saved folders","העדכון היומי לא זמין • תיקיות שמורות"));
            if(failure!=null)throw failure;
            return new SearchPage(Collections.emptyList(),t("Daily feed returned no items","לא נמצאו שיעורים בעדכון היומי"));
        }
        if((type.equals("TOPIC")||type.equals("RABBI"))&&!shortOnly){
            List<Provider.Hit> local=catalog.searchFolders(text,langs,match,lang,false);
            if(!local.isEmpty())return new SearchPage(local,failure==null?t("Saved folders • Online search empty","תיקיות שמורות • חיפוש מקוון ריק"):t("Saved folders • Online unavailable","תיקיות שמורות • חיפוש מקוון לא זמין"));
        }
        if(failure!=null)throw failure;
        return new SearchPage(Collections.emptyList(),"");
    }
    private void verifySomeFolders(SearchPage page){
        List<Provider.Hit> hits=page.hits;
        // Only request a bounded batch during explicit Video only. Keep a checked cache so
        // toggling filters cannot discard prior verified metadata or flood the provider.
        int checked=0;long deadline=SystemClock.elapsedRealtime()+12000;Set<String> attempted=new HashSet<>();
        for(Provider.Hit h:hits){
            if(Thread.currentThread().isInterrupted()||checked>=12||SystemClock.elapsedRealtime()>=deadline)return;
            if(!Provider.needsFolderCheck(h)||h.path==null||h.path.isEmpty()||!attempted.add(h.path)||page.failedFolderChecks.contains(h.path))continue;
            checked++;
            try{FolderData f=provider.findFolder(h.path,h.description);for(Provider.Hit same:hits)if(h.path.equals(same.path)&&same.file==null)same.verifiedFolder=f;}
            catch(Exception failure){if(Thread.currentThread().isInterrupted())return;page.failedFolderChecks.add(h.path);}
        }
    }
    private List<Row> resultGroups(List<Provider.Hit> hits,boolean video){
        Map<String,List<Provider.Hit>> groups=new TreeMap<>();
        for(Provider.Hit h:hits){if(video&&!Provider.verifiedVideo(h))continue;String key=(h.file==null?"0":"1")+Provider.first(h.rabbi,h.title);if(!groups.containsKey(key))groups.put(key,new ArrayList<>());groups.get(key).add(h);}
        List<Row> rows=new ArrayList<>();for(Map.Entry<String,List<Provider.Hit>> entry:groups.entrySet()){
            List<Provider.Hit> group=entry.getValue();if(group.size()==1)rows.add(hitRow(group.get(0)));
            else rows.add(row("group:"+entry.getKey(),entry.getKey().substring(1),group.size()+" "+t("results","תוצאות"),()->{Screen subset=new Screen("subset",entry.getKey().substring(1));subset.displayVideo=video;for(Provider.Hit h:group)subset.rows.add(hitRow(h));push(subset);}));
        }return rows;
    }
    private Row hitRow(Provider.Hit h){
        if(h.file!=null){Row r=fileRow(h.file);return r;}
        if(h.savedFolder!=null){FolderData f=h.savedFolder;Row r=row("saved-hit:"+f.Path,h.title,h.description,()->openFolder(f,2));r.bookmark=()->saveBookmark(f.Path,new BookmarkItem(f,null));return r;}
        Row r=row("hit:"+h.path,Provider.first(h.title,h.description,h.rabbi),Provider.first(h.description,t("Folder","תיקייה")),()->resolveFolder(h,false));
        r.bookmark=()->resolveFolder(h,true);return r;
    }
    private void resolveFolder(Provider.Hit h,boolean bookmark){
        Screen s=curr();busy(s,()->h.verifiedFolder!=null?h.verifiedFolder:provider.findFolder(h.path,h.description),f->{h.verifiedFolder=f;if(videoOnly&&!Boolean.TRUE.equals(f.Video)){notice(t("No video in this folder","אין וידאו בתיקייה"));return;}if(bookmark)saveBookmark(f.Path,new BookmarkItem(f,null));else openFolder(f,2);});
    }
    interface Result<T>{void accept(T value);}
    private <T>void busy(Screen source,Callable<T> job,Result<T> result){busy(source,job,result,io);}
    private <T>void busy(Screen source,Callable<T> job,Result<T> result,ThreadPoolExecutor executor){
        if(source.busy)return;source.busy=true;int g=source.generation;notice(t("Loading…","טוען…"));source.future=executor.submit(()->{try{T value=job.call();main.post(()->{if(!alive(source,g))return;source.busy=false;if(curr()==source&&(executor!=mediaIo||active))result.accept(value);});}catch(Exception e){main.post(()->{if(!alive(source,g))return;source.busy=false;if(curr()==source)notice(e.getMessage()!=null&&e.getMessage().matches("Provider HTTP [0-9]{3}")?e.getMessage()+" • "+t("Try again","נסה שוב"):t("Could not complete. Try again.","לא ניתן להשלים. נסה שוב."));});}});
    }
    private boolean liveVideo=false,liveReplay=false;
    private void liveMenu(){Screen s=new Screen("live",t("Live shiurim","שיעורים חיים"));liveMenuRows(s);push(s);}
    private void liveMenuRows(Screen s){s.rows=new ArrayList<>();
        s.rows.add(row("format",t("Format","סוג"),liveVideo?t("Video","וידאו"):t("Audio","אודיו"),()->{liveVideo=!liveVideo;liveMenuRows(s);render();}));
        s.rows.add(row("mode",t("Mode","מצב"),liveReplay?t("Archive / Replay","מאגר"):t("Live now","חיים"),()->{liveReplay=!liveReplay;liveMenuRows(s);render();}));
        if(liveReplay&&liveVideo)s.rows.add(row("archive-source",t("Archive video source","מקור וידאו מהמאגר"),archiveReplaySourceLabel(),()->archiveReplaySourceChoices(s)));
        s.rows.add(row("select",t("Select shiur","בחר שיעור"),"",this::liveList));
        if(!liveReplay&&liveVideo)s.rows.add(row("quality",t("Live video quality","איכות וידאו חי"),qualityLabel(),()->{getSharedPreferences("ShomerNative",0).edit().putInt("liveVideoQuality",(liveQuality()+1)%3).apply();liveMenuRows(s);render();}));
    }
    private String archiveReplaySource(){return Provider.ARCHIVE_NATIVE.equals(getSharedPreferences("ShomerNative",0).getString("archiveReplaySource",Provider.ARCHIVE_STANDARD))?Provider.ARCHIVE_NATIVE:Provider.ARCHIVE_STANDARD;}
    private String archiveReplaySourceLabel(){return Provider.ARCHIVE_NATIVE.equals(archiveReplaySource())?t("Provider resolver","נתיב שרת"):t("Standard (server selects quality)","רגיל (השרת קובע איכות)");}
    private void archiveReplaySourceChoices(Screen s){
        new AlertDialog.Builder(this,look.dialogTheme()).setTitle(t("Archive video source","מקור וידאו מהמאגר"))
            .setItems(new String[]{t("Standard (server selects quality)","רגיל (השרת קובע איכות)"),t("Provider resolver","נתיב שרת")},(d,w)->{
                getSharedPreferences("ShomerNative",0).edit().putString("archiveReplaySource",w==0?Provider.ARCHIVE_STANDARD:Provider.ARCHIVE_NATIVE).apply();
                if(curr()==s){liveMenuRows(s);render();}
            }).setNegativeButton(t("Back","חזור"),null).show();
    }
    private void liveList(){
        boolean v=liveVideo,replay=liveReplay,lang=he;Screen s=new Screen("live-list",replay?t("Live archive","מאגר"):t("Live now","שיעורים חיים"));s.refresh=()->load(s,()->{
            List<Row> rows=new ArrayList<>();List<Provider.Live> listings;
            try{listings=provider.live(v,replay,lang);}catch(Exception e){
                rows.add(row("live-error",t("Could not load broadcasts","לא ניתן לטעון שידורים"),e instanceof java.net.SocketTimeoutException?t("Provider timed out • Retry","תם זמן ההמתנה • נסה שוב"):t("Provider unavailable • Retry","השרת אינו זמין • נסה שוב"),s.refresh));
                rows.add(otherLiveFormat(v));return rows;
            }
            for(Provider.Live x:listings){if(Provider.unnamedLive(x.title))continue;rows.add(row("live:"+x.id,x.title,(x.locked()?t("Access code required • ","קוד גישה • "):"")+(v?t("Video","וידאו"):t("Audio","אודיו"))+(v&&replay?Provider.publicNumericVideoReplay(x)?" • "+archiveReplaySourceLabel():" • "+t("Original source only","מקור מקורי בלבד"):""),()->{
                if(x.locked())input(t("Enter access code","קוד גישה"),"",true,code->{if(!x.accepts(code)){notice(t("Invalid access code","קוד שגוי"));return;}playLive(x,code);});else playLive(x,"");
            }));}if(rows.isEmpty()){
                rows.add(row("none",t("No named broadcasts available","אין שידורים מזוהים"),t("Refresh list","רענן רשימה"),s.refresh));
                rows.add(otherLiveFormat(v));
            }return rows;
        });push(s);s.refresh.run();
    }
    private Row otherLiveFormat(boolean video){return row("other-format",video?t("Browse audio instead","עבור לאודיו"):t("Browse video instead","עבור לווידאו"),"",()->{liveVideo=!video;pop();liveMenuRows(curr());liveList();});}
    private void bookmarks(String group){
        Screen s=new Screen("bookmarks",group==null?t("Bookmarks","סימניות"):group);s.filter=true;s.refresh=()->bookmarkRows(s,group);bookmarkRows(s,group);push(s);
    }
    private void bookmarkRows(Screen s,String group){
        s.displayVideo=videoOnly;
        Map<String,BookmarkItem> all=store.bookmarks();Map<String,List<Map.Entry<String,BookmarkItem>>> groups=new TreeMap<>();
        for(Map.Entry<String,BookmarkItem> e:all.entrySet()){
            BookmarkItem b=e.getValue();if(b==null||b.folderData==null&&b.fileData==null)continue;
            if(videoOnly&&(b.fileData!=null?!b.fileData.Video:!Boolean.TRUE.equals(b.folderData.Video)))continue;
            String name=b.fileData!=null?Provider.name(b.fileData,he):Provider.folderName(b.folderData,he);
            if(group!=null&&!group.equals(name))continue;if(!groups.containsKey(name))groups.put(name,new ArrayList<>());groups.get(name).add(e);
        }
        s.rows=new ArrayList<>();for(Map.Entry<String,List<Map.Entry<String,BookmarkItem>>> entry:groups.entrySet()){
            if(group==null&&entry.getValue().size()>1){List<String> keys=new ArrayList<>();for(Map.Entry<String,BookmarkItem> e:entry.getValue())keys.add(e.getKey());
                Row r=row("g:"+entry.getKey(),entry.getKey(),keys.size()+" "+t("bookmarks","סימניות"),()->bookmarks(entry.getKey()));
                r.deleteName=t("Delete group bookmarks","מחק סימניות קבוצה");r.delete=()->deleteBookmarks(s,group,keys,entry.getKey());s.rows.add(r);
            }else for(Map.Entry<String,BookmarkItem> e:entry.getValue()){BookmarkItem b=e.getValue();Row r=b.fileData!=null?row("b:"+e.getKey(),Provider.first(b.fileData.Title,entry.getKey()),entry.getKey(),()->details(b.fileData)):row("b:"+e.getKey(),Provider.folderName(b.folderData,he),Provider.first(b.folderData.PathDesc,t("Folder","תיקייה")),()->openFolder(b.folderData,2));
                r.deleteName=t("Delete bookmark","מחק סימניה");r.delete=()->deleteBookmarks(s,group,Collections.singletonList(e.getKey()),r.title);s.rows.add(r);}
        }if(s.rows.isEmpty())s.rows.add(row("empty",t("No bookmarks","אין סימניות"),"",null));if(curr()==s)render();
    }
    private void deleteBookmarks(Screen s,String group,List<String> keys,String name){confirm(t("Delete bookmarks?","למחוק סימניות?"),name+" • "+keys.size(),()->busy(s,()->{store.remove(keys);return true;},ok->bookmarkRows(s,group)));}
    private void requireStorage(Runnable action,boolean write){
        if(Build.VERSION.SDK_INT<23||checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE)==PackageManager.PERMISSION_GRANTED&&(!write||checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE)==PackageManager.PERMISSION_GRANTED)){action.run();return;}
        if(afterPermission!=null)return;afterPermission=action;permissionScreen=curr();permissionGeneration=permissionScreen.generation;requestPermissions(write?new String[]{Manifest.permission.READ_EXTERNAL_STORAGE,Manifest.permission.WRITE_EXTERNAL_STORAGE}:new String[]{Manifest.permission.READ_EXTERNAL_STORAGE},STORAGE);
    }
    @Override public void onRequestPermissionsResult(int request,String[] p,int[] g){super.onRequestPermissionsResult(request,p,g);if(request==STORAGE){Runnable action=afterPermission;afterPermission=null;Screen owner=permissionScreen;permissionScreen=null;boolean ok=g.length>0;for(int x:g)ok&=x==PackageManager.PERMISSION_GRANTED;if(!alive(owner,permissionGeneration)||curr()!=owner)return;if(ok&&action!=null)action.run();else notice(t("Storage permission required","נדרשת הרשאת אחסון"));}}
    private void local(File dir){
        Screen s=new Screen("downloads",dir==null?t("Downloads","שיעורים שהורדו"):dir.getName());s.refresh=()->load(s,()->{
            List<Row> rows=new ArrayList<>();if(dir==null)rows.add(row("queue",t("Download status","מצב הורדות"),"",this::downloadQueue));
            List<File> files=new ArrayList<>();if(dir==null){File[] a=LegacyStore.root(false).listFiles(),b=LegacyStore.root(true).listFiles();if(a!=null)files.addAll(Arrays.asList(a));if(b!=null)files.addAll(Arrays.asList(b));}else if(LegacyStore.inside(dir,LegacyStore.root(false))||LegacyStore.inside(dir,LegacyStore.root(true))){File[] a=dir.listFiles();if(a!=null)files.addAll(Arrays.asList(a));}
            Collections.sort(files,(a,b)->a.getName().compareToIgnoreCase(b.getName()));
            for(File file:files){if(file.getName().startsWith(".kol-")&&file.getName().endsWith(".part"))continue;boolean folder=file.isDirectory();if(!folder&&!LegacyStore.localFile(file))continue;boolean video=LegacyStore.inside(file,LegacyStore.root(true));
                Row r=row("local:"+file.getPath(),file.getName(),folder?(video?t("Video folder","תיקיית וידאו"):t("Audio folder","תיקיית אודיו")):size((int)Math.min(Integer.MAX_VALUE,file.length())),()->{if(folder)local(file);else playLocal(file,video);});
                r.deleteName=folder?t("Delete folder","מחק תיקייה"):t("Delete file","מחק קובץ");r.delete=()->confirm(r.deleteName,file.getName(),()->requireStorage(()->busy(s,()->LegacyStore.deleteOwned(file),ok->{if(!ok)notice(t("Delete failed","המחיקה נכשלה"));s.refresh.run();}),true));rows.add(r);
            }return rows;
        });push(s);s.refresh.run();
    }
    private void downloadQueue(){Screen s=new Screen("queue",t("Download status","מצב הורדות"));s.refresh=()->queueRows(s);push(s);queueRows(s);}
    private void queueRows(Screen s){load(s,()->{List<Row> rows=new ArrayList<>();for(Downloads.Job j:downloads.jobs()){
        String status=j.status==DownloadManager.STATUS_SUCCESSFUL?t("Complete","הושלם"):j.status==DownloadManager.STATUS_FAILED?t("Failed","נכשל"):j.status==DownloadManager.STATUS_PAUSED?t("Paused","מושהה"):j.status==DownloadManager.STATUS_RUNNING?t("Downloading","מוריד"):t("Queued","בתור");
        if(j.total>0&&j.status!=DownloadManager.STATUS_SUCCESSFUL)status+=" • "+Math.min(100,j.bytes*100/j.total)+"%";
        Row r=row("job"+j.id,Provider.first(j.title,t("Download","הורדה")),status,()->queueRows(s));
        if(j.status!=DownloadManager.STATUS_SUCCESSFUL){r.deleteName=t("Cancel download","בטל הורדה");r.delete=()->confirm(r.deleteName,r.title,()->busy(s,()->{downloads.cancel(j.id);return true;},ok->queueRows(s)));}rows.add(r);
    }return rows;});}
    private void download(FileData f,boolean video){Screen s=curr();requireStorage(()->{
        if(s.busy)return;s.busy=true;int generation=s.generation;
        io.execute(()->{try{downloads.queue(f,video,provider.archiveUri(f,video,false,true),Provider.name(f,he));main.post(()->{s.busy=false;if(!closed)notice(t("Download queued","ההורדה בתור"));});}
            catch(Downloads.Duplicate e){main.post(()->{s.busy=false;if(!closed)notice(t("Already downloaded or queued","הקובץ כבר הורד או בתור"));});}
            catch(Downloads.Fallback fallback){main.post(()->{s.busy=false;if(alive(s,generation)&&curr()==s)confirm(t("Download here instead?","להוריד כאן במקום?"),t("System download queue is unavailable","תור ההורדות אינו זמין"),()->directDownload(fallback.target));});}
            catch(Exception e){main.post(()->{s.busy=false;if(!closed)notice(t("Download failed","ההורדה נכשלה"));});}});
        },true);}
    private void directDownload(Downloads.Target target){
        ProgressDialog d=new ProgressDialog(this,look.dialogTheme());d.setTitle(t("Downloading","מוריד"));d.setProgressStyle(ProgressDialog.STYLE_HORIZONTAL);d.setMax(100);d.setCancelable(false);
        java.util.concurrent.atomic.AtomicBoolean cancelled=new java.util.concurrent.atomic.AtomicBoolean(false);
        d.setButton(DialogInterface.BUTTON_NEGATIVE,t("Cancel","בטל"),(dialog,w)->cancelled.set(true));d.show();
        io.execute(()->{try{downloads.direct(target,new Downloads.Progress(){long last;public boolean cancelled(){return cancelled.get()||closed;}public void update(long bytes,long total){long now=SystemClock.uptimeMillis();if(total>0&&now-last>=400){last=now;main.post(()->{if(!closed&&d.isShowing())d.setProgress((int)Math.min(100,bytes*100/total));});}}});
            main.post(()->{if(!closed){d.dismiss();notice(t("Download completed","ההורדה הושלמה"));}});}
            catch(Exception e){main.post(()->{if(!closed){d.dismiss();notice(cancelled.get()?t("Cancelled","בוטל"):t("Download failed","ההורדה נכשלה"));}});}});
    }
    private void playArchive(FileData f,boolean video){
        if(video){playArchiveVideo(f,Provider.ARCHIVE_STANDARD);return;}
        Screen s=curr();String title=Provider.first(f.Title,Provider.name(f,he)),name=Provider.name(f,he);
        busy(s,()->provider.archiveUri(f,false,nativeMediaRoute(),false),uri->{Intent p=playerIntent(uri,f.FileName,title,name,false,false,false,"adaptive");p.putExtra("archive",true).putExtra("hd",f.HD);startActivity(p);},mediaIo);
    }
    private void playArchiveVideo(FileData f,String route){
        if(f.IsLiveFile||f.IsLocalFile||!f.Video)return;
        Screen s=curr();String title=Provider.first(f.Title,Provider.name(f,he)),name=Provider.name(f,he);
        busy(s,()->{PlaybackDiagnostics.route("archive select route="+route+" result=attempt");try{String uri=provider.archiveVideoUri(f.FileName,f.HD,route);PlaybackDiagnostics.route("archive select route="+route+" result=resolved");return uri;}catch(Exception e){PlaybackDiagnostics.route("archive select route="+route+" result=failed");throw e;}},uri->{Intent p=playerIntent(uri,f.FileName,title,name,true,false,false,"adaptive");p.putExtra("archive",true).putExtra("hd",f.HD).putExtra("archiveRoute",route);startActivity(p);},mediaIo);
    }
    private void archiveVideoChoices(FileData f){
        String[] labels=f.HD?new String[]{t("Provider resolver","נתיב שרת"),t("HD compatibility route","נתיב תואם HD")}:
            new String[]{t("Provider resolver","נתיב שרת")};
        new AlertDialog.Builder(this,look.dialogTheme()).setTitle(t("Alternate video source","מקור וידאו חלופי")).setItems(labels,(d,w)->playArchiveVideo(f,w==0?Provider.ARCHIVE_NATIVE:Provider.ARCHIVE_HD)).setNegativeButton(t("Back","חזור"),null).show();
    }
    private boolean nativeMediaRoute(){return getSharedPreferences("ShomerNative",0).getBoolean("nativeArchiveRoute",true);}
    private int liveQuality(){int mode=getSharedPreferences("ShomerNative",0).getInt("liveVideoQuality",LiveHls.LOW);return mode>=0&&mode<=2?mode:LiveHls.LOW;}
    private String qualityLabel(){int q=liveQuality();return q==LiveHls.LOW?t("Low (prefer)","נמוכה (עדיפות)"):q==LiveHls.HIGH?t("High (prefer)","גבוהה (עדיפות)"):t("Automatic","אוטומטית");}
    private void hostedLive(Provider.Live x,String code){
        try{String page=HostedRoute.url(x,code);startActivity(new Intent(this,HostedPlayerActivity.class).putExtra("page",page).putExtra("title",x.title).putExtra("video",x.video));}
        catch(Exception e){notice(t("Could not open provider player","לא ניתן לפתוח נגן מקורי"));}
    }
    private void playLive(Provider.Live x,String code){
        if(!x.accepts(code)){notice(t("Invalid access code","קוד שגוי"));return;}
        if(!x.replay&&(x.locked()||!LiveHls.supported(x.id))){hostedLive(x,code);return;}
        Screen s=curr();final int quality=liveQuality();
        final boolean eligible=Provider.publicNumericVideoReplay(x);final boolean replayVideo=x.video&&x.replay;final String route=eligible?archiveReplaySource():"original-replay";
        busy(s,()->{if(replayVideo)PlaybackDiagnostics.route("select route="+route+" eligible="+eligible+" result=attempt");
            try{String uri=eligible?provider.archiveVideoUri(x.id,false,route):provider.liveUri(x,code);
                if(replayVideo)PlaybackDiagnostics.route("select route="+route+" result=resolved");
                return x.video&&!x.replay?provider.liveVideoChoice(uri,quality,VideoCapabilities::check):LiveHls.Choice.adaptive(uri);
            }catch(Exception e){if(replayVideo)PlaybackDiagnostics.route("select route="+route+" result=failed");throw e;}},
            choice->{if(choice.uri==null&&!x.replay){hostedLive(x,code);return;}
                Intent p=playerIntent(choice.uri,x.id,x.title,t("Live shiurim","שיעורים חיים"),x.video,!x.replay,false,choice.actual);
                if(replayVideo)p.putExtra("replayVideo",true);
                if(eligible)p.putExtra("publicNumericReplay",true).putExtra("archiveRoute",route);
                startActivity(p);},mediaIo);
    }

    private void playLocal(File f,boolean video){try{if(!LegacyStore.localFile(f))throw new IOException();String n=f.getName(),title=n.lastIndexOf('.')>0?n.substring(0,n.lastIndexOf('.')):n;launch(f.getAbsolutePath(),n,title,f.getParentFile().getName(),video,false,true);}catch(Exception e){notice(t("File not available","הקובץ אינו זמין"));}}
    private void launch(String uri,String id,String title,String name,boolean video,boolean live,boolean local){launch(uri,id,title,name,video,live,local,"adaptive");}
    private void launch(String uri,String id,String title,String name,boolean video,boolean live,boolean local,String quality){
        startActivity(playerIntent(uri,id,title,name,video,live,local,quality));}
    private Intent playerIntent(String uri,String id,String title,String name,boolean video,boolean live,boolean local,String quality){Intent p=new Intent(this,PlayerActivity.class);p.putExtra("source",uri);p.putExtra("key",id);p.putExtra("title",title);p.putExtra("subtitle",name);p.putExtra("video",video);p.putExtra("live",live);p.putExtra("local",local);p.putExtra("quality",quality);return p;
    }
    private void returnToPlayer(){startActivity(new Intent(this,PlayerActivity.class).putExtra("return",true));}
    private void settings(){
        Screen s=new Screen("settings",t("Settings","הגדרות"));s.refresh=()->settingsRows(s);settingsRows(s);push(s);
    }
    private void settingsRows(Screen s){
        s.rows=new ArrayList<>();int theme=getSharedPreferences("ShomerNative",0).getInt("theme",0);
        s.rows.add(row("theme",t("Theme","ערכת נושא"),theme==1?t("Shomer Light","שומר בהיר"):theme==2?t("Shomer Dark","שומר כהה"):t("Follow system","לפי המערכת"),()->theme(s)));
        String language=store.app.getLanguageSetting();s.rows.add(row("language",t("Interface language","שפת ממשק"),language.equals("H")?"עברית":language.equals("E")?"English":t("Automatic","אוטומטי"),()->uiLanguage(s)));
        s.rows.add(row("align",t("Right-align list text","ישר טקסט לימין"),Boolean.TRUE.equals(store.app.RightJustify())?t("On","פעיל"):t("Off","כבוי"),()->{store.app.setRightJustify(!Boolean.TRUE.equals(store.app.RightJustify()));settingsRows(s);render();}));
        s.rows.add(row("route",t("Media route","נתיב נגן"),nativeMediaRoute()?t("Native provider resolver","נתיב מקומי"):t("Compatibility route","נתיב תואם"),()->{getSharedPreferences("ShomerNative",0).edit().putBoolean("nativeArchiveRoute",!nativeMediaRoute()).apply();settingsRows(s);render();}));
        s.rows.add(row("playerguide",t("Player controls","מקשי הנגן"),"",()->PlayerGuide.show(this,he)));
        s.rows.add(row("startup",t("Start screen","מסך פתיחה"),getSharedPreferences("ShomerNative",0).getString("startup","home"),()->settingChoice(s,"startup",t("Start screen","מסך פתיחה"),new String[]{t("Home","בית"),t("Search","חיפוש"),t("Live","חי"),t("My library","הספרייה שלי")},new String[]{"home","search","live","library"})));
        s.rows.add(row("jump",t("Seek interval","זמן דילוג"),getSharedPreferences("ShomerNative",0).getInt("jumpSeconds",25)+" s",()->{String[] labels={"10 s","15 s","25 s","30 s","60 s"};int[] values={10,15,25,30,60};new AlertDialog.Builder(this,look.dialogTheme()).setTitle(t("Seek interval","זמן דילוג")).setItems(labels,(d,w)->{getSharedPreferences("ShomerNative",0).edit().putInt("jumpSeconds",values[w]).apply();settingsRows(s);}).setNegativeButton(t("Back","חזור"),null).show();}));
        s.rows.add(row("catalog",t("Catalog update","עדכון המאגר"),availableUpdate==null?t("Check for update","בדוק עדכון"):t("Update available","עדכון זמין"),()->checkCatalog(s)));
        if(curr()==s)render();
    }
    private void settingChoice(Screen screen,String key,String title,String[] labels,String[] values){new AlertDialog.Builder(this,look.dialogTheme()).setTitle(title).setItems(labels,(d,w)->{getSharedPreferences("ShomerNative",0).edit().putString(key,values[w]).apply();settingsRows(screen);}).setNegativeButton(t("Back","חזור"),null).show();}
    private void theme(Screen parent){Screen s=new Screen("theme",t("Theme","ערכת נושא"));String[] names={t("Follow system","לפי המערכת"),t("Shomer Light","שומר בהיר"),t("Shomer Dark","שומר כהה")};int selected=getSharedPreferences("ShomerNative",0).getInt("theme",0);
        for(int i=0;i<3;i++){final int mode=i;s.rows.add(row("theme"+i,(selected==i?"✓  ":"○  ")+names[i],"",()->{getSharedPreferences("ShomerNative",0).edit().putInt("theme",mode).apply();pop();settingsRows(parent);}));}push(s);}
    private void uiLanguage(Screen parent){Screen s=new Screen("uilang",t("Interface language","שפת ממשק"));String[] tags={"A","H","E"},names={t("Automatic","אוטומטי"),"עברית","English"};String selected=store.app.getLanguageSetting();
        for(int i=0;i<3;i++){final String tag=tags[i];s.rows.add(row(tag,(selected.equals(tag)?"✓  ":"○  ")+names[i],"",()->{store.app.setLanguage(tag);home();settings();}));}push(s);}
    private void maybeCatalog(){if(closed||catalogChecked||!online()||!active)return;catalogChecked=true;io.execute(()->{try{Catalog.Update update=catalog.check();main.post(()->{if(!closed&&update!=null){availableUpdate=update;if(active&&curr()!=null&&curr().key.equals("home"))offerCatalog(update);}});}catch(Exception ignored){main.post(()->catalogChecked=false);}});}
    private void checkCatalog(Screen s){if(catalogUpdating){notice(t("Catalog update in progress","עדכון מאגר בתהליך"));return;}if(availableUpdate!=null){offerCatalog(availableUpdate);return;}busy(s,()->catalog.check(),update->{if(update==null)notice(t("Catalog is up to date","המאגר מעודכן"));else{availableUpdate=update;offerCatalog(update);}});}
    private void offerCatalog(Catalog.Update u){confirm(t("Catalog update available","עדכון המאגר זמין"),(u.bytes>0?String.format(Locale.ROOT,"%.1f MB",u.bytes/1048576.0):"")+" "+t("Download new folder catalog?","להוריד את רשימת התיקיות?"),()->updateCatalog(u));}
    private void updateCatalog(Catalog.Update u){
        if(catalogUpdating)return;catalogUpdating=true;ProgressDialog d=new ProgressDialog(this);d.setTitle(t("Updating catalog","מעדכן את המאגר"));d.setIndeterminate(u.bytes<=0);d.setProgressStyle(ProgressDialog.STYLE_HORIZONTAL);d.setMax(100);d.setCancelable(false);
        java.util.concurrent.atomic.AtomicBoolean canceled=new java.util.concurrent.atomic.AtomicBoolean(false);d.setButton(DialogInterface.BUTTON_NEGATIVE,t("Cancel","בטל"),(dlg,w)->canceled.set(true));d.show();
        io.execute(()->{try{catalog.update(u,new Catalog.Progress(){long last;public boolean canceled(){return canceled.get()||closed;}public void written(long count){long now=SystemClock.uptimeMillis();if(now-last>400){last=now;main.post(()->{if(!closed&&d.isShowing()&&u.bytes>0)d.setProgress((int)Math.min(100,count*100/u.bytes));});}}});main.post(()->{if(!closed){catalogUpdating=false;d.dismiss();availableUpdate=null;expireSearch(null);notice(t("Catalog updated","המאגר עודכן"));}});}catch(Exception e){main.post(()->{if(!closed){catalogUpdating=false;availableUpdate=null;catalogChecked=false;d.dismiss();notice(canceled.get()?t("Cancelled","בוטל"):t("Update failed","העדכון נכשל"));}});}});
    }
}
