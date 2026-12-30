#!/usr/bin/env python3
"""Bounded read-only public SOAP metadata comparison, host only, not playback.
Does not follow redirects, solve challenges, print response content, save response bytes,
or fetch media URLs. No access codes are extracted. Diagnostics are not release gates.
"""
import json,sys,urllib.request as u,urllib.error,xml.etree.ElementTree as ET
from pathlib import Path
class NoRedirect(u.HTTPRedirectHandler):
    def redirect_request(self,*a,**kw):return None
opener=u.build_opener(NoRedirect)
directory=Path(sys.argv[1]);ns="http://kol.kolhl.com/"
route="http://api.kolhalashon.com/WebSrv/iPhoneServices.asmx"
operations={
 "GetFolderChildrenList":[("ParentID","0"),("OnlyVideo","0")],
 "SearchTopic":[("UseHebrew","0"),("SearchLanguage","ALL"),("TopicName","test"),("IncludeFiles","0"),("ExactMatch","0")],
 "SearchParasha":[("UseHebrew","0"),("SearchLanguage","ALL")],
 "GetLiveVideoListWithAccessCode2":[("Hozrim","1"),("English","1")]
}
def old_body(method,args):
    node=ET.Element(method,xmlns=ns)
    for k,v in args:ET.SubElement(node,k).text=v
    return b'<?xml version="1.0" encoding="utf-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/"><soap:Body>'+ET.tostring(node,encoding="utf-8")+b'</soap:Body></soap:Envelope>'
def query(method,mode,body):
    headers={"Content-Type":"text/xml" if mode=="legacy-serializer" else "text/xml; charset=utf-8","SOAPAction":ns+method if mode=="legacy-serializer" else '"'+ns+method+'"'}
    if mode=="legacy-serializer":headers.update({"User-Agent":"kSOAP/2.0","Connection":"close"})
    result={"operation":method,"variant":mode}
    try:
        with opener.open(u.Request(route,data=body,headers=headers),timeout=12) as response:
            result["status"]=response.status
            result["content_type"]=response.headers.get("Content-Type","").split(";")[0]
            if "xml" in result["content_type"].lower():
                data=response.read(4*1024*1024+1)
                result["response_exceeds_limit"]=len(data)>4*1024*1024
                if not result["response_exceeds_limit"]:
                    # Only fixed tag counts and fault presence; never access field values.
                    root=ET.fromstring(data)
                    counts={}
                    for node in root.iter():
                        tag=node.tag.split("}")[-1]
                        if tag in ("Fault","TreeID","SearchTopic","SearchRabbi","FileName","string"):counts[tag]=counts.get(tag,0)+1
                    result["tag_counts"]=counts
    except urllib.error.HTTPError as e:
        result.update(status=e.code,content_type=e.headers.get("Content-Type","").split(";")[0],challenge=e.headers.get("cf-mitigated")=="challenge")
        e.close()
    except Exception as e:result["error_type"]=type(e).__name__
    print(json.dumps(result,sort_keys=True),flush=True)
for method,args in operations.items():
    query(method,"legacy-serializer",(directory/("wire-"+method+".xml")).read_bytes())
    query(method,"previous-native",old_body(method,args))
