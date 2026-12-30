package com.shomer.kolh.nativeui;
import com.khl.kiosk.*;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
public final class ProviderTest {
 static int checks;
 static void expect(boolean yes,String label){checks++;if(!yes)throw new AssertionError(label);}
 static Provider.Response parse(String body)throws Exception{
  return Provider.parse(new ByteArrayInputStream(("<soap:Envelope xmlns:soap='http://schemas.xmlsoap.org/soap/envelope/'><soap:Body>"+body+"</soap:Body></soap:Envelope>").getBytes(StandardCharsets.UTF_8)));
 }
 static String folder="<FolderInfo><TreeID>10</TreeID><ParentID>0</ParentID><Path>qa/path</Path><PromptDescEnglish>Example folder</PromptDescEnglish><PromptDesc>בדיקה</PromptDesc><NumberOfLeaves>7</NumberOfLeaves><NumberOfLeavesVideo>3</NumberOfLeavesVideo><TreeEdge>true</TreeEdge><Video>true</Video></FolderInfo>";
 static String file="<Files><FileName>synthetic001.mp3</FileName><Title>Synthetic lecture</Title><RavNameEng>Example Rabbi</RavNameEng><RavNameHeb>רב בדיקה</RavNameHeb><FileLength>90</FileLength><FileLengthVideo>85</FileLengthVideo><Video>true</Video><Audio>true</Audio><HdVideo>true</HdVideo><FileSize>1024</FileSize><FileSizeVideo>2048</FileSizeVideo></Files>";
 public static void main(String[] argv)throws Exception{
  List<String> ops=new ArrayList<>();List<Map<String,String>> params=new ArrayList<>();
  Provider p=new Provider((m,a)->{ops.add(m);params.add(new LinkedHashMap<>(a));
   if(m.equals("GetFolderChildrenList"))throw new IOException("fixture failure");if(m.equals("GetFolderChildrenListByPath")||m.equals("GetFolderRowFromPath"))return parse("<Response>"+folder+"</Response>");
   if(m.equals("GetFilesForPath"))return parse("<GetFilesForPathResult><diffgr:diffgram xmlns:diffgr='urn:test'><NewDataSet>"+file+"</NewDataSet></diffgr:diffgram></GetFilesForPathResult>");
   if(m.startsWith("GetLive"))return parse("<GetLiveVideoListWithAccessCode2Result><string>Synthetic Live;qaVideo1234.mp4;1234</string><string>Open;qaVideo9999.mp4;@@@@@@</string></GetLiveVideoListWithAccessCode2Result>");
   if(m.equals("GetNewLiveAudioList2"))return parse("<Result><string>Replay;qa1234sample.mp3;@@@@@@</string></Result>");
   if(m.equals("SearchRabbi"))return parse("<NewDataSet><SearchRabbi><Folder>qa/path</Folder><FolderDesc>Folder description</FolderDesc><HebrewRavName>רב בדיקה</HebrewRavName><EnglishRavName>Example Rabbi</EnglishRavName><RavCode>1234</RavCode></SearchRabbi></NewDataSet>");
   return parse("<NewDataSet><SearchTopic><Folder>qa/path</Folder><FolderDesc>Folder desc</FolderDesc><EnglishSearchName>Example Rabbi</EnglishSearchName><HebrewSearchName>בדיקה</HebrewSearchName><FileName>synthetic001.mp3</FileName></SearchTopic><SearchTopic><Folder>qa/second</Folder><FolderDesc>Another folder</FolderDesc><EnglishSearchName>Example Rabbi</EnglishSearchName></SearchTopic>"+file+"</NewDataSet>");
  });
  List<FolderData> folders=p.folders(0,"qa",null,true,false);expect(folders.size()==1,"fallback folder");expect(folders.get(0).NumberOfLeaves==7&&folders.get(0).NumberOfLeavesVideo==3,"counts");expect(params.get(1).get("OnlyVideo").equals("1"),"video filter");
  expect(Provider.folderName(folders.get(0),true).equals("בדיקה"),"Hebrew folder");expect(ops.get(1).equals("GetFolderChildrenListByPath"),"fallback operation");
  List<FileData> files=p.files("qa/path","folder");expect(files.size()==1,"files");FileData f=files.get(0);expect(f.Audio&&f.Video&&f.HD,"availability");expect(f.FileLength==90&&f.FileLengthVideo==85&&f.FileSizeVideo==2048,"metadata");
  expect(p.archiveUri(f,true,false,true).endsWith("&FileType=video"),"legacy video download");expect(p.archiveUri(f,true,false,false).endsWith("&FileType=hd"),"legacy video play");expect(!p.archiveUri(f,false,false,false).contains("FileType"),"legacy audio");
  f.HD=false;expect(p.archiveUri(f,true,false,false).endsWith("&FileType=video"),"standard video is not forced HD");f.HD=true;
  expect(Provider.searchTitle("000986","English, folder, Shemos","Shemos").equals("Shemos"),"actual numeric prompt not shown as title");
  List<String> resolved=new ArrayList<>();
  Provider nativeProvider=new Provider((m,a)->parse("<Result><string>Open;43004097;@@@@@@</string><string>Locked;43004098;1234</string></Result>"),route->{resolved.add(route);return "https://www.kolhashiurim.com/qa.mp4";});
  FileData idFile=new FileData();idFile.FileName="42490838";
  expect(nativeProvider.archiveUri(idFile,true,true,false).endsWith("qa.mp4")&&resolved.get(0).contains("FileID=42490838&FileType=video"),"archive native numeric ID resolver");
  expect(nativeProvider.archiveUri(idFile,false,true,true).contains("DownloadByFileID"),"download remains original download route");
  List<Provider.Live> numeric=nativeProvider.live(true,true,false);
  expect(nativeProvider.liveUri(numeric.get(0),"").endsWith("qa.mp4")&&resolved.get(1).contains("FileID=43004097&FileType=video"),"actual modern replay numeric ID resolves provider media");
  boolean replayRejected=false;try{nativeProvider.liveUri(numeric.get(1),"wrong");}catch(IOException e){replayRejected=true;}
  expect(replayRejected&&resolved.size()==2,"locked numeric replay never resolves before access admission");
  String[] types={"TOPIC","RABBI","DAFYOMI","PARASHA","MOADIM","HH"},methods={"SearchTopicShort","SearchRabbi","SearchDafYomi","SearchParashaShort","SearchMoadimShort","SearchHH"};
  for(int i=0;i<types.length;i++){
   List<Provider.Hit> hits=p.search(types[i],"sample","Hebrew|English|Idish|Franch|Spanish|OtherLang",true,true,true,false);
   expect(ops.get(ops.size()-1).equals(methods[i]),"category "+types[i]);
   Map<String,String> a=params.get(params.size()-1);expect(a.get("SearchLanguage").contains("Idish")&&a.get("SearchLanguage").contains("Franch"),"legacy languages");
   if(i==0){expect(new ArrayList<>(a.keySet()).equals(Arrays.asList("TopicName","IncludeFiles","ExactMatch","UseHebrew","SearchLanguage")),"original topic parameter order");expect(a.get("ExactMatch").equals("1")&&a.get("IncludeFiles").equals("1"),"topic options");expect(hits.size()==2&&hits.get(0).file!=null,"file and folder search");}
   if(i==1){expect(new ArrayList<>(a.keySet()).equals(Arrays.asList("RavName","ExactMatch","UseHebrew","SearchLanguage")),"original rabbi parameter order");expect(a.get("RavName").equals("sample"),"rabbi text");expect(hits.get(0).rabbi.equals("Example Rabbi"),"rabbi schema");}
  }
  int requestCount=ops.size();FolderData one=p.findFolder("qa/path","desc"),two=p.findFolder("qa/path","other desc");expect(ops.size()==requestCount+1,"deduplicated folder hydration");
  expect(one!=two&&one.PathDesc.equals("desc")&&two.PathDesc.equals("other desc"),"cached canonical folder has independently owned description");
  FileData decimal=Provider.file(parse("<FilePaths><FileName>123</FileName><Path>456</Path><description>canonical desc</description><FileSizeVideo>1234.000</FileSizeVideo><FileSize>9999999999</FileSize><FileLengthVideo>8.0</FileLengthVideo><Audio>false</Audio><Video>true</Video><Name>Legacy</Name><RavNameHeb></RavNameHeb></FilePaths>").rows.get(0),"");
  expect(decimal.Path.equals("456")&&decimal.PathDesc.equals("canonical desc"),"preserve actual provider file path and description");
  expect(decimal.FileSizeVideo==1234&&decimal.FileLengthVideo==8&&decimal.FileSize==Integer.MAX_VALUE,"parse decimal and bound legacy integer size fields");
  expect(!decimal.Audio&&decimal.Video&&decimal.Name.equals("Legacy"),"honor availability and fallback name");
  Provider duplicate=new Provider((m,a)->parse("<Result><SearchTopic><Folder>qa/a</Folder><FolderDesc>first</FolderDesc><FileName>synthetic001.mp3</FileName></SearchTopic><SearchTopic><Folder>qa/b</Folder><FolderDesc>second</FolderDesc><FileName>synthetic001.mp3</FileName></SearchTopic>"+file+"</Result>"));
  List<Provider.Hit> refs=duplicate.search("TOPIC","x","ALL",false,false,true,false);expect(refs.size()==2&&refs.get(0).file!=refs.get(1).file,"separate underlying file for distinct search references");
  expect(refs.get(0).file.PathDesc.equals("first")&&refs.get(1).file.PathDesc.equals("second"),"no shared description overwrite");
  Provider.Hit unknown=new Provider.Hit();expect(Provider.needsFolderCheck(unknown)&&!Provider.verifiedVideo(unknown),"unverified folder not in video-only");
  unknown.verifiedFolder=one;expect(!Provider.needsFolderCheck(unknown)&&Provider.verifiedVideo(unknown),"hydrated video folder admitted");
  unknown.verifiedFolder.Video=false;expect(!Provider.verifiedVideo(unknown),"hydrated audio-only folder excluded");
  expect(Provider.category("123456","לחיפוש לפי פרשיות השבוע").equals("PARASHA")&&Provider.category("123456","לחיפוש לפי מועדי השנה").equals("MOADIM"),"Hebrew numeric-path category roots");
  expect(Provider.categoryLanguages("unknown","ספרדית / פרשה","ALL").equals("Spanish"),"localized category scope preserved");
  expect(Provider.savedCategoryPath("MOADIM","unknown","אידיש / מועדים").equals("Idish|MoadeyShanaDir"),"localized saved category path");
  expect(Provider.dailyArchiveTerm("DAFYOMI").equals("דף היומי")&&Provider.dailyArchiveTerm("HH").equals("חפץ חיים")&&Provider.dailyArchiveTerm("TOPIC").isEmpty(),"related archive fallback terms only for daily feeds");
  List<Provider.Live> live=p.live(true,false,false);expect(live.size()==2,"live selection");expect(live.get(0).locked()&&!live.get(0).accepts("wrong"),"wrong code denied");expect(live.get(1).accepts(""),"unguarded item");
  boolean denied=false;try{p.liveUri(live.get(0),"wrong");}catch(IOException e){denied=true;}expect(denied,"no media URI before code");expect(p.liveUri(live.get(0),"1234").startsWith("rtsp://www.kolhashiurim.com:1935/live/"),"native route after code only");
  expect(p.liveUri(live.get(0),"1234",true).equals("http://www.kolhashiurim.com:1935/live/qaVideo1234.mp4/Playlist.m3u8"),"source-defined HLS route");
  expect(Provider.alternateLiveUri(p.liveUri(live.get(0),"1234",true)).equals(p.liveUri(live.get(0),"1234")),"same provider HLS to RTSP alternative");
  expect(Provider.alternateLiveUri(p.liveUri(live.get(0),"1234")).equals(p.liveUri(live.get(0),"1234",true)),"same provider RTSP to HLS alternative");
  expect(Provider.alternateLiveUri("https://example.com/live/test").isEmpty(),"deny unrelated alternate");
  expect(Provider.unnamedLive("05:04 -")&&!Provider.unnamedLive("05:04 - Example Rabbi"),"time-only live placeholder");
  expect(Provider.category("unknown","To search by Parshas Hashavua").equals("PARASHA"),"owner category label fallback");
  expect(Provider.category("Hebrew|MoadeyShanaDir","other").equals("MOADIM"),"original category path fallback");
  expect(Provider.savedCategoryPath("PARASHA","unknown","Hebrew / section").equals("Hebrew|ParashatHashavuaDir"),"exact known local language category");
  expect(Provider.savedCategoryPath("MOADIM","unknown","unknown").isEmpty(),"no invented language scope");
  boolean deniedHls=false;try{p.liveUri(live.get(0),"wrong",true);}catch(IOException e){deniedHls=true;}expect(deniedHls,"HLS cannot bypass code");
  Provider.Live replay=p.live(false,true,true).get(0);expect(p.liveUri(replay,"").endsWith("1234/qa1234sample.mp3"),"archived audio route and ID");
  expect(params.get(params.size()-1).get("Hozrim").equals("1"),"replay mode");expect(params.get(params.size()-1).get("English").equals("0"),"Hebrew live titles");
  Provider.Live audioNow=p.live(false,false,false).get(0);
  expect(ops.get(ops.size()-1).equals("GetNewLiveAudioList2")&&params.get(params.size()-1).get("Hozrim").equals("0"),"current live audio method and mode");
  expect(p.liveUri(audioNow,"").equals("rtsp://www.kolhashiurim.com:1935/LiveAudio/qa1234sample.mp4")&&p.liveUri(audioNow,"",true).equals("http://www.kolhashiurim.com:1935/LiveAudio/qa1234sample.mp4/Playlist.m3u8"),"retain both current live audio transports");
  expect(!Provider.METHODS.contains("GetLiveAudioList2"),"retired legacy source removed from allowed operations");
  for(String url:Arrays.asList("http://example.com/a","file:///tmp/a","javascript:foo","http://api.kolhalashon.com@evil.test/a","https://api.kolhalashon.com:9999/a"))expect(!Provider.trusted(url),"deny unrelated route");
  expect(Provider.xml("<&\"'").equals("&lt;&amp;&quot;&apos;"),"escape search input");boolean fault=false;try{parse("<soap:Fault><faultstring>server unavailable</faultstring></soap:Fault>");}catch(IOException x){fault=true;}expect(fault,"SOAP fault distinct from empty");
  expect(parse("<Response/>").rows.isEmpty(),"empty results");
  expect(parse("<Files><FileName>qa&amp;safe.mp3</FileName></Files>").rows.get(0).get("FileName").equals("qa&safe.mp3"),"entity decoding");
  boolean dtd=false;try{Provider.parse(new ByteArrayInputStream("<!DOCTYPE x [<!ENTITY e SYSTEM 'file:///not-read'>]><x><FileName>&e;</FileName></x>".getBytes(StandardCharsets.UTF_8)));}catch(Exception rejected){dtd=true;}expect(dtd,"DTD rejected before entity access");
  Diagnostics.route(false,"https://www.kolhashiurim.com:1935/LiveAudio/~khl9999?secret=private-token",true);
  Diagnostics.route(true,"https://private-user.invalid/private-path?secret=hidden",false);
  Diagnostics.stage(false,"prepare callback","io","MediaPlayer 1/-1004",Diagnostics.now());
  Diagnostics.stage(true,"private-stage","private-reason","raw exception private-token",Diagnostics.now());
  Diagnostics.metadata("GetNewLiveAudioList2",false,403,-1,Diagnostics.now(),"http-error");
  expect(HostedRoute.url(audioNow,"").equals(HostedRoute.PAGE+"?FileID=qa1234sample.mp3&Position=0&Live=true"),"original audio hosted route");
  expect(HostedRoute.initial(HostedRoute.PAGE+"?FileID=~khl1234&Position=0&FileType=Video&Live=true",true),"original video hosted route");
  expect(!HostedRoute.initial(HostedRoute.PAGE+"?FileID=~khl1234&Position=0&Live=true&extra=secret",false),"reject injected hosted query");
  expect(!HostedRoute.providerPage("http://api.kolhalashon.com.evil.test/x")&&!HostedRoute.providerPage("http://api.kolhalashon.com@evil.test/x")&&!HostedRoute.providerPage("file:///tmp/x"),"reject unrelated top-level navigation");
  Map<String,String> requestHeaders=new LinkedHashMap<>();requestHeaders.put("Authorization","Bearer private-token");requestHeaders.put("Cookie","secret-cookie");requestHeaders.put("User-Agent","private-device");requestHeaders.put("Range","bytes=0-1024");requestHeaders.put("Accept","video/mp4");requestHeaders.put("X-Private-Secret","private-header");
  Diagnostics.hosted("request","http://www.kolhashiurim.com:1935/live/~khl5555/Playlist.m3u8?token=private-token","GET",false,0,requestHeaders);
  Diagnostics.hosted("http-error","https://api.kolhalashon.com/New/Media/PhoneAppPlayer.aspx?FileID=secret-id","GET",true,403,Collections.singletonMap("Set-Cookie","secret-cookie"));
  Diagnostics.hosted("media-element","https://private-device.invalid/secret-path.mp4?token=secret-query","GET",false,0,null);
  Diagnostics.hosted("request","https://stream-qa-01.kolhashiurim.com/live/secret-id/Playlist.m3u8?token=secret-query","GET",false,0,requestHeaders);
  Diagnostics.hosted("resource-timing","https://edge.qa.kolhalashon.com/live/secret-id/part.ts","GET",false,200,null);
  Diagnostics.hosted("request","https://stream-qa-01.kolhashiurim.com.private-test.invalid/live/secret-id/part.ts","GET",false,0,null);
  String report=Diagnostics.report(30);
  expect(report.contains("Native and hosted diagnostics")&&report.contains("Android API: 30")&&report.contains("HTTP=403"),"combined header and status");
  expect(report.contains("host=www.kolhashiurim.com port=1935 path_category=live-audio")&&report.contains("native=MediaPlayer 1/-1004"),"fixed route category and integer callback code");
  expect(report.contains("host=stream-qa-01.kolhashiurim.com")&&report.contains("host=edge.qa.kolhalashon.com"),"exact provider DNS hostnames retained");
  expect(report.contains("provider_endpoint stage=request protocol=https host=stream-qa-01.kolhashiurim.com port=default media=m3u8"),"exact provider endpoint summary");
  expect(!report.contains("private-test.invalid")&&!report.contains("secret-id")&&!report.contains("secret-query"),"unrelated domain and path/query remain redacted");
  expect(report.contains("path_category=m3u8")&&report.contains("host=www.kolhashiurim.com")&&report.contains("path_category=phone-app-player")&&report.contains("status=403"),"hosted route category and observed error status");
  expect(report.contains("authorization")&&report.contains("cookie")&&report.contains("range=bytes=0-1024")&&report.contains("accept=video"),"safe request header metadata");
  expect(!report.contains("secret-cookie")&&!report.contains("private-device")&&!report.contains("secret-id")&&!report.contains("secret-path")&&!report.contains("secret-query")&&!report.contains("~khl5555")&&!report.contains("X-Private-Secret")&&!report.contains("private-header"),"hosted report excludes URL identifiers and private header values");
  expect(!report.contains("~khl9999")&&!report.contains("private-token")&&!report.contains("private-user.invalid")&&!report.contains("private-path")&&!report.contains("private-stage")&&!report.contains("private-reason"),"private inputs never exported");
  for(int j=0;j<300;j++)Diagnostics.list(false,false,10,10,true);
  String bounded=Diagnostics.report(30);
  expect(bounded.length()<65536&&bounded.split("list format=", -1).length==193&&!bounded.contains("HTTP=403"),"bounded ring evicts old session events");
  System.out.println("PASS "+checks+" synthetic provider contract checks (no network or playback)");
 }
}
