package com.shomer.kolh.nativeui;
import android.app.Activity;
import android.content.*;
import android.net.Uri;
import android.os.*;
import android.widget.Toast;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
final class DiagnosticExport {
 static final int REQUEST=862;
 private DiagnosticExport(){}
 static boolean request(Activity a,boolean hebrew){
  Intent i=new Intent(Intent.ACTION_CREATE_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("text/plain").putExtra(Intent.EXTRA_TITLE,"Kol-Haloshon-native-diagnostics.txt");
  try{a.startActivityForResult(i,REQUEST);return true;}catch(RuntimeException e){Toast.makeText(a,hebrew?"לא ניתן לפתוח בורר קבצים":"Document picker unavailable",Toast.LENGTH_SHORT).show();return false;}
 }
 static void result(Activity a,int result,Intent data,boolean hebrew){
  if(result!=Activity.RESULT_OK||data==null)return;
  Uri uri=data.getData();if(uri==null||!"content".equals(uri.getScheme()))return;
  Context app=a.getApplicationContext();byte[] bytes=Diagnostics.report(Build.VERSION.SDK_INT).getBytes(StandardCharsets.UTF_8);
  new Thread(()->{
   boolean ok=false;try(OutputStream out=app.getContentResolver().openOutputStream(uri,"wt")){if(out!=null){out.write(bytes);out.flush();ok=true;}}catch(Exception ignored){ok=false;}
   final boolean saved=ok;new Handler(Looper.getMainLooper()).post(()->Toast.makeText(app,saved?(hebrew?"הדוח נשמר":"Diagnostics saved"):(hebrew?"שמירת הדוח נכשלה":"Could not save diagnostics"),Toast.LENGTH_SHORT).show());
  },"KolDiagnosticExport").start();
 }
}
