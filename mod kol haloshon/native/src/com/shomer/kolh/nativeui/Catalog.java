package com.shomer.kolh.nativeui;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.util.AtomicFile;
import java.io.*;
import java.net.*;
import java.util.*;
import com.khl.kiosk.FolderData;

final class Catalog {
 static final String NAME="AndroidKhlDb.sqlite", ROUTE="https://api.kolhalashon.com/iPhone/AndroidKhlDb.sqlite";
 final File destination;final Context context;
 Catalog(Context ctx){context=ctx.getApplicationContext();destination=context.getDatabasePath(NAME);}
 synchronized void installIfMissing()throws Exception{
  AtomicFile baseline=new AtomicFile(destination);
  // openRead recovers any interrupted previous atomic publication before deciding to initialize.
  if(destination.exists()||new File(destination.getPath()+".bak").exists()){
   try(FileInputStream ignored=baseline.openRead()){return;}
  }
  File parent=destination.getParentFile();if(!parent.exists()&&!parent.mkdirs())throw new IOException("catalog storage unavailable");
  File tmp=File.createTempFile("catalog-initial-", ".sqlite",parent);
  try(InputStream in=context.getAssets().open("AndroidKhlDb.mp3")){copy(in,tmp,null);validate(tmp);publish(tmp);}finally{tmp.delete();}
 }
 static final class Update {final long date,bytes;final String etag;Update(long d,long b){this(d,b,"");}Update(long d,long b,String e){date=d;bytes=b;etag=e==null?"":e;}}
 // The bundled database does not have a trustworthy server Last-Modified timestamp.
 // Its first install mtime is today, not the archive version. Persist only verified remote identity.
 synchronized Update check()throws Exception{
  installIfMissing();HttpURLConnection c=Provider.connection(ROUTE);
  try{
   // Match the original GET-based check; headers only, close before reading the body.
   c.setRequestMethod("GET");int status=c.getResponseCode();
   if(status!=200)throw new IOException("Catalog HTTP "+status);
   String content=c.getContentType();if(content!=null&&content.toLowerCase(Locale.ROOT).contains("text/html"))throw new IOException("Invalid catalog response");
   long date=c.getLastModified(),size=c.getContentLength();String etag=c.getHeaderField("ETag");if(etag==null)etag="";
   android.content.SharedPreferences metadata=context.getSharedPreferences("ShomerCatalog",0);
   long fetched=metadata.getLong("remoteDate",0);String previous=metadata.getString("remoteETag","");
   boolean known=!etag.isEmpty()&&!previous.isEmpty()?etag.equals(previous):date>0&&date==fetched;
   if(!known||(size>0&&size!=destination.length()))return new Update(date,size,etag);
   return null;
  }finally{c.disconnect();}
 }
 // This is a metadata-only, read-only fallback to the exact bundled or updated catalog.
 // Do not infer files or access authorization; actual files still require a provider response.
 synchronized List<FolderData> folders(int id,String path,String desc,boolean video,boolean he)throws Exception{
  installIfMissing();
  try(SQLiteDatabase db=SQLiteDatabase.openDatabase(destination.getAbsolutePath(),null,SQLiteDatabase.OPEN_READONLY)){
   int parent=id;
   if(path!=null&&!path.isEmpty()){
    try(Cursor c=db.rawQuery("SELECT ZTREEID FROM ZFOLDERTREE WHERE ZPATH = ? COLLATE NOCASE LIMIT 2",new String[]{path})){
     if(c.moveToFirst()){parent=c.getInt(0);if(c.moveToNext())throw new IOException("Ambiguous catalog path");}
     else{
      // These exact legacy category roots moved in the online tree. Resolve only the known
      // category and content-language scope from the bundled catalog, not by display text.
      String[] parts=path.split("\\|");String leaf=parts[parts.length-1];String language=parts[0];
      if(parts.length<2||!(leaf.equalsIgnoreCase("MoadeyShanaDir")||leaf.equalsIgnoreCase("ParashatHashavuaDir")))return Collections.emptyList();
      try(Cursor root=db.rawQuery("SELECT ZTREEID FROM ZFOLDERTREE WHERE ZPATH = ? COLLATE NOCASE LIMIT 2",new String[]{language+"|"+leaf})){
       if(!root.moveToFirst())return Collections.emptyList();parent=root.getInt(0);if(root.moveToNext())throw new IOException("Ambiguous category");
      }
     }
    }
   }
   List<FolderData> out=new ArrayList<>();
   try(Cursor c=db.rawQuery("SELECT ZTREEID,ZPARENTID,ZPATH,ZPROMPT,ZPROMPTDESC,ZPROMPTDESCENGLISH,ZTREEEDGE,ZVIDEO,ZAUDIO,ZNUMBEROFLEAVES,ZNUMBEROFLEAVESVIDEO,ZORDER,ZISLINK FROM ZFOLDERTREE WHERE ZPARENTID=?"+(video?" AND ZVIDEO=1":"")+" ORDER BY ZORDER,ZTREEID",new String[]{String.valueOf(parent)})){
    while(c.moveToNext()){
     FolderData f=new FolderData();f.TreeID=c.getInt(0);f.ParentID=c.getInt(1);f.Path=c.getString(2);f.Prompt=c.getString(3);f.PromptDesc=c.getString(4);f.PromptDescEnglish=c.getString(5);
     f.TreeEdge=c.getInt(6)!=0;f.Video=c.getInt(7)!=0;f.Audio=c.getInt(8)!=0;f.NumberOfLeaves=c.getInt(9);f.NumberOfLeavesVideo=c.getInt(10);f.Order=c.getInt(11);f.IsLink=c.getInt(12)!=0;f.PathDesc=Provider.appendPath(desc,Provider.folderName(f,he));
     if(f.Path!=null&&!f.Path.isEmpty())out.add(f);
    }
   }
   return out;
  }
 }
 // Metadata-only secondary search when the service fails or returns no rows. Never
 // pretend these folder matches are individual files or claims about duration.
 synchronized List<Provider.Hit> searchFolders(String text,String languages,boolean exact,boolean he,boolean video)throws Exception{
  installIfMissing();String term=text.trim();if(term.isEmpty())return Collections.emptyList();
  List<Provider.Hit> hits=new ArrayList<>();
  try(SQLiteDatabase db=SQLiteDatabase.openDatabase(destination.getAbsolutePath(),null,SQLiteDatabase.OPEN_READONLY)){
   // instr uses literal text, so user-entered % and _ are not wildcard expressions.
   String condition=exact?"(ZPROMPTDESC = ? COLLATE NOCASE OR ZPROMPTDESCENGLISH = ? COLLATE NOCASE)":"(instr(lower(ZPROMPTDESC),lower(?))>0 OR instr(lower(ZPROMPTDESCENGLISH),lower(?))>0)";
   try(Cursor c=db.rawQuery("SELECT ZTREEID,ZPARENTID,ZPATH,ZPROMPT,ZPROMPTDESC,ZPROMPTDESCENGLISH,ZTREEEDGE,ZVIDEO,ZAUDIO,ZNUMBEROFLEAVES,ZNUMBEROFLEAVESVIDEO,ZORDER,ZISLINK FROM ZFOLDERTREE WHERE "+condition+(video?" AND ZVIDEO=1":"")+" ORDER BY ZPATH,ZTREEID",new String[]{term,term})){
    Set<String> seen=new HashSet<>(),allowed=new HashSet<>(Arrays.asList(languages.split("\\|")));Map<Integer,String> parentLabels=new HashMap<>();
    while(hits.size()<200&&c.moveToNext()){
     FolderData f=new FolderData();f.TreeID=c.getInt(0);f.ParentID=c.getInt(1);f.Path=c.getString(2);f.Prompt=c.getString(3);f.PromptDesc=c.getString(4);f.PromptDescEnglish=c.getString(5);
     if(f.Path==null||f.Path.isEmpty()||!seen.add(f.Path))continue;
     String lang=f.Path.split("\\|",2)[0];if(!languages.equals("ALL")&&!allowed.contains(lang))continue;
     f.TreeEdge=c.getInt(6)!=0;f.Video=c.getInt(7)!=0;f.Audio=c.getInt(8)!=0;f.NumberOfLeaves=c.getInt(9);f.NumberOfLeavesVideo=c.getInt(10);f.Order=c.getInt(11);f.IsLink=c.getInt(12)!=0;
     String title=Provider.folderName(f,he),parent=parentLabels.get(f.ParentID);
     if(parent==null){try(Cursor pc=db.rawQuery("SELECT ZPROMPTDESC,ZPROMPTDESCENGLISH FROM ZFOLDERTREE WHERE ZTREEID=? LIMIT 1",new String[]{String.valueOf(f.ParentID)})){parent=pc.moveToFirst()?(he?Provider.first(pc.getString(0),pc.getString(1)):Provider.first(pc.getString(1),pc.getString(0))):"";}parentLabels.put(f.ParentID,parent);}
     f.PathDesc=Provider.appendPath(parent,title);Provider.Hit h=new Provider.Hit();h.savedFolder=f;h.path=f.Path;h.title=title;h.rabbi=h.title;h.description=Provider.appendPath(lang,parent);hits.add(h);
    }
   }
  }
  return hits;
 }
 interface Progress {boolean canceled();void written(long b);}
 synchronized void update(Update update, Progress progress)throws Exception{
  File tmp=File.createTempFile("catalog-download-", ".sqlite",destination.getParentFile());
  HttpURLConnection c=Provider.connection(ROUTE);
  try{
   int status=c.getResponseCode();if(status!=200)throw new IOException("Catalog HTTP "+status);
   String content=c.getContentType();if(content!=null&&content.toLowerCase(Locale.ROOT).contains("text/html"))throw new IOException("Invalid catalog response");
   String currentETag=c.getHeaderField("ETag");long currentDate=c.getLastModified();
   if(!update.etag.isEmpty()&&!update.etag.equals(currentETag)||update.date>0&&currentDate>0&&update.date!=currentDate)throw new IOException("catalog changed; check again");
   try(InputStream in=c.getInputStream()){copy(in,tmp,progress);}
   if(progress.canceled())throw new InterruptedIOException("cancelled");
   if(update.bytes>0&&tmp.length()!=update.bytes)throw new IOException("incomplete catalog");
   validate(tmp);if(progress.canceled())throw new InterruptedIOException("cancelled");publish(tmp);
   if(update.date>0)destination.setLastModified(update.date);
   context.getSharedPreferences("ShomerCatalog",0).edit().putLong("remoteDate",update.date).putString("remoteETag",update.etag).commit();
  }finally{c.disconnect();tmp.delete();}
 }
 private static void copy(InputStream input,File out,Progress p)throws IOException{
  try(FileOutputStream target=new FileOutputStream(out)){byte[] b=new byte[32768];long count=0;for(int n;(n=input.read(b))!=-1;){
   if(p!=null&&p.canceled())throw new InterruptedIOException("cancelled");if((count+=n)>128L*1024*1024)throw new IOException("catalog too large");
   target.write(b,0,n);if(p!=null)p.written(count);
  }target.getFD().sync();}
 }
 private static void validate(File f)throws IOException{
  SQLiteDatabase db=null;
  try{
   db=SQLiteDatabase.openDatabase(f.getAbsolutePath(),null,SQLiteDatabase.OPEN_READONLY);
   try(Cursor c=db.rawQuery("PRAGMA quick_check",null)){if(!c.moveToFirst()||!"ok".equals(c.getString(0)))throw new IOException("catalog integrity failed");}
   try(Cursor c=db.rawQuery("SELECT ZTREEID,ZPARENTID,ZPATH,ZPROMPTDESC FROM ZFOLDERTREE LIMIT 1",null)){if(!c.moveToFirst())throw new IOException("catalog empty");}
  }catch(RuntimeException e){throw new IOException("invalid catalog",e);}finally{if(db!=null)db.close();}
 }
 private void publish(File validated)throws IOException{
  AtomicFile af=new AtomicFile(destination);FileOutputStream out=af.startWrite();
  try(FileInputStream in=new FileInputStream(validated)){byte[] b=new byte[32768];for(int n;(n=in.read(b))!=-1;)out.write(b,0,n);out.getFD().sync();af.finishWrite(out);}
  catch(IOException|RuntimeException e){af.failWrite(out);throw e;}
 }
}
