package com.shomer.kolh.nativeui;

import android.content.Context;
import android.os.Build;
import android.os.SystemClock;
import android.util.AtomicFile;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.concurrent.*;

/** Diagnostic-only local ledger. No external I/O until explicit report export. */
final class SessionLog {
    private static final int LIMIT=5000, CHAR_LIMIT=700000, DISK_LIMIT=1200000;
    private static final ArrayDeque<String> events=new ArrayDeque<>();
    private static final ScheduledExecutorService writer=Executors.newSingleThreadScheduledExecutor(r->{Thread t=new Thread(r,"KolSessionLog");t.setPriority(Thread.MIN_PRIORITY);return t;});
    private static long begin=SystemClock.elapsedRealtime(), startedWall=System.currentTimeMillis(), seq, generation=1;
    private static int chars, dropped;
    private static boolean homeClosed, opened, scheduled, storageError;
    private static File currentFile, previousFile;
    private static String previous="",pendingPrevious=null;
    // Only accessed by the single writer thread.
    private static long writtenGeneration=-1,writtenSeq;
    private static int writtenCount;
    static synchronized void init(Context c){
        if(currentFile!=null)return;
        File dir=c.getApplicationContext().getFilesDir();
        currentFile=new File(dir,"diagnostic-current.log");previousFile=new File(dir,"diagnostic-previous.log");
        writer.execute(()->{
            try{
                String recovered=read(currentFile);
                if(!recovered.isEmpty()){atomic(previousFile,recovered);}else recovered=read(previousFile);
                synchronized(SessionLog.class){if(pendingPrevious==null&&previous.isEmpty())previous=recovered;}
            }catch(IOException|RuntimeException e){synchronized(SessionLog.class){storageError=true;}}
        });
        schedule(false);
    }
    static synchronized void homeOpen(Context c){
        init(c);
        if(homeClosed){
            previous=report();pendingPrevious=previous;
            events.clear();chars=0;dropped=0;seq=0;generation++;begin=SystemClock.elapsedRealtime();startedWall=System.currentTimeMillis();homeClosed=false;
            add("app session opened");schedule(true);
        }else if(!opened){opened=true;add("app session opened");}else add("home created");
    }
    static synchronized void homeClose(){
        add("app home closed");homeClosed=true;schedule(true);
    }
    static synchronized void add(String event){
        // The caller passes fixed categories and validated numeric/media metadata only.
        // Never pass user text, titles, IDs, URLs, exception messages, or raw input here.
        if(event==null)return;
        String line="+"+(SystemClock.elapsedRealtime()-begin)+"ms "+event.replace('\r',' ').replace('\n',' ');
        if(line.length()>2048)line=line.substring(0,2048);
        events.addLast(line);chars+=line.length()+1;seq++;
        while(events.size()>LIMIT||chars>CHAR_LIMIT){chars-=events.removeFirst().length()+1;dropped++;}
        schedule(false);
    }
    private static void schedule(boolean immediate){
        if(currentFile==null)return;
        if(immediate){writer.execute(SessionLog::flush);return;}
        if(!scheduled){scheduled=true;writer.schedule(SessionLog::flush,1,TimeUnit.SECONDS);}
    }
    static synchronized void checkpoint(){schedule(true);}
    private static String utc(long value){java.text.SimpleDateFormat f=new java.text.SimpleDateFormat("yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'",java.util.Locale.US);f.setTimeZone(java.util.TimeZone.getTimeZone("UTC"));return f.format(new java.util.Date(value));}
    private static String header(long started){return "Kol Haloshon.test 0.1.6 (7) whole-app diagnostics\nAndroid API "+Build.VERSION.SDK_INT+"\nSession opened UTC: "+utc(started)+"\nNo titles, URLs, keys, access codes, search text, or paths.\n";}
    static synchronized String report(){
        StringBuilder b=new StringBuilder(header(startedWall)).append("Report generated UTC: ").append(utc(System.currentTimeMillis())).append("\nEvents ").append(events.size()).append('/').append(LIMIT).append(", dropped ").append(dropped)
            .append("\nPrivate persistence: ").append(storageError?"write problem observed":"enabled").append("\n\n");
        for(String e:events)b.append(e).append('\n');return b.toString();
    }
    static synchronized String previousReport(){
        return previous.isEmpty()?"":previous+"\nPrevious report exported UTC: "+utc(System.currentTimeMillis())+"\n";
    }
    private static void flush(){
        final List<String> copy;final long end,g,wall;final int droppedCount;final String old;final File dst,prev;
        synchronized(SessionLog.class){
            scheduled=false;if(currentFile==null)return;
            dst=currentFile;prev=previousFile;end=seq;g=generation;wall=startedWall;droppedCount=dropped;old=pendingPrevious;
            copy=new ArrayList<>(events);
        }
        try{
            if(old!=null){atomic(prev,old);synchronized(SessionLog.class){if(pendingPrevious==old)pendingPrevious=null;}}
            if(end==writtenSeq&&g==writtenGeneration)return;
            int from=(int)Math.max(0,writtenSeq-(end-copy.size()));
            boolean full=g!=writtenGeneration||writtenSeq<end-copy.size()||from>copy.size()||writtenCount+(copy.size()-from)>LIMIT+1000||dst.length()>DISK_LIMIT-100000;
            StringBuilder lines=new StringBuilder();
            if(full){lines.append(header(wall)).append("Recovered private session; events may be truncated if app was killed.\nOlder events dropped at last compaction: ").append(droppedCount).append("\n\n");from=0;}
            for(int i=from;i<copy.size();i++)lines.append(copy.get(i)).append('\n');
            byte[] bytes=lines.toString().getBytes(StandardCharsets.UTF_8);
            if(!full&&dst.length()+bytes.length>DISK_LIMIT){
                full=true;from=0;lines.setLength(0);lines.append(header(wall)).append("Recovered private session; older events dropped: ").append(droppedCount).append("\n\n");
                for(String item:copy)lines.append(item).append('\n');
            }
            if(full){atomic(dst,lines.toString());writtenCount=copy.size();}
            else{try(FileOutputStream out=new FileOutputStream(dst,true)){out.write(bytes);}writtenCount+=copy.size()-from;}
            writtenGeneration=g;writtenSeq=end;
            synchronized(SessionLog.class){storageError=false;}
        }catch(IOException|RuntimeException e){writtenGeneration=-1;synchronized(SessionLog.class){storageError=true;}}
    }
    private static void atomic(File dst,String content)throws IOException{
        AtomicFile file=new AtomicFile(dst);FileOutputStream out=file.startWrite();
        try{out.write(content.getBytes(StandardCharsets.UTF_8));file.finishWrite(out);}
        catch(IOException|RuntimeException e){file.failWrite(out);throw e;}
    }
    private static String read(File dst)throws IOException{
        if(!dst.exists()&&!new File(dst.getPath()+".bak").exists())return "";
        try(InputStream in=new AtomicFile(dst).openRead();ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] b=new byte[8192];int n;while((n=in.read(b))!=-1){if(out.size()+n>DISK_LIMIT)return "";out.write(b,0,n);}
            String value=new String(out.toByteArray(),StandardCharsets.UTF_8);
            int last=value.lastIndexOf('\n');if(last<0)return "";value=value.substring(0,last+1);
            // Recover at most the newest 5,000 records, plus a short explanatory header.
            String[] lines=value.split("\n");if(lines.length<=LIMIT+8)return value;
            StringBuilder trimmed=new StringBuilder();for(int i=0;i<Math.min(4,lines.length);i++)trimmed.append(lines[i]).append('\n');trimmed.append("Recovered private session; older events trimmed.\n\n");
            for(int i=lines.length-LIMIT;i<lines.length;i++)trimmed.append(lines[i]).append('\n');return trimmed.toString();
        }
    }
}
