package com.shomer.kolh.nativeui;
import android.app.DownloadManager;
import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.os.Environment;
import com.khl.kiosk.FileData;
import java.io.*;
import java.util.*;

final class Downloads {
 final Context c;final DownloadManager dm;final android.content.SharedPreferences prefs;
 Downloads(Context c){this.c=c.getApplicationContext();dm=(DownloadManager)c.getSystemService(Context.DOWNLOAD_SERVICE);prefs=c.getSharedPreferences("ShomerNativeDownloads",0);}
 synchronized long queue(FileData f,boolean video,String uri,String name)throws Exception{
  if(dm==null||!Provider.trusted(uri)||uri.startsWith("rtsp:"))throw new IOException("download unavailable");
  String folder=LegacyStore.safeName(name.replace("\"",""));String path=f.PathDesc==null?"":f.PathDesc;
  int slash=Math.max(path.lastIndexOf("->"),path.lastIndexOf(" / "));if(slash>=0)path=path.substring(slash+(path.startsWith("->",slash)?2:3)).trim();
  String filename=LegacyStore.safeName(Provider.first(f.FileName,"shiur")+", "+(path.isEmpty()?"":path+", ")+Provider.first(f.Title,"Shiur"))+(video?".mp4":".mp3");
  File root=LegacyStore.root(video);File destination=new File(new File(root,folder),filename);
  if(!LegacyStore.inside(destination,root))throw new IOException("invalid download destination");
  if(destination.exists())throw new IOException("already downloaded");
  String rel="KolHalashon/"+folder+"/"+filename;
  // Prevent a second enqueue to the exact same path, including pending downloads.
  for(Job j:jobs())if(rel.equals(prefs.getString("path-"+j.id,""))&&j.status!=DownloadManager.STATUS_FAILED)throw new IOException("download already queued");
  DownloadManager.Request req=new DownloadManager.Request(Uri.parse(uri)).setTitle(Provider.first(f.Title,"Shiur")).setDescription(name).setAllowedOverRoaming(false)
   .setDestinationInExternalPublicDir(video?Environment.DIRECTORY_MOVIES:Environment.DIRECTORY_MUSIC,rel)
   .setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
  req.allowScanningByMediaScanner();long id=dm.enqueue(req);
  Set<String> ids=new HashSet<>(prefs.getStringSet("ids",Collections.emptySet()));ids.add(Long.toString(id));prefs.edit().putStringSet("ids",ids).putString("path-"+id,rel).apply();return id;
 }
 static class Job{long id,bytes,total;int status;String title;}
 synchronized List<Job> jobs(){List<Job> list=new ArrayList<>();if(dm==null)return list;
  Set<String> ids=prefs.getStringSet("ids",Collections.emptySet());long[] values=new long[ids.size()];int i=0;for(String s:ids)try{values[i++]=Long.parseLong(s);}catch(NumberFormatException ignored){}
  if(i==0)return list;values=Arrays.copyOf(values,i);
  try(Cursor c=dm.query(new DownloadManager.Query().setFilterById(values))){if(c!=null)while(c.moveToNext()){
   Job j=new Job();j.id=c.getLong(c.getColumnIndexOrThrow(DownloadManager.COLUMN_ID));j.title=c.getString(c.getColumnIndexOrThrow(DownloadManager.COLUMN_TITLE));j.status=c.getInt(c.getColumnIndexOrThrow(DownloadManager.COLUMN_STATUS));
   j.bytes=c.getLong(c.getColumnIndexOrThrow(DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR));j.total=c.getLong(c.getColumnIndexOrThrow(DownloadManager.COLUMN_TOTAL_SIZE_BYTES));list.add(j);
  }}return list;
 }
 synchronized void cancel(long id)throws IOException{
  // Never remove a completed media file via queue management.
  for(Job j:jobs())if(j.id==id){if(j.status==DownloadManager.STATUS_SUCCESSFUL)throw new IOException("download already finished");dm.remove(id);Set<String> ids=new HashSet<>(prefs.getStringSet("ids",Collections.emptySet()));ids.remove(Long.toString(id));prefs.edit().putStringSet("ids",ids).remove("path-"+id).apply();return;}
  throw new IOException("download no longer exists");
 }
}
