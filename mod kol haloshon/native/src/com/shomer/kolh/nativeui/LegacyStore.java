package com.shomer.kolh.nativeui;
import android.content.Context;
import android.os.Environment;
import android.util.AtomicFile;
import com.khl.kiosk.*;
import java.io.*;
import java.util.*;

final class LegacyStore {
    static final Object LOCK = new Object();
    final Context ctx; final MyApp app;
    LegacyStore(Context c) { ctx=c.getApplicationContext(); app=(MyApp)ctx; }
    // Existing serialized classes are part of the original APK. Compile-only stubs are never packaged.
    Hashtable<String,BookmarkItem> bookmarks(){ synchronized(LOCK){return app.Bookmarks()==null?new Hashtable<>():new Hashtable<>(app.Bookmarks());} }
    private void write(String name, Object data) throws IOException {
        File file=ctx.getDatabasePath(name); File parent=file.getParentFile();
        if(!parent.exists() && !parent.mkdirs()) throw new IOException("storage unavailable");
        // Refuse to overwrite corrupt legacy data (the historical app silently used an empty map on read errors).
        if(file.exists())validateOld(file);
        File tmp=File.createTempFile(name+"-", ".part",parent);
        try{
            try(FileOutputStream out=new FileOutputStream(tmp);ObjectOutputStream objects=new ObjectOutputStream(out)){
                objects.writeObject(data);objects.flush();out.getFD().sync();
            }
            if(!tmp.renameTo(file))throw new IOException("atomic save failed");
        }finally{if(tmp.exists())tmp.delete();}
    }
    private static void validateOld(File file)throws IOException {
        try(FileInputStream stream=new FileInputStream(file);ObjectInputStream in=new ObjectInputStream(stream){
            @Override protected Class<?> resolveClass(ObjectStreamClass type)throws IOException,ClassNotFoundException{
                String n=type.getName();
                if(n.equals("java.util.Hashtable")||n.equals("java.util.Date")||n.equals("java.lang.String")||n.equals("java.lang.Boolean")||n.equals("java.lang.Integer")||n.equals("java.lang.Number")||n.equals("com.khl.kiosk.BookmarkItem")||n.equals("com.khl.kiosk.FileData")||n.equals("com.khl.kiosk.FolderData")||n.equals("com.khl.kiosk.RecentFileItem"))return super.resolveClass(type);
                throw new InvalidClassException("unknown legacy data type");
            }
            @Override protected Class<?> resolveProxyClass(String[] interfaces)throws IOException{throw new InvalidClassException("proxy data not supported");}
        }){
            Object value=in.readObject();if(!(value instanceof Hashtable))throw new IOException("invalid legacy data");
        }catch(ClassNotFoundException e){throw new IOException("cannot read original data",e);}
    }
    boolean add(String key,BookmarkItem item) throws IOException {
        if(key==null||key.length()==0)throw new IOException("missing record identity");
        synchronized(LOCK) {
            if(app.Bookmarks()==null)throw new IOException("invalid legacy bookmark data");Hashtable<String,BookmarkItem> next=bookmarks();
            if(next.containsKey(key))return false;
            next.put(key,item); write("bookmarks.xml",next);
            app.Bookmarks().clear(); app.Bookmarks().putAll(next); return true;
        }
    }
    void remove(Collection<String> keys) throws IOException {
        synchronized(LOCK) {
            if(app.Bookmarks()==null)throw new IOException("invalid legacy bookmark data");Hashtable<String,BookmarkItem> next=bookmarks();
            for(String key:keys)next.remove(key);
            write("bookmarks.xml",next); app.Bookmarks().clear(); app.Bookmarks().putAll(next);
        }
    }
    int position(String key,String display,boolean local) {
        synchronized(LOCK) {
            Hashtable<String,RecentFileItem> items=app.RecentFiles();if(items==null)return 0;
            RecentFileItem entry=items.get(key);
            if(entry==null && local)for(RecentFileItem candidate:items.values())if(display.equalsIgnoreCase(candidate.DisplayName)){entry=candidate; break;}
            if(entry==null||entry.Position==null||entry.LastSaved==null||System.currentTimeMillis()-entry.LastSaved.getTime()>=2592000000L)return 0;
            return Math.max(0,entry.Position);
        }
    }
    void savePosition(String key,String display,int position) throws IOException {
        if(key==null||key.isEmpty())return;
        synchronized(LOCK) {
            if(app.RecentFiles()==null)throw new IOException("invalid legacy playback data");Hashtable<String,RecentFileItem> next=new Hashtable<>(app.RecentFiles());
            long now=System.currentTimeMillis();
            Iterator<RecentFileItem> it=next.values().iterator();
            while(it.hasNext()){RecentFileItem e=it.next(); if(e.LastSaved==null||now-e.LastSaved.getTime()>=2592000000L)it.remove();}
            RecentFileItem e=new RecentFileItem();e.DisplayName=display;e.Position=Math.max(0,position);e.LastSaved=new Date(now);next.put(key,e);
            write("recent_files.xml",next);app.RecentFiles().clear();app.RecentFiles().putAll(next);
        }
    }
    static File root(boolean video) { return new File(Environment.getExternalStoragePublicDirectory(video?Environment.DIRECTORY_MOVIES:Environment.DIRECTORY_MUSIC),"KolHalashon.debug"); }
    static boolean inside(File file, File root) throws IOException {
        String path=file.getCanonicalPath(),base=root.getCanonicalPath();
        return path.equals(base)||path.startsWith(base+File.separator);
    }
    static boolean localFile(File file) throws IOException { return (inside(file,root(false))||inside(file,root(true)))&&file.isFile()&&file.canRead(); }
    static boolean deleteOwned(File file) throws IOException {
        if(!(inside(file,root(false))||inside(file,root(true))))throw new IOException("outside downloads");
        if(file.getCanonicalFile().equals(root(false).getCanonicalFile())||file.getCanonicalFile().equals(root(true).getCanonicalFile()))throw new IOException("cannot delete root");
        // Never traverse symbolic links or a stale pathname that resolves elsewhere.
        if(!new File(file.getParentFile().getCanonicalFile(),file.getName()).equals(file.getCanonicalFile()))throw new IOException("ambiguous file path");
        if(file.isDirectory()){
            File[] list=file.listFiles(); if(list==null)return false;
            for(File child:list)if(!deleteOwned(child))return false;
        }
        return file.delete();
    }
    static String safeName(String value) { String s=value==null?"":value.replaceAll("[\\\\/\\x00-\\x1f]","_").trim();if(s.isEmpty()||s.equals(".")||s.equals(".."))return "Unknown";int bytes=0,i=0;while(i<s.length()){int cp=s.codePointAt(i);int n=cp<=0x7f?1:cp<=0x7ff?2:cp<=0xffff?3:4;if(bytes+n>230)break;bytes+=n;i+=Character.charCount(cp);}return s.substring(0,i); }
}
