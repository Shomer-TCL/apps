package com.shomer.kolh.nativeui;
import android.util.Xml;
import com.khl.kiosk.*;
import org.xmlpull.v1.XmlPullParser;
import java.io.*;
import java.net.*;
import java.nio.charset.Charset;
import java.util.*;

final class Provider {
    static final String API="http://api.kolhalashon.com/";
    static final String SOAP=API+"WebSrv/iPhoneServices.asmx";
    static final String SOAP_PATH="/WebSrv/iPhoneServices.asmx";
    static final String NAMESPACE="http://kol.kolhl.com/";
    private static final Charset UTF8=Charset.forName("UTF-8");
    private static final Set<String> HOSTS=new HashSet<>(Arrays.asList("api.kolhalashon.com","www.kolhalashon.com","kolhalashon.com","www.kolhashiurim.com","kolhashiurim.com","mp4.kolhashiurim.com"));
    static class Record {
        final String type; final Map<String,String> data;
        Record(String type,Map<String,String> data){this.type=type;this.data=data;}
        String get(String k){String s=data.get(k.toLowerCase(Locale.ROOT));return s==null||s.equals("anyType{}")?"":s;}
        boolean has(String k){return data.containsKey(k.toLowerCase(Locale.ROOT));}
        boolean yes(String k){return get(k).equalsIgnoreCase("true")||get(k).equals("1");}
        int number(String k){try{java.math.BigDecimal n=new java.math.BigDecimal(get(k));if(n.signum()<0)return 0;return n.min(java.math.BigDecimal.valueOf(Integer.MAX_VALUE)).intValue();}catch(Exception e){return 0;}}
    }
    static class Response {final List<Record> rows=new ArrayList<>();final List<String> live=new ArrayList<>();}
    static class Frame {
        final String name; final Map<String,String> fields=new LinkedHashMap<>();final StringBuilder text=new StringBuilder();
        boolean children;
        Frame(String n){name=n;}
    }
    static Response parse(InputStream input)throws Exception {
        XmlPullParser p=Xml.newPullParser();p.setFeature(XmlPullParser.FEATURE_PROCESS_NAMESPACES,true);
        try{p.setFeature(XmlPullParser.FEATURE_PROCESS_DOCDECL,false);}catch(org.xmlpull.v1.XmlPullParserException unsupported){/* Some parsers already disable DTD. nextToken rejects any declaration. */}p.setInput(input,"UTF-8");
        ArrayDeque<Frame> stack=new ArrayDeque<>();Response r=new Response();
        for(int t=p.getEventType();t!=XmlPullParser.END_DOCUMENT;t=p.nextToken()){
            if(t==XmlPullParser.DOCDECL)throw new IOException("unsupported XML declaration");
            if(t==XmlPullParser.START_TAG){
                if(stack.size()>64)throw new IOException("invalid provider response");
                stack.push(new Frame(p.getName()));
            }else if(t==XmlPullParser.TEXT||t==XmlPullParser.CDSECT||t==XmlPullParser.ENTITY_REF){
                if(p.getText()==null)throw new IOException("unsupported XML entity");if(!stack.isEmpty()){Frame f=stack.peek();if(f.text.length()+p.getText().length()>131072)throw new IOException("provider field too large"); f.text.append(p.getText());}
            }else if(t==XmlPullParser.END_TAG){
                Frame f=stack.pop();String s=f.text.toString().trim();String n=f.name.toLowerCase(Locale.ROOT);
                if(n.equals("fault"))throw new IOException("provider service returned an error");
                if(!f.children){
                    if(!stack.isEmpty()){Frame parent=stack.peek();parent.fields.put(n,s);}
                    if(n.equals("string")&&s.contains(";")&&s.split(";",-1).length>=2)r.live.add(s);
                }else{
                    if(!f.fields.isEmpty()){
                        Record record=new Record(f.name,f.fields);
                        if(record.has("TreeID")||record.has("FileName")||record.has("Folder"))r.rows.add(record);
                    }
                }
                if(!stack.isEmpty())stack.peek().children=true;
                if(r.rows.size()>250000||r.live.size()>25000)throw new IOException("provider response exceeds safe limit");
            }
        }
        return r;
    }
    static String xml(String s){return (s==null?"":s).replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&apos;");}
    static String encode(String s) throws IOException {return URLEncoder.encode(s==null?"":s,"UTF-8");}
    static Map<String,String> args(String...kv){Map<String,String> m=new LinkedHashMap<>();for(int i=0;i<kv.length;i+=2)m.put(kv[i],kv[i+1]);return m;}
    static InputStream bounded(InputStream input,long max) {
        return new FilterInputStream(input){ long readCount;void add(int n)throws IOException{if(n>0&&(readCount+=n)>max)throw new IOException("provider response exceeds safe limit");}
            public int read()throws IOException{int b=super.read();if(b!=-1)add(1);return b;}
            public int read(byte[] buff,int off,int len)throws IOException{int n=super.read(buff,off,len);add(n);return n;}};
    }
    static boolean trusted(String value) {
        if(LiveHls.allowed(value))return true;
        try{URI u=new URI(value);String host=u.getHost(),scheme=u.getScheme();
            return host!=null && u.getUserInfo()==null && scheme!=null && HOSTS.contains(host.toLowerCase(Locale.ROOT)) &&
                    (scheme.equalsIgnoreCase("https")||scheme.equalsIgnoreCase("http")||scheme.equalsIgnoreCase("rtsp")) &&
                    (u.getPort()==-1||u.getPort()==80||u.getPort()==443||u.getPort()==1935);
        }catch(Exception x){return false;}
    }
    static HttpURLConnection connection(String address)throws Exception {
        if(!trusted(address)||address.toLowerCase(Locale.ROOT).startsWith("rtsp:"))throw new IOException("unrecognized provider route");
        HttpURLConnection c=(HttpURLConnection)new URL(address).openConnection();
        c.setConnectTimeout(10000);c.setReadTimeout(15000);c.setInstanceFollowRedirects(false);return c;
    }
    // Fixed operation set, no external URL/address entry point.
    static final Set<String> METHODS=new HashSet<>(Arrays.asList("GetFolderChildrenList","GetFolderChildrenListByPath","GetFilesForPath","GetFolderRowFromPath","SearchTopic","SearchTopicShort","SearchRabbi","SearchDafYomi","SearchParasha","SearchParashaShort","SearchMoadim","SearchMoadimShort","SearchHH","GetLiveVideoListWithAccessCode2","GetNewLiveAudioList2"));
    interface Transport { Response call(String method,Map<String,String> args)throws Exception; }
    interface Resolver { String resolve(String route)throws Exception; }
    private final Transport transport;private final Resolver resolver;
    Provider(){this(null,Provider::textGet);}
    Provider(Transport transport){this(transport,Provider::textGet);}
    Provider(Transport transport,Resolver resolver){this.transport=transport;this.resolver=resolver;}
    Response soap(String method,Map<String,String> args)throws Exception{
        if(transport!=null){if(!METHODS.contains(method))throw new IOException("unsupported operation");return transport.call(method,args);}
        if(!METHODS.contains(method))throw new IOException("unsupported operation");
        byte[] bytes=wireBody(method,args);
        String route="https://api.kolhalashon.com"+SOAP_PATH;
        for(int redirects=0;redirects<2;redirects++){
        HttpURLConnection c=connection(route);
        if(method.startsWith("GetLive")||method.equals("GetNewLiveAudioList2"))c.setReadTimeout(45000);
        try{
            c.setRequestMethod("POST");c.setDoOutput(true);c.setRequestProperty("Content-Type","text/xml; charset=utf-8"); // ASP.NET otherwise misdecodes raw Hebrew UTF-8 despite returning HTTP 200.
            c.setRequestProperty("SOAPAction",NAMESPACE+method);c.setRequestProperty("User-Agent","kSOAP/2.0");c.setRequestProperty("Connection","close");c.setFixedLengthStreamingMode(bytes.length);
            try(OutputStream out=c.getOutputStream()){out.write(bytes);}
            int status=c.getResponseCode();
            if(status>=300&&status<400&&redirects==0){
                String location=c.getHeaderField("Location");
                if(location!=null){
                    URL next=new URL(new URL(route),location);
                    if(next.getProtocol().equals("https")&&next.getHost().equalsIgnoreCase("api.kolhalashon.com")&&next.getPath().equals(SOAP_PATH)&&next.getQuery()==null){route=next.toString();continue;}
                }
            }
            if(status!=200)throw new IOException("Provider HTTP "+status);
            String content=c.getContentType();if(content!=null&&content.toLowerCase(Locale.ROOT).contains("text/html"))throw new IOException("Provider returned an error page");
            try(InputStream input=bounded(c.getInputStream(),(method.startsWith("GetLive")||method.equals("GetNewLiveAudioList2"))?32L*1024*1024:16L*1024*1024)){return parse(input);}
        }finally{c.disconnect();}}
        throw new IOException("Provider redirect unavailable");
    }
    // Use the exact original APK's bundled kSOAP encoder (not its unbounded network transport).
    // This retains the original .NET serialization, XML namespace/type behavior and ordering
    // while the native transport still enforces endpoint identity, bounded reads, and HTTP errors.
    static byte[] wireBody(String method,Map<String,String> args)throws Exception{
        if(!METHODS.contains(method))throw new IOException("unsupported operation");
        Class<?> object=Class.forName("org.ksoap2.serialization.SoapObject");
        Object request=object.getConstructor(String.class,String.class).newInstance(NAMESPACE,method);
        java.lang.reflect.Method add=object.getMethod("addProperty",String.class,Object.class);
        for(Map.Entry<String,String> a:args.entrySet())add.invoke(request,a.getKey(),a.getValue());
        Class<?> envelope=Class.forName("org.ksoap2.serialization.SoapSerializationEnvelope");
        Object env=envelope.getConstructor(int.class).newInstance(110);
        envelope.getMethod("setOutputSoapObject",Object.class).invoke(env,request);
        envelope.getField("bodyOut").set(env,request);envelope.getField("dotNet").setBoolean(env,true);
        ByteArrayOutputStream out=new ByteArrayOutputStream();
        org.xmlpull.v1.XmlSerializer serializer=Xml.newSerializer();serializer.setOutput(out,"UTF-8");
        envelope.getMethod("write",org.xmlpull.v1.XmlSerializer.class).invoke(env,serializer);
        serializer.flush();out.write(13);out.write(10);return out.toByteArray();
    }
    static FileData file(Record r,String path){
        FileData d=new FileData();d.FileName=r.get("FileName");d.Title=r.get("Title");d.Name=first(r.get("RavNameHeb"),r.get("Name"));
        d.Name_English=first(r.get("RavNameEng"),r.get("Name_English"));d.RavID=r.get("RavID");
        d.FileLength=r.number("FileLength");d.FileLengthVideo=r.number("FileLengthVideo");d.FileSize=r.number("FileSize");d.FileSizeVideo=r.number("FileSizeVideo");
        d.Order=r.number("Order");d.TreeID=r.number("TreeID");d.Position=r.number("Position");d.Video=r.yes("Video");d.Audio=!r.has("Audio")||r.yes("Audio");d.HD=r.yes("HdVideo");d.Marker=r.yes("Marker");d.HasContent=r.yes("HasContent");d.IsLink=r.yes("IsLink");d.Path=r.get("Path");d.PathDesc=first(path,r.get("description"),r.get("description_heb"));return d;
    }
    static FolderData folder(Record r,String parent){
        FolderData d=new FolderData();d.TreeID=r.number("TreeID");d.ParentID=r.number("ParentID");d.Order=r.number("Order");d.NumberOfLeaves=r.number("NumberOfLeaves");d.NumberOfLeavesVideo=r.number("NumberOfLeavesVideo");d.Path=r.get("Path");d.Prompt=r.get("Prompt");d.PromptDesc=r.get("PromptDesc");d.PromptDescEnglish=r.get("PromptDescEnglish");d.Video=r.yes("Video");d.Audio=!r.has("Audio")||r.yes("Audio");d.TreeEdge=r.yes("TreeEdge");d.IsLink=r.yes("IsLink");d.PathDesc=parent;return d;
    }
    static String first(String...values){for(String v:values)if(v!=null&&!v.isEmpty())return v;return "";}
    static String folderName(FolderData d,boolean he){return he?first(d.PromptDesc,d.PromptDescEnglish,d.Prompt):first(d.PromptDescEnglish,d.PromptDesc,d.Prompt);}
    static String name(FileData d,boolean he){return he?first(d.Name,d.Name_English,"Kol Halashon"):first(d.Name_English,d.Name,"Kol Halashon");}
    static String appendPath(String a,String b){return a==null||a.isEmpty()?b:a+" / "+b;}
    static String category(String path,String title){
        String p=path==null?"":path.toLowerCase(Locale.ROOT),t=title==null?"":title.toLowerCase(Locale.ROOT);
        if(p.endsWith("parashathashavuadir")||t.equals("to search by parshas hashavua")||t.equals("search according to parsha")||t.equals("לחיפוש לפי פרשיות השבוע")||t.equals("לחיפוש לפי פרשת השבוע"))return "PARASHA";
        if(p.endsWith("moadeyshanadir")||t.equals("search by moadim")||t.equals("לחיפוש לפי מועדי השנה"))return "MOADIM";
        return "";
    }
    static String categoryLanguages(String path,String desc,String fallback){
        String scope=first(path,desc),initial=scope.split("[|/]",2)[0].trim();
        String[][] labels={{"Hebrew","עברית"},{"English","אנגלית"},{"Idish","Yiddish","אידיש","יידיש"},{"Franch","French","צרפתית"},{"Spanish","ספרדית"},{"OtherLang","Other","אחרות","שפות אחרות"}};
        for(String[] labelsForLanguage:labels)for(String label:labelsForLanguage)if(initial.equalsIgnoreCase(label)||desc!=null&&desc.toLowerCase(Locale.ROOT).startsWith(label.toLowerCase(Locale.ROOT)+" /"))return labelsForLanguage[0];
        return fallback;
    }
    static String savedCategoryPath(String category,String path,String desc){
        String language=categoryLanguages(path,desc,"");return language.isEmpty()?"":language+"|"+(category.equals("PARASHA")?"ParashatHashavuaDir":"MoadeyShanaDir");
    }
    List<FolderData> folders(int id,String path,String parent,boolean video,boolean he)throws Exception{
        Response r;try{r=soap("GetFolderChildrenList",args("ParentID",String.valueOf(id),"OnlyVideo",video?"1":"0"));}catch(Exception e){if(path==null||path.isEmpty())throw e;r=new Response();}
        if(r.rows.isEmpty()&&path!=null&&!path.isEmpty())r=soap("GetFolderChildrenListByPath",args("ParentPath",path,"OnlyVideo",video?"1":"0"));
        List<FolderData> list=new ArrayList<>();
        for(Record rec:r.rows)if(rec.has("TreeID")&&rec.has("Path")){FolderData d=folder(rec,parent);d.PathDesc=appendPath(parent,folderName(d,he));list.add(d);}
        return list;
    }
    List<FileData> files(String path,String desc)throws Exception{
        List<FileData> list=new ArrayList<>();Set<String> seen=new HashSet<>();for(Record r:soap("GetFilesForPath",args("FilePath",path)).rows)if(!r.get("FileName").isEmpty()&&seen.add(r.get("FileName")))list.add(file(r,desc));return list;
    }
    private final Map<String,FolderData> pathCache=new LinkedHashMap<String,FolderData>(64,0.75f,true){protected boolean removeEldestEntry(Map.Entry<String,FolderData> e){return size()>256;}};
    FolderData findFolder(String path,String desc)throws Exception{
        synchronized(pathCache){FolderData hit=pathCache.get(path);if(hit!=null)return folderWithDescription(hit,desc);}
        Response r=soap("GetFolderRowFromPath",args("FolderPath",path));
        for(Record rec:r.rows)if(rec.has("TreeID")&&rec.has("Path")){FolderData d=folder(rec,"");synchronized(pathCache){pathCache.put(path,d);}return folderWithDescription(d,desc);}
        throw new IOException("folder no longer available");
    }
    private static FolderData folderWithDescription(FolderData src,String desc){
        FolderData d=new FolderData();d.TreeID=src.TreeID;d.ParentID=src.ParentID;d.Order=src.Order;d.NumberOfLeaves=src.NumberOfLeaves;d.NumberOfLeavesVideo=src.NumberOfLeavesVideo;d.Path=src.Path;d.Prompt=src.Prompt;d.PromptDesc=src.PromptDesc;d.PromptDescEnglish=src.PromptDescEnglish;d.Video=src.Video;d.Audio=src.Audio;d.TreeEdge=src.TreeEdge;d.IsLink=src.IsLink;d.PathDesc=desc;return d;
    }
    static class Hit {String title,path,description,rabbi;FileData file;FolderData savedFolder;volatile FolderData verifiedFolder;}
    static boolean verifiedVideo(Hit h){return h.file!=null?h.file.Video:h.savedFolder!=null?Boolean.TRUE.equals(h.savedFolder.Video):h.verifiedFolder!=null&&Boolean.TRUE.equals(h.verifiedFolder.Video);}
    static boolean needsFolderCheck(Hit h){return h.file==null&&h.savedFolder==null&&h.verifiedFolder==null;}
    static String dailyArchiveTerm(String type){return type.equals("DAFYOMI")?"דף היומי":type.equals("HH")?"חפץ חיים":"";}
    List<Hit> search(String type,String text,String languages,boolean shortFiles,boolean exact,boolean include,boolean he)throws Exception{
        String method;
        switch(type){case "TOPIC":method="SearchTopic";break;case "RABBI":method="SearchRabbi";break;case "DAFYOMI":method="SearchDafYomi";break;case "PARASHA":method="SearchParasha";break;case "MOADIM":method="SearchMoadim";break;case "HH":method="SearchHH";break;default:throw new IOException("unknown search");}
        if(shortFiles&&(type.equals("TOPIC")||type.equals("PARASHA")||type.equals("MOADIM")))method+="Short";
        Map<String,String> params=new LinkedHashMap<>();
        if(type.equals("TOPIC")){params.put("TopicName",text);params.put("IncludeFiles",include?"1":"0");params.put("ExactMatch",exact?"1":"0");}
        if(type.equals("RABBI")){params.put("RavName",text);params.put("ExactMatch",exact?"1":"0");}
        params.put("UseHebrew",he?"1":"0");params.put("SearchLanguage",languages);
        Response res=soap(method,params);Map<String,Record> files=new LinkedHashMap<>();List<Hit> hits=new ArrayList<>();Set<String> used=new HashSet<>();
        for(Record r:res.rows)if(!r.type.equalsIgnoreCase("SearchTopic")&&!r.type.equalsIgnoreCase("SearchRabbi")&&!r.get("FileName").isEmpty())files.putIfAbsent(r.get("FileName"),r);
        for(Record r:res.rows)if(r.type.equalsIgnoreCase("SearchTopic")||r.type.equalsIgnoreCase("SearchRabbi")||r.has("Folder")){
            Hit h=new Hit();Record actual=files.get(r.get("FileName"));h.path=r.get("Folder");h.description=r.get("FolderDesc");if(actual!=null)h.file=file(actual,first(he?actual.get("description_heb"):actual.get("description"),h.description));
            h.rabbi=he?first(r.get("HebrewSearchName"),r.get("HebrewRavName"),r.get("EnglishSearchName"),r.get("EnglishRavName"),r.get("PromptName"),r.get("RavCode")):first(r.get("EnglishSearchName"),r.get("EnglishRavName"),r.get("HebrewSearchName"),r.get("HebrewRavName"),r.get("PromptName"),r.get("RavCode"));
            h.title=h.file!=null?first(h.file.Title,h.rabbi):searchTitle(r.get("PromptName"),h.description,h.rabbi);
            if(h.file!=null){h.rabbi=name(h.file,he);used.add(h.file.FileName);}
            if(h.file!=null||!h.path.isEmpty())hits.add(h);
        }
        // Dataset variants may return direct FileInfo rows; don't drop them.
        for(Record record:files.values())if(!used.contains(record.get("FileName"))){FileData f=file(record,first(he?record.get("description_heb"):record.get("description"),record.get("FolderDesc")));Hit h=new Hit();h.file=f;h.title=f.Title;h.rabbi=name(f,he);h.description=f.PathDesc;hits.add(h);}
        return hits;
    }
    static String searchTitle(String prompt,String description,String name){
        if(prompt!=null&&!prompt.matches("[0-9]+")&&!prompt.isEmpty())return prompt;
        if(description!=null&&!description.isEmpty()){String[] parts=description.split(",");String leaf=parts[parts.length-1].trim();if(!leaf.isEmpty()&&!leaf.matches("[0-9]+"))return leaf;}
        return first(name,description,prompt);
    }
    static class Live {String id,title;private String code;boolean video,replay;
        boolean locked(){return code!=null&&!code.isEmpty()&&!code.equals("@@@@@@");}
        boolean accepts(String input){return !locked()||code.equals(input);}
    }
    // A public numeric replay uses the same authorized FileID resolver as the
    // normal archive. Offer the standard FileID route explicitly, never for
    // code-protected or legacy filename replay (which uses a distinct contract).
    static boolean publicNumericVideoReplay(Live x){return x!=null&&x.video&&x.replay&&!x.locked()&&x.id!=null&&x.id.matches("[0-9]{4,64}");}
    List<Live> live(boolean video,boolean replay,boolean he)throws Exception{
        Response res=soap(video?"GetLiveVideoListWithAccessCode2":"GetNewLiveAudioList2",args("Hozrim",replay?"1":"0","English",he?"0":"1"));
        List<Live> out=new ArrayList<>();
        for(String row:res.live){String[] fields=row.split(";",-1);if(fields.length<2||fields[1].isEmpty())continue;Live x=new Live();x.title=fields[0];x.id=fields[1];x.code=fields.length>2?fields[2]:null;x.video=video;x.replay=replay;out.add(x);}
        return out;
    }
    static boolean unnamedLive(String title){return title==null||title.trim().isEmpty()||title.trim().matches("[0-9]{1,2}:[0-9]{2}\\s*[-–—]?\\s*");}
    private static String textGet(String route)throws Exception{
        for(int attempt=0;attempt<2;attempt++){
            HttpURLConnection c=connection(route);
            try{
                // A media URL resolver can take longer for large archives; this is a small text reply, not a media download.
                c.setReadTimeout(60000);
                c.setRequestProperty("Accept","text/plain, text/html;q=0.5");
                int status=c.getResponseCode();
                if(status>=300&&status<400&&attempt==0){
                    String location=c.getHeaderField("Location");
                    if(location!=null){URL old=new URL(route),next=new URL(old,location);
                        if("https".equals(next.getProtocol())&&old.getHost().equalsIgnoreCase(next.getHost())&&old.getPath().equals(next.getPath())&&Objects.equals(old.getQuery(),next.getQuery())){route=next.toString();continue;}
                        // A resolver may legitimately return an authorized provider media redirect.
                        if(trusted(next.toString())&&!old.getPath().equals(next.getPath()))return next.toString();
                    }
                }
                if(status!=200)throw new IOException("Provider HTTP "+status);
                String type=c.getContentType();
                if(type==null||!type.toLowerCase(Locale.ROOT).startsWith("text/"))throw new IOException("media resolver returned a non-text response");
                try(InputStream in=bounded(c.getInputStream(),16384);ByteArrayOutputStream b=new ByteArrayOutputStream()){
                    byte[] buf=new byte[1024];for(int n;(n=in.read(buf))!=-1;)b.write(buf,0,n);
                    return b.toString("UTF-8").trim();
                }
            }finally{c.disconnect();}
        }
        throw new IOException("media resolver unavailable");
    }
    String archiveUri(FileData d,boolean video,boolean preferNative,boolean download)throws Exception{
        if(d.IsLocalFile||d.IsLiveFile||d.FileName==null||d.FileName.isEmpty())throw new IOException("invalid archive record");
        String id=encode(d.FileName);String value;
        if(preferNative&&!download)value=resolveMedia(id,video);
        else value=API+"Downloads/DownloadByFileID.aspx?FileID="+id+(video?(!download&&d.HD?"&FileType=hd":"&FileType=video"):"");
        if(!trusted(value))throw new IOException("provider returned an unsupported media route");return value;
    }
    static String recordedSourceKind(String source){
        if(!trusted(source))return "unknown";
        try{String path=new URI(source).getPath().toLowerCase(Locale.ROOT);
            if(path.endsWith(".mp4"))return "mp4-uri";
            if(path.endsWith(".m3u8"))return "manifest-uri";
            if(path.endsWith("/downloadbyfileid.aspx"))return "download-handler";
            return "other-uri";
        }catch(Exception e){return "unknown";}
    }
    static String standardArchiveVideoUri(String key)throws IOException{
        if(key==null||key.isEmpty()||key.length()>4096)throw new IOException("invalid archive record");
        String uri=API+"Downloads/DownloadByFileID.aspx?FileID="+encode(key)+"&FileType=video";
        if(!trusted(uri))throw new IOException("invalid archive route");return uri;
    }
    // Exact original FileInfo.getMediaUrl routes. "standard" requests the original
    // FileType=video rather than FileType=hd; server resolution remains unknown.
    static final String ARCHIVE_STANDARD="standard",ARCHIVE_NATIVE="resolver",ARCHIVE_HD="hd-compat";
    String archiveVideoUri(String key,boolean hd,String route)throws Exception{
        if(key==null||key.isEmpty()||key.length()>4096)throw new IOException("invalid archive record");
        FileData f=new FileData();f.FileName=key;f.HD=hd;
        if(ARCHIVE_STANDARD.equals(route))return standardArchiveVideoUri(key);
        if(ARCHIVE_NATIVE.equals(route))return archiveUri(f,true,true,false);
        if(ARCHIVE_HD.equals(route)&&hd)return archiveUri(f,true,false,false);
        throw new IOException("unsupported archive video route");
    }
    private String resolveMedia(String escapedId,boolean video)throws Exception{
        String value=resolver.resolve("https://api.kolhalashon.com/iPhone/GetMediaURL.aspx?FileID="+escapedId+"&FileType="+(video?"video":"audio"));
        if(!trusted(value))throw new IOException("provider returned an unsupported media route");return value;
    }
    // Verified current live route from the user's actual hosted audio/video diagnostics.
    // Locked or unfamiliar catalog IDs retain the original provider player.
    String liveUri(Live x,String accessCode)throws Exception{
        if(!x.accepts(accessCode))throw new IOException("invalid access code");
        String id=x.id;if(id==null||id.length()<4||unnamedLive(x.title))throw new IOException("No named live broadcast");
        if(!x.replay){if(x.locked())throw new IOException("protected live selection uses provider player");return LiveHls.master(id,x.video);}
        // Existing replay behavior deliberately unchanged.
        if(id.matches("[0-9]+"))return resolveMedia(encode(id),x.video);
        String rav=id.substring(0,4);
        if(!x.video){int i=0;while(i<id.length()-4&&!Character.isDigit(id.charAt(i)))i++;rav=i+4<id.length()?id.substring(i,i+4):"0000";}
        String uri=x.video?"http://mp4.kolhashiurim.com/live/"+encode(rav)+"/"+encode(id.replace(".mp3",".mp4")):"http://www.kolhashiurim.com/MP3/live/"+encode(rav)+"/"+encode(id);
        if(!trusted(uri))throw new IOException("unrecognized replay route");return uri;
    }
    // Quality preference is conditional on a regular, same-stream master manifest.
    // This is a normal user-initiated request to the confirmed provider HTTPS URL;
    // never fabricate browser headers or follow cross-origin redirects.
    LiveHls.Choice liveVideoChoice(String master,int quality){return liveVideoChoice(master,quality,null);}
    LiveHls.Choice liveVideoChoice(String master,int quality,LiveHls.Compatibility checker){
        if(quality==LiveHls.AUTO||!LiveHls.allowed(master))return LiveHls.Choice.adaptive(master);
        HttpURLConnection c=null;
        try{
            c=connection(master);c.setConnectTimeout(3500);c.setReadTimeout(4000);c.setRequestProperty("Accept","application/vnd.apple.mpegurl, application/x-mpegURL, */*");
            int code=c.getResponseCode();
            if(code==401||code==403)return new LiveHls.Choice(null,"blocked");
            if(code!=200)return LiveHls.Choice.adaptive(master);
            try(InputStream in=bounded(c.getInputStream(),131072);ByteArrayOutputStream out=new ByteArrayOutputStream()){
                byte[] buf=new byte[2048];for(int n;(n=in.read(buf))!=-1;)out.write(buf,0,n);
                return LiveHls.choose(master,out.toString("UTF-8"),quality,checker);
            }
        }catch(Exception ignored){return LiveHls.Choice.adaptive(master);}finally{if(c!=null)c.disconnect();}
    }
}
