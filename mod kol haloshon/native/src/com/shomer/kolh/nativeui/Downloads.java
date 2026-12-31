package com.shomer.kolh.nativeui;
import android.app.DownloadManager;
import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.os.Environment;
import com.khl.kiosk.FileData;
import java.io.*;
import java.net.*;
import android.media.MediaScannerConnection;
import java.util.*;

final class Downloads {
 final Context c;final DownloadManager dm;final android.content.SharedPreferences prefs;
 Downloads(Context c){this.c=c.getApplicationContext();dm=(DownloadManager)c.getSystemService(Context.DOWNLOAD_SERVICE);prefs=c.getSharedPreferences("ShomerNativeDownloads",0);}
 static class Target { final File file;final String rel,name,title,uri;final boolean video;Target(File f,String rel,String n,String t,String u,boolean v){this.file=f;this.rel=rel;name=n;title=t;uri=u;video=v;} }
 static class Duplicate extends IOException {Duplicate(){super("already downloaded or queued");}}
 static class Fallback extends IOException {final Target target;Fallback(Target t){super("download manager unavailable");target=t;}}
 Target target(FileData f,boolean video,String uri,String name)throws Exception{
  if(!Provider.trusted(uri)||uri.startsWith("rtsp:"))throw new IOException("download unavailable");
  String folder=LegacyStore.safeName(name.replace("\"",""));String path=f.PathDesc==null?"":f.PathDesc;
  int slash=Math.max(path.lastIndexOf("->"),path.lastIndexOf(" / "));if(slash>=0)path=path.substring(slash+(path.startsWith("->",slash)?2:3)).trim();else if(path.contains(","))path=path.substring(path.lastIndexOf(",")+1).trim();
  String filename=LegacyStore.safeName(Provider.first(f.FileName,"shiur")+", "+(path.isEmpty()?"":path+", ")+Provider.first(f.Title,"Shiur"))+(video?".mp4":".mp3");
  File root=LegacyStore.root(video);File destination=new File(new File(root,folder),filename);
  if(!LegacyStore.inside(destination,root))throw new IOException("invalid download destination");
  if(destination.exists())throw new Duplicate();
  String rel="KolHalashon/"+folder+"/"+filename;
  return new Target(destination,rel,name,Provider.first(f.Title,"Shiur"),uri,video);
 }
 synchronized long queue(FileData f,boolean video,String uri,String name)throws Exception{
  Target target=target(f,video,uri,name);
  if(dm==null)throw new Fallback(target);
  // Prevent duplicate pending entries, including older-version jobs from this same app.
  for(Job j:jobs())if((target.rel.equals(prefs.getString("path-"+j.id,""))||target.file.getAbsolutePath().equals(j.local))&&j.status!=DownloadManager.STATUS_FAILED&&j.status!=DownloadManager.STATUS_SUCCESSFUL)throw new Duplicate();
  try{
   DownloadManager.Request req=new DownloadManager.Request(Uri.parse(target.uri)).setTitle(target.title).setDescription(name).setAllowedOverRoaming(false)
    .setDestinationInExternalPublicDir(video?Environment.DIRECTORY_MOVIES:Environment.DIRECTORY_MUSIC,target.rel)
    .setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
   req.allowScanningByMediaScanner();long id=dm.enqueue(req);
   Set<String> ids=new HashSet<>(prefs.getStringSet("ids",Collections.emptySet()));ids.add(Long.toString(id));prefs.edit().putStringSet("ids",ids).putString("path-"+id,target.rel).apply();return id;
  }catch(RuntimeException e){throw new Fallback(target);}
 }
 static boolean concreteVideo(String uri){
  if(!Provider.trusted(uri))return false;try{URI u=new URI(uri);return ("http".equals(u.getScheme())||"https".equals(u.getScheme()))&&u.getPath().toLowerCase(Locale.ROOT).endsWith(".mp4");}catch(Exception e){return false;}
 }
 interface SizeProbe {long size(String source)throws Exception;}
 private static volatile SizeProbe sizeProbe=Downloads::realVerifiedVideoSize;
 static long verifiedVideoSize(String source)throws Exception{return sizeProbe.size(source);}
 static long realVerifiedVideoSize(String source)throws Exception{
  String uri=source;for(int hop=0;hop<4;hop++){
   HttpURLConnection con=Provider.connection(uri);
   try{con.setRequestMethod("HEAD");con.setConnectTimeout(8000);con.setReadTimeout(12000);int status=con.getResponseCode();
    if(status>=300&&status<400){String location=con.getHeaderField("Location");if(location==null)throw new IOException("invalid download redirect");uri=new URL(new URL(uri),location).toString();continue;}
    if(status!=200||con.getContentType()==null||con.getContentType().toLowerCase(Locale.ROOT).startsWith("audio/")||!mediaType(con.getContentType()))throw new IOException("download unavailable");
    String len=con.getHeaderField("Content-Length");long size;try{size=Long.parseLong(len);}catch(Exception e){throw new IOException("unknown download size");}
    if(size<=0)throw new IOException("unknown download size");return size;
   }finally{con.disconnect();}
  }throw new IOException("download redirect unavailable");
 }
 static boolean enoughVideoSpace(long size){
  if(size<=0||size>Long.MAX_VALUE-20L*1024*1024)return false;File f=LegacyStore.root(true);while(!f.exists()&&f.getParentFile()!=null)f=f.getParentFile();return f.getUsableSpace()>size+20L*1024*1024;
 }
 interface Progress {boolean cancelled();void update(long bytes,long total);}
 void direct(Target target,Progress progress)throws Exception{
  File parent=target.file.getParentFile();if(!parent.exists()&&!parent.mkdirs())throw new IOException("download storage unavailable");
  if(target.file.exists())throw new Duplicate();if(!LegacyStore.inside(target.file,LegacyStore.root(target.video)))throw new IOException("invalid download destination");
  File temp=File.createTempFile(".kol-", ".part",parent);HttpURLConnection con=null;
  try{
   String uri=target.uri;for(int redirects=0;;redirects++){
    con=Provider.connection(uri);int status=con.getResponseCode();
    if(status>=300&&status<400&&redirects<3){String next=con.getHeaderField("Location");if(next==null)throw new IOException("download redirect invalid");uri=new URL(new URL(uri),next).toString();con.disconnect();con=null;continue;}
    if(status!=200)throw new IOException("download unavailable");break;
   }
   String mime=con.getContentType();if(!mediaType(mime))throw new IOException("provider returned non-media response");
   long total=con.getContentLength(),count=0;
   try(InputStream in=con.getInputStream();FileOutputStream out=new FileOutputStream(temp)){
    byte[] b=new byte[32768];for(int n;(n=in.read(b))!=-1;){if(progress.cancelled())throw new InterruptedIOException("cancelled");if(count==0&&!mediaStart(b,n))throw new IOException("provider returned an error document");out.write(b,0,n);count+=n;progress.update(count,total);}out.getFD().sync();
   }
   if(progress.cancelled())throw new InterruptedIOException("cancelled");if(count==0)throw new IOException("empty download");if(total>0&&count!=total)throw new IOException("incomplete download");
   if(target.file.exists()||!temp.renameTo(target.file))throw new IOException("download publication failed");
   MediaScannerConnection.scanFile(c,new String[]{target.file.getAbsolutePath()},null,null);
  }finally{if(con!=null)con.disconnect();temp.delete();}
 }
 static boolean mediaType(String type){
  if(type==null||type.trim().isEmpty())return true;String t=type.toLowerCase(Locale.ROOT).split(";",2)[0].trim();
  return t.startsWith("audio/")||t.startsWith("video/")||t.equals("application/octet-stream")||t.equals("application/mp4")||t.equals("binary/octet-stream")||t.equals("application/force-download");
 }
 static boolean mediaStart(byte[] bytes,int length){
  if(length<=0)return false;int offset=length>=3&&(bytes[0]&255)==0xef&&(bytes[1]&255)==0xbb&&(bytes[2]&255)==0xbf?3:0;
  String prefix=new String(bytes,offset,Math.min(length-offset,128),java.nio.charset.StandardCharsets.US_ASCII).trim().toLowerCase(Locale.ROOT);
  return !(prefix.startsWith("<")||prefix.startsWith("{")||prefix.startsWith("[")||prefix.startsWith("error")||prefix.startsWith("access denied"));
 }
 static class Job{long id,bytes,total;int status;String title,local;}
 synchronized List<Job> jobs(){List<Job> list=new ArrayList<>();if(dm==null)return list;
  Set<String> ids=prefs.getStringSet("ids",Collections.emptySet());
  try(Cursor cur=dm.query(new DownloadManager.Query())){if(cur!=null)while(cur.moveToNext()){
   Job j=new Job();j.id=cur.getLong(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_ID));j.title=cur.getString(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_TITLE));j.status=cur.getInt(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_STATUS));
   j.bytes=cur.getLong(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR));j.total=cur.getLong(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_TOTAL_SIZE_BYTES));
   String value=cur.getString(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_LOCAL_URI));j.local=value!=null?Uri.parse(value).getPath():null;
   boolean owned=ids.contains(Long.toString(j.id));if(!owned&&j.local!=null)try{File f=new File(j.local);owned=LegacyStore.inside(f,LegacyStore.root(false))||LegacyStore.inside(f,LegacyStore.root(true));}catch(IOException ignored){}
   if(!owned&&j.local==null){String source=cur.getString(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_URI));owned=Provider.trusted(source)&&!source.contains("AndroidKhlDb.sqlite");}if(owned)list.add(j);
  }}return list;
 }
 synchronized void cancel(long id)throws IOException{
  // Never remove a completed media file via queue management.
  for(Job j:jobs())if(j.id==id){if(j.status==DownloadManager.STATUS_SUCCESSFUL)throw new IOException("download already finished");dm.remove(id);Set<String> ids=new HashSet<>(prefs.getStringSet("ids",Collections.emptySet()));ids.remove(Long.toString(id));prefs.edit().putStringSet("ids",ids).remove("path-"+id).apply();return;}
  throw new IOException("download no longer exists");
 }
}
