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
   if(m.startsWith("GetLive"))return parse("<GetLiveVideoListWithAccessCode2Result><string>Synthetic Live;~khl1234;1234</string><string>Open;~khl9999;@@@@@@</string></GetLiveVideoListWithAccessCode2Result>");
   if(m.equals("GetNewLiveAudioList2"))return parse("1".equals(a.get("Hozrim"))?"<Result><string>Replay;qa1234sample.mp3;@@@@@@</string></Result>":"<Result><string>Open;~khl4321;@@@@@@</string></Result>");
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
  expect(Provider.publicNumericVideoReplay(numeric.get(0))&&!Provider.publicNumericVideoReplay(numeric.get(1)),"alternate standard video route only for unprotected numeric video replay");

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
  boolean denied=false;try{p.liveUri(live.get(0),"wrong");}catch(IOException e){denied=true;}expect(denied,"no media URI before code");
  boolean protectedNative=false;try{p.liveUri(live.get(0),"1234");}catch(IOException e){protectedNative=true;}expect(protectedNative&&HostedRoute.url(live.get(0),"1234").contains("FileID=~khl1234"),"locked live keeps authorized hosted route");
  String master=p.liveUri(live.get(1),"");
  expect(master.equals("https://streaming.kolhalashon.com/live/khl9999/playlist.m3u8"),"physical video mapping exactly strips tilde and preserves case");
  expect(LiveHls.matches(master,"~khl9999",true)&&!LiveHls.matches(master,"~khl9998",true)&&!LiveHls.matches(master,"~khl9999",false),"strict route ownership");
  expect(!LiveHls.allowed("https://streaming.kolhalashon.com.evil.invalid/live/khl9999/playlist.m3u8")&&!LiveHls.allowed("http://streaming.kolhalashon.com/live/khl9999/playlist.m3u8")&&!LiveHls.allowed(master+"?token=secret")&&!LiveHls.allowed("https://streaming.kolhalashon.com:1935/live/khl9999/playlist.m3u8"),"reject unsafe or obsolete live routes");
  expect(!LiveHls.supported("qaVideo1234.mp4")&&!LiveHls.supported("~khl12345"),"unknown alias falls back rather than inventing mapping");
  String variants="#EXTM3U\n#EXT-X-STREAM-INF:BANDWIDTH=350000,RESOLUTION=160x120\nlow.m3u8\n#EXT-X-STREAM-INF:BANDWIDTH=900000,RESOLUTION=480x360\nhigh.m3u8\n";
  expect(LiveHls.choose(master,variants,LiveHls.LOW).uri.endsWith("/low.m3u8"),"prefer lowest independent variant");
  expect(LiveHls.choose(master,variants,LiveHls.HIGH).uri.endsWith("/high.m3u8"),"prefer highest independent variant");
  expect(LiveHls.choose(master,variants,LiveHls.AUTO).uri.equals(master),"automatic preserves master");
  expect(LiveHls.choose(master,variants.replace("high.m3u8","https://evil.invalid/high.m3u8"),LiveHls.LOW).uri.equals(master),"never choose external variant");
  expect(LiveHls.choose(master,variants.replace("high.m3u8","../khl1111/high.m3u8"),LiveHls.LOW).uri.equals(master),"never choose unrelated stream");
  expect(LiveHls.choose(master,variants.replace("BANDWIDTH=350000","BANDWIDTH=350000,AUDIO=\"audio\""),LiveHls.LOW).uri.equals(master),"preserve alternate audio rendition");
  expect(LiveHls.choose(master,"#EXTM3U\n#EXTINF:4.0,\nseg.ts",LiveHls.LOW).uri.equals(master),"media playlist has no selectable quality");
  String rated=variants.replace("RESOLUTION=160x120","CODECS=\"avc1.42E01E,mp4a.40.2\",FRAME-RATE=25.0,RESOLUTION=160x120");
  expect(LiveHls.choose(master,rated,LiveHls.LOW,(codec,w,h,fps)->w==160&&codec.equals("avc1.42E01E,mp4a.40.2")&&fps==25.0?LiveHls.UNSUPPORTED:LiveHls.SUPPORTED).uri.endsWith("/high.m3u8"),"unsupported low rendition skipped; quoted codecs and frame rate parsed");
  expect(LiveHls.choose(master,variants,LiveHls.HIGH,(codec,w,h,fps)->w==480?LiveHls.UNSUPPORTED:LiveHls.SUPPORTED).uri.endsWith("/low.m3u8"),"high preference cannot select known incompatible size");
  expect(LiveHls.choose(master,variants,LiveHls.LOW,(codec,w,h,fps)->LiveHls.UNSUPPORTED).uri==null,"all known incompatible preserves hosted fallback");
  expect(LiveHls.choose(master,variants,LiveHls.LOW,(codec,w,h,fps)->LiveHls.UNKNOWN).uri.endsWith("/low.m3u8"),"unknown capability is not treated as incompatible");
  expect(Provider.standardArchiveVideoUri("example-id").endsWith("FileID=example-id&FileType=video"),"known standard archive route");
  expect(PlaybackPolicy.startupPosition(false,true,false,6106,90000)==0,"Flip 2 reported tiny video resume skips network seek");
  expect(PlaybackPolicy.startupPosition(false,true,false,14999,90000)==0&&PlaybackPolicy.startupPosition(false,true,false,15000,90000)==15000,"bounded remote video resume skip");
  expect(PlaybackPolicy.startupPosition(false,true,false,30000,90000)==30000,"nontrivial remote video resume retained");
  expect(PlaybackPolicy.startupPosition(false,true,true,6106,90000)==6106,"local video exact resume unchanged");
  expect(PlaybackPolicy.startupPosition(false,false,false,6106,90000)==6106,"remote audio exact resume unchanged");
  expect(PlaybackPolicy.startupPosition(false,true,false,85000,90000)==0&&PlaybackPolicy.startupPosition(true,true,false,30000,90000)==0,"near-end and live reset unchanged");
  expect(PlaybackPolicy.resolution(1920,1080).equals("full-hd")&&PlaybackPolicy.resolution(1080,1920).equals("full-hd"),"reported 1080p dimensions identified independent of orientation");
  expect(PlaybackPolicy.resolution(0,0).equals("unknown")&&PlaybackPolicy.resolution(320,240).equals("below-hd"),"diagnostic resolution class not inferred without dimensions");

  expect(Provider.unnamedLive("05:04 -")&&!Provider.unnamedLive("05:04 - Example Rabbi"),"time-only live placeholder");
  expect(Provider.category("unknown","To search by Parshas Hashavua").equals("PARASHA"),"owner category label fallback");
  expect(Provider.category("Hebrew|MoadeyShanaDir","other").equals("MOADIM"),"original category path fallback");
  expect(Provider.savedCategoryPath("PARASHA","unknown","Hebrew / section").equals("Hebrew|ParashatHashavuaDir"),"exact known local language category");
  expect(Provider.savedCategoryPath("MOADIM","unknown","unknown").isEmpty(),"no invented language scope");
  boolean deniedHls=false;try{HostedRoute.url(live.get(0),"wrong");}catch(IOException e){deniedHls=true;}expect(deniedHls,"hosted fallback cannot bypass access code");
  Provider.Live replay=p.live(false,true,true).get(0);expect(p.liveUri(replay,"").endsWith("1234/qa1234sample.mp3"),"archived audio route and ID");
  expect(params.get(params.size()-1).get("Hozrim").equals("1"),"replay mode");expect(params.get(params.size()-1).get("English").equals("0"),"Hebrew live titles");
  Provider.Live audioNow=p.live(false,false,false).get(0);
  expect(ops.get(ops.size()-1).equals("GetNewLiveAudioList2")&&params.get(params.size()-1).get("Hozrim").equals("0"),"current live audio method and mode");
  expect(p.liveUri(audioNow,"").equals("https://streaming.kolhalashon.com/LiveAudio/khl4321/playlist.m3u8"),"physical audio mapping exact case");
  expect(!Provider.METHODS.contains("GetLiveAudioList2"),"retired legacy source removed from allowed operations");
  for(String url:Arrays.asList("http://example.com/a","file:///tmp/a","javascript:foo","http://api.kolhalashon.com@evil.test/a","https://api.kolhalashon.com:9999/a"))expect(!Provider.trusted(url),"deny unrelated route");
  expect(Provider.xml("<&\"'").equals("&lt;&amp;&quot;&apos;"),"escape search input");boolean fault=false;try{parse("<soap:Fault><faultstring>server unavailable</faultstring></soap:Fault>");}catch(IOException x){fault=true;}expect(fault,"SOAP fault distinct from empty");
  expect(parse("<Response/>").rows.isEmpty(),"empty results");
  expect(parse("<Files><FileName>qa&amp;safe.mp3</FileName></Files>").rows.get(0).get("FileName").equals("qa&safe.mp3"),"entity decoding");
  boolean dtd=false;try{Provider.parse(new ByteArrayInputStream("<!DOCTYPE x [<!ENTITY e SYSTEM 'file:///not-read'>]><x><FileName>&e;</FileName></x>".getBytes(StandardCharsets.UTF_8)));}catch(Exception rejected){dtd=true;}expect(dtd,"DTD rejected before entity access");
  String hostedReplay=HostedRoute.recorded("12345678",23000,true),hostedArchive=HostedRoute.recorded("12345678",23000,false);
  expect(hostedReplay.equals("http://api.kolhalashon.com/New/Media/PhoneAppPlayer.aspx?FileID=12345678&Position=23000&FileType=Video&Live=true&LiveArchive=True"),"exact original replay hosted flags and millisecond position");
  expect(hostedArchive.equals("http://api.kolhalashon.com/New/Media/PhoneAppPlayer.aspx?FileID=12345678&Position=23000&FileType=Video"),"exact ordinary archive hosted route without live flags");
  expect(HostedRoute.initial(hostedReplay,true,"replay")&&HostedRoute.initial(hostedArchive,true,"archive"),"recorded hosted route exact allowlist");
  expect(!HostedRoute.initial(hostedReplay,true,"archive")&&!HostedRoute.initial(hostedArchive,true,"replay")&&!HostedRoute.initial(hostedReplay,true),"never confuse actual live, archive, replay modes");
  expect(!HostedRoute.initial(hostedReplay+"&AccessCode=1234",true,"replay")&&!HostedRoute.initial(hostedReplay.replace("api.kolhalashon.com","evil.invalid"),true,"replay"),"reject additional parameters and non-provider host");
  boolean badHostedId=false;try{HostedRoute.recorded("1234file.mp4",0,true);}catch(IOException e){badHostedId=true;}expect(badHostedId,"no hosted route for legacy or otherwise ineligible replay");
  boolean badHostedPosition=false;try{HostedRoute.recorded("12345678",-1,false);}catch(IOException e){badHostedPosition=true;}expect(badHostedPosition&&!HostedRoute.initial(hostedReplay.replace("23000","2147483648"),true,"replay"),"recorded hosted timestamp validated");
  QualityPolicy.Limit flip=QualityPolicy.limit(720,30);
  expect(QualityPolicy.flip2("TCL","4058G","keka","keka")&&QualityPolicy.flip2("TCL","T408DL","x","y")&&!QualityPolicy.flip2("Other","Phone","demo","demo"),"verified Flip2 identifiers");
  expect(QualityPolicy.dimensions(1280,720,30,flip)==QualityPolicy.OK,"720p30 admitted");
  expect(QualityPolicy.dimensions(1920,1080,30,flip)==QualityPolicy.DEVICE,"1080p rejected");
  expect(QualityPolicy.dimensions(720,1280,30,flip)==QualityPolicy.OK,"rotated 720p orientation independent");
  expect(QualityPolicy.dimensions(1280,720,60,flip)==QualityPolicy.DEVICE,"60fps exceeds Flip2 measured performance limit");
  expect(QualityPolicy.dimensions(0,0,0,flip)==QualityPolicy.UNKNOWN,"unknown dimensions are not falsely rejected");
  expect(QualityPolicy.softwareName("OMX.google.h264.decoder")&&QualityPolicy.softwareName("c2.android.avc.decoder")&&!QualityPolicy.softwareName("OMX.MTK.VIDEO.DECODER.AVC"),"software-only decoder classification");
  String deviceVariants="#EXTM3U\n#EXT-X-STREAM-INF:BANDWIDTH=400000,RESOLUTION=640x360\nlow.m3u8\n#EXT-X-STREAM-INF:BANDWIDTH=900000,RESOLUTION=1280x720,FRAME-RATE=30\nmid.m3u8\n#EXT-X-STREAM-INF:BANDWIDTH=1500000,RESOLUTION=1920x1080\nhigh.m3u8\n";
  LiveHls.Compatibility onDevice=(codec,w,h,fps)->QualityPolicy.dimensions(w,h,fps,flip)==QualityPolicy.OK?LiveHls.SUPPORTED:QualityPolicy.dimensions(w,h,fps,flip)==QualityPolicy.UNKNOWN?LiveHls.UNKNOWN:LiveHls.UNSUPPORTED;
  expect(LiveHls.choose(master,deviceVariants,LiveHls.AUTO,onDevice).uri.endsWith("/mid.m3u8"),"automatic picks highest actual compatible rendition");
  expect(LiveHls.choose(master,deviceVariants.replace("640x360","1920x1080").replace("1280x720","1920x1080"),LiveHls.AUTO,onDevice).uri==null,"no compatible actual rendition means no playback");
  expect(LiveHls.choose(master,"#EXTM3U\n#EXT-X-STREAM-INF:BANDWIDTH=500000\nunknown.m3u8\n",LiveHls.AUTO,onDevice).uri.equals(master),"unknown manifest dimensions remain adaptive until media metadata");
  expect(LiveHls.choose(master,deviceVariants.replace("BANDWIDTH=400000","BANDWIDTH=400000,AUDIO=\"audio\""),LiveHls.AUTO,onDevice).uri==null,"cannot safely strip alternate audio to evade known incompatible rendition");
  System.out.println("PASS "+checks+" synthetic provider contract checks (no network or playback)");
 }
}
