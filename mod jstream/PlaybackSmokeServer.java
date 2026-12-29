package com.shomer.test;

import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.concurrent.*;
import java.util.regex.*;

/** Guest-only synthetic HTTP fixtures. No external URLs, files or media inputs. */
public final class PlaybackSmokeServer {
    private static final Map<String,String> ROUTES = new HashMap<>();
    static {
        ROUTES.put("/slow/", "slow");
        ROUTES.put("/stall/", "stall");
        ROUTES.put("/fallback/", "fallback");
        ROUTES.put("/rejected/", "rejected");
        ROUTES.put("/first-hdb/", "direct-hdb");
        ROUTES.put("/first-rkhmusic/", "direct-rkhmusic");
        ROUTES.put("/document/", "document");
    }
    private static final byte[] SILENCE = silence();
    private static final byte[] INVALID = new byte[65536];
    private static final byte[] DOCUMENT = "<!doctype html><html><body>Non-audio test document</body></html>".getBytes(StandardCharsets.US_ASCII);
    private static final Pattern RANGE = Pattern.compile("bytes=(\\d+)-(\\d*)");
    private static final Map<String,Integer> counts = new TreeMap<>();
    private static File dir;
    private static byte[] silence() {
        int pcm = 16000 * 90 * 2;
        byte[] wav = new byte[44 + pcm];
        java.nio.ByteBuffer b = java.nio.ByteBuffer.wrap(wav).order(java.nio.ByteOrder.LITTLE_ENDIAN);
        b.put("RIFF".getBytes(StandardCharsets.US_ASCII)).putInt(36 + pcm);
        b.put("WAVEfmt ".getBytes(StandardCharsets.US_ASCII)).putInt(16);
        b.putShort((short)1).putShort((short)1).putInt(16000).putInt(32000);
        b.putShort((short)2).putShort((short)16);
        b.put("data".getBytes(StandardCharsets.US_ASCII)).putInt(pcm);
        return wav;
    }
    private static synchronized void writeState(String name, String s) throws IOException {
        File tmp = new File(dir, name+".tmp");
        try (FileOutputStream f = new FileOutputStream(tmp)) {
            f.write(s.getBytes(StandardCharsets.US_ASCII));
        }
        if (!tmp.renameTo(new File(dir, name))) throw new IOException("fixture state rename");
    }
    private static synchronized void bump(String key) throws IOException {
        counts.put(key, counts.getOrDefault(key, 0)+1);
        StringBuilder out = new StringBuilder();
        for (Map.Entry<String,Integer> e : counts.entrySet()) out.append(e.getKey()).append('=').append(e.getValue()).append('\n');
        writeState("counts", out.toString());
    }
    private static String line(InputStream in) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        for (int i=0;i<8192;i++) {
            int c=in.read();
            if(c<0) return out.size()==0 ? null : out.toString("US-ASCII");
            if(c=='\n') return out.toString("US-ASCII");
            if(c!='\r') out.write(c);
        }
        throw new IOException("fixture header too long");
    }
    private static void header(OutputStream out,int status,String mime,int len,String extra) throws IOException {
        String reason=status==200?"OK":status==206?"Partial Content":status==403?"Forbidden":status==404?"Not Found":"Range Not Satisfiable";
        String h="HTTP/1.0 "+status+" "+reason+"\r\nConnection: close\r\n";
        if(mime!=null)h+="Content-Type: "+mime+"\r\n";
        if(len>=0)h+="Content-Length: "+len+"\r\n";
        if(extra!=null)h+=extra;
        out.write((h+"\r\n").getBytes(StandardCharsets.US_ASCII));
        out.flush();
    }
    private static void serve(Socket socket) {
        try(Socket s=socket) {
            s.setSoTimeout(5000);
            InputStream in=new BufferedInputStream(s.getInputStream());
            OutputStream out=s.getOutputStream();
            String request=line(in);
            if(request==null)return;
            String[] parts=request.split(" ");
            if(parts.length!=3||(!parts[0].equals("GET")&&!parts[0].equals("HEAD")))return;
            boolean body=parts[0].equals("GET");
            String path=parts[1].split("\\?",2)[0];
            boolean legacy=false;
            String range=null;
            for(int i=0;i<64;i++){
                String h=line(in);
                if(h==null||h.isEmpty())break;
                int p=h.indexOf(':');
                if(p<0)continue;
                String k=h.substring(0,p).trim(),v=h.substring(p+1).trim();
                if(k.equalsIgnoreCase("User-Agent"))legacy=v.equals("JStream");
                if(k.equalsIgnoreCase("Range"))range=v;
                if(i==63)return;
            }
            if(path.equals("/probe")){header(out,200,null,0,null);return;}
            String route=ROUTES.get(path);
            if(route==null){bump("unexpected");header(out,404,null,0,null);return;}
            bump(route+"."+(legacy?"legacy":"native"));
            if(route.equals("rejected")){header(out,403,null,0,null);return;}
            if(route.equals("document")){
                header(out,200,"text/html; charset=UTF-8",DOCUMENT.length,null);
                if(body)out.write(DOCUMENT);
                return;
            }
            if(route.equals("stall")){
                // Stay silent past the production 25-second engine deadline.
                long deadline=System.nanoTime()+TimeUnit.SECONDS.toNanos(45);
                while(System.nanoTime()<deadline&&!new File(dir,"stop").exists())Thread.sleep(100);
                return;
            }
            if(route.equals("slow")){
                header(out,200,"audio/mpeg",-1,null);
                long deadline=System.nanoTime()+TimeUnit.SECONDS.toNanos(15);
                while(System.nanoTime()<deadline&&!new File(dir,"release-slow").exists()&&!new File(dir,"stop").exists())Thread.sleep(100);
                if(body)out.write(INVALID);
                return;
            }
            byte[] data=legacy&&route.equals("fallback")?INVALID:SILENCE;
            String mime=data==INVALID?"audio/mpeg":"audio/wav";
            int start=0,end=data.length-1;
            if(range!=null){
                Matcher match=RANGE.matcher(range);
                if(!match.matches()){header(out,416,null,0,"Content-Range: bytes */"+data.length+"\r\n");return;}
                try{
                    long a=Long.parseLong(match.group(1));
                    long b=match.group(2).isEmpty()?end:Long.parseLong(match.group(2));
                    if(a>=data.length||b<a){header(out,416,null,0,"Content-Range: bytes */"+data.length+"\r\n");return;}
                    start=(int)a;end=(int)Math.min(b,end);
                }catch(NumberFormatException e){header(out,416,null,0,"Content-Range: bytes */"+data.length+"\r\n");return;}
                header(out,206,mime,end-start+1,"Content-Range: bytes "+start+"-"+end+"/"+data.length+"\r\nAccept-Ranges: bytes\r\n");
            }else header(out,200,mime,data.length,"Accept-Ranges: bytes\r\n");
            if(body)out.write(data,start,end-start+1);
        }catch(IOException|InterruptedException ignored) {
            // Android closes active HTTP connections during explicit Stop.
        }
    }
    public static void main(String[] args) throws Exception {
        if(args.length!=1)throw new IllegalArgumentException("fixture state dir");
        dir=new File(args[0]);
        if(!dir.isDirectory())throw new IOException("fixture state dir absent");
        // Fixed loopback binding only; no outbound network, no arbitrary content.
        ThreadPoolExecutor pool=new ThreadPoolExecutor(0,8,10,TimeUnit.SECONDS,new SynchronousQueue<>(),r->{Thread t=new Thread(r);t.setDaemon(true);return t;});
        try(ServerSocket server=new ServerSocket(0,8,InetAddress.getByName("127.0.0.1"))){
            server.setSoTimeout(250);
            writeState("counts","");
            writeState("ready",Integer.toString(server.getLocalPort())+"\n");
            long deadline=System.nanoTime()+TimeUnit.MINUTES.toNanos(10);
            while(System.nanoTime()<deadline&&!new File(dir,"stop").exists())try{
                Socket socket=server.accept();
                try{pool.execute(()->serve(socket));}catch(RejectedExecutionException e){socket.close();}
            }catch(SocketTimeoutException timeout){}
        }finally{pool.shutdownNow();writeState("stopped","1\n");}
    }
}
