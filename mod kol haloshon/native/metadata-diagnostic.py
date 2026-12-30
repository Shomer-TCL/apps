#!/usr/bin/env python3
"""Metadata-only probes of exact original serializer, response counts only.
No media, redirects, content saving, access code extraction or challenge bypass.
"""
import json,sys,urllib.request as u,urllib.error,xml.etree.ElementTree as ET
import concurrent.futures, re
from pathlib import Path
from xml.sax.saxutils import escape
class NoRedirect(u.HTTPRedirectHandler):
    def redirect_request(self,*a,**kw):return None
opener=u.build_opener(NoRedirect)
directory=Path(sys.argv[1]);ns="http://kol.kolhl.com/"
route="https://api.kolhalashon.com/WebSrv/iPhoneServices.asmx"
headers={"Content-Type":"text/xml; charset=utf-8","SOAPAction":"","User-Agent":"kSOAP/2.0","Connection":"close"}
def template(name):return (directory/("wire-"+name+".xml")).read_bytes()
def query(method,label,body,timeout=25,charset=True):
    result={"operation":method,"probe":label};root=None
    try:
        with opener.open(u.Request(route,data=body,headers=dict(headers,SOAPAction=ns+method,**{"Content-Type":"text/xml; charset=utf-8" if charset else "text/xml"})),timeout=timeout) as response:
            result["status"]=response.status;result["content_type"]=response.headers.get("Content-Type","").split(";")[0]
            if "xml" in result["content_type"].lower():
                data=response.read(8*1024*1024+1)
                result["response_exceeds_limit"]=len(data)>8*1024*1024
                if not result["response_exceeds_limit"] and b"<!DOCTYPE" not in data.upper():
                    root=ET.fromstring(data);counts={};named=unnamed=0
                    for node in root.iter():
                        tag=node.tag.split("}")[-1]
                        if tag in ("Fault","TreeID","SearchTopic","SearchRabbi","FileName","string"):counts[tag]=counts.get(tag,0)+1
                        if tag=="string" and node.text and ";" in node.text:
                            # Inspect only title (before first semicolon), never access code or identifier fields.
                            title=node.text.partition(";")[0].strip()
                            if not title or re.fullmatch(r"[0-9]{1,2}:[0-9]{2}\s*[-–—]?\s*",title):unnamed+=1
                            else:named+=1
                    result["tag_counts"]=counts
                    if method.startswith("Search"):
                        result["usable_search_rows"]=sum(1 for n in root.iter() if n.tag.split("}")[-1] in ("SearchTopic","SearchRabbi","FilePaths") and any(c.tag.split("}")[-1] in ("Folder","FileName") and (c.text or "").strip() for c in n))
                    if method.startswith("GetLive") or method=="GetNewLiveAudioList2":result.update(named=named,unnamed=unnamed)
    except urllib.error.HTTPError as e:
        result.update(status=e.code,content_type=e.headers.get("Content-Type","").split(";")[0],challenge=e.headers.get("cf-mitigated")=="challenge");e.close()
    except Exception as e:result["error_type"]=type(e).__name__
    print(json.dumps(result,sort_keys=True),flush=True);return root
def folders(root):
    if root is None:return []
    out=[]
    for node in root.iter():
        values={c.tag.split("}")[-1].lower():(c.text or "").strip() for c in list(node) if not list(c)}
        if "treeid" in values and "path" in values and values["treeid"].isdigit():out.append(values)
    return out
def children(row,label):
    value=escape(row["treeid"]).encode()
    return folders(query("GetFolderChildrenList",label,template("FolderID").replace(b"123456789",value)))
def bypath(row,label):
    return folders(query("GetFolderChildrenListByPath",label,template("FolderPath").replace(b"__SHOMER_QA_PATH__",escape(row["path"]).encode())))
def normalized(s):return re.sub(r"[^a-z]","",s.lower())
def find(rows,predicate):
    matches=[r for r in rows if predicate(normalized(r.get("promptdescenglish","")),r.get("path","").lower())]
    return matches[0] if len(matches)==1 else None
def graph():
    top=folders(query("GetFolderChildrenList","root",template("GetFolderChildrenList")))
    heb=find(top,lambda t,p:p=="hebrew" or t=="hebrew")
    if not heb:print(json.dumps({"probe":"hebrew-root","matched":False}),flush=True);return
    lvl1=children(heb,"hebrew-root")
    tanach=find(lvl1,lambda t,p:"tanach" in t and ("parasha" in t or "parsha" in t))
    if not tanach:print(json.dumps({"probe":"tanach-section","matched":False}),flush=True);return
    lvl2=children(tanach,"tanach-section")
    parasha=find(lvl2,lambda t,p:"shiurim" in t and ("parasha" in t or "parsha" in t))
    if not parasha:print(json.dumps({"probe":"parasha-section","matched":False}),flush=True);return
    lvl3=children(parasha,"parasha-section")
    for label,pred in [("by-parasha",lambda t,p:("search" in t and ("parsha" in t or "parasha" in t)) or p.endswith("parashathashavuadir")),("by-moadim",lambda t,p:("search" in t and "moadim" in t) or p.endswith("moadeyshanadir"))]:
        selected=find(lvl3,pred)
        if selected:children(selected,label+"-id");bypath(selected,label+"-path")
        else:print(json.dumps({"probe":label,"matched":False}),flush=True)
def live(method,mode):
    query(method,mode,template(method+"-"+mode),timeout=45)
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
    tasks=[pool.submit(graph),pool.submit(query,"SearchParasha","direct-search",template("SearchParasha")),pool.submit(query,"SearchTopic","owner-hebrew-topic",template("SearchTopic-Hebrew")),pool.submit(query,"SearchTopic","owner-hebrew-selected-languages",template("SearchTopic-Hebrew-selected")),pool.submit(query,"SearchTopic","daily-daf-archive-fallback",template("SearchTopic-DafArchive")),pool.submit(query,"SearchTopic","daily-hh-archive-fallback",template("SearchTopic-HHArchive")),pool.submit(query,"SearchDafYomi","daily-feed",template("SearchDafYomi")),pool.submit(query,"SearchHH","daily-feed",template("SearchHH")),pool.submit(query,"SearchMoadim","seasonal",template("SearchMoadim")),pool.submit(query,"SearchParashaShort","short-seasonal",template("SearchParashaShort")),pool.submit(query,"SearchMoadimShort","short-seasonal",template("SearchMoadimShort")),pool.submit(query,"SearchRabbi","owner-hebrew-rabbi",template("SearchRabbi-Hebrew")),pool.submit(live,"GetLiveVideoListWithAccessCode2","archive"),pool.submit(live,"GetLiveVideoListWithAccessCode2","now"),pool.submit(live,"GetNewLiveAudioList2","archive"),pool.submit(live,"GetNewLiveAudioList2","now"),pool.submit(live,"GetLiveAudioList2","now")]
    for t in tasks:
        try:t.result()
        except Exception as e:print(json.dumps({"diagnostic_error":type(e).__name__}),flush=True)
