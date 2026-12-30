package com.shomer.kolh.nativeui;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.util.AtomicFile;
import java.io.*;
import java.net.*;

final class Catalog {
 static final String NAME="AndroidKhlDb.sqlite", ROUTE=Provider.API+"iPhone/AndroidKhlDb.sqlite";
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
 static final class Update {final long date,bytes;Update(long d,long b){date=d;bytes=b;}}
 synchronized Update check()throws Exception{installIfMissing();HttpURLConnection c=Provider.connection(ROUTE);try{
  c.setRequestMethod("HEAD");int status=c.getResponseCode();if(status!=200)throw new IOException("catalog check unavailable");
  long date=c.getLastModified(),size=c.getContentLength();if(date>0&&date-destination.lastModified()>86400000L)return new Update(date,size);
  return null;
 }finally{c.disconnect();}}
 interface Progress {boolean canceled();void written(long b);}
 synchronized void update(Update update, Progress progress)throws Exception{
  File tmp=File.createTempFile("catalog-download-", ".sqlite",destination.getParentFile());
  HttpURLConnection c=Provider.connection(ROUTE);
  try{
   if(c.getResponseCode()!=200)throw new IOException("catalog update unavailable");
   try(InputStream in=c.getInputStream()){copy(in,tmp,progress);}
   if(progress.canceled())throw new InterruptedIOException("cancelled");
   if(update.bytes>0&&tmp.length()!=update.bytes)throw new IOException("incomplete catalog");
   validate(tmp);if(progress.canceled())throw new InterruptedIOException("cancelled");publish(tmp);
   if(update.date>0)destination.setLastModified(update.date);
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
