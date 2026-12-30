#!/usr/bin/env python3
"""Offline, deterministic native overlay for the exact owner-authorized Shomer 2.53.
Keep the original compiled resources, primary DEX, catalog, ZIP payload, package, and
legacy serialization classes intact. Only the binary manifest and native classes2.dex change.
"""
import argparse,copy,hashlib,struct,zipfile,sys,subprocess,tempfile
from pathlib import Path
BASE_SHA="1a95cf2a48667d5a1c4e39b61fa41ffabe84362d027d380a3ce4d2f426b1b3fd"
PREFIX="com.shomer.kolh.nativeui."
OLD="com.shomer.kolh"
DEBUG=OLD+".debug"
LABEL="Kol Haloshon.debug"
sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
import rename_package as rename
def require(x,message):
    if not x: raise ValueError(message)
def u16(data,p): return struct.unpack_from("<H",data,p)[0]
def u32(data,p): return struct.unpack_from("<I",data,p)[0]
def p32(data,p,n): struct.pack_into("<I",data,p,n)
def chunks(data,start,end):
    while start<end:
        k,h,n=struct.unpack_from("<HHI",data,start)
        require(8<=h<=n and start+n<=end,"bad AXML chunk")
        yield bytes(data[start:start+n]);start+=n
    require(start==end,"bad AXML length")
def parse_pool(chunk):
    n,styles,flags,start,sty=struct.unpack_from("<5I",chunk,8)
    require(u16(chunk,2)==28 and styles==0 and flags==0 and sty==0,"unexpected manifest string pool")
    result=[]
    for i in range(n):
        p=start+u32(chunk,28+i*4);length=u16(chunk,p)
        require(p+2+length*2+2<=len(chunk) and length<32768,"invalid UTF16 string")
        result.append(chunk[p+2:p+2+length*2].decode("utf-16le"))
    return result
def make_pool(strings):
    buf=bytearray();offsets=[]
    for s in strings:
        raw=s.encode("utf-16le");require(len(raw)//2<32768,"string too long")
        offsets.append(len(buf));buf.extend(struct.pack("<H",len(raw)//2)+raw+b"\0\0")
    buf.extend(b"\0"*(-len(buf)%4));start=28+4*len(offsets)
    return struct.pack("<HHI5I",1,28,start+len(buf),len(offsets),0,0,start,0)+struct.pack("<"+"I"*len(offsets),*offsets)+buf
def attributes(chunk):
    start,size,num=struct.unpack_from("<HHH",chunk,24)
    require(start==20 and size==20 and 36+20*num==len(chunk),"unexpected attribute structure")
    return [bytearray(chunk[36+i*20:56+i*20]) for i in range(num)]
def setvalue(a,data,type_=None,raw=None):
    p32(a,16,data)
    if type_ is not None:a[15]=type_
    if raw is not None:p32(a,8,raw)
    return a
def setattrs(chunk,attrs):
    c=bytearray(chunk[:36])+b"".join(attrs);p32(c,4,len(c));struct.pack_into("<H",c,28,len(attrs));return bytes(c)
def patch_manifest(raw):
    require(u16(raw,0)==3 and u16(raw,2)==8 and u32(raw,4)==len(raw),"unexpected manifest")
    entries=list(chunks(raw,8,len(raw)));require(u16(entries[0],0)==1,"missing pool")
    original=parse_pool(entries[0]);pool=list(original);names=["2.53","com.khl.kiosk.MainMenu","com.khl.kiosk.KhlMediaPlayer","com.khl.kiosk.BackgroundMusic"]
    replaces=["2.65",PREFIX+"HomeActivity",PREFIX+"PlayerActivity",PREFIX+"PlaybackService"]
    for a,b in zip(names,replaces):
        require(pool.count(a)==1,"unexpected old string "+a);pool[pool.index(a)]=b
    require(pool.count(OLD)==1,"missing original package")
    pool[pool.index(OLD)]=DEBUG
    label=len(pool);pool.append(LABEL)
    fore=len(pool);pool.append("android.permission.FOREGROUND_SERVICE")
    hosted=len(pool);pool.append(PREFIX+"HostedPlayerActivity")
    changes=original.index("configChanges")
    config_attr=None
    for c in entries:
        if u16(c,0)==0x102:
            for a in attributes(c):
                if u32(a,4)==changes:config_attr=a
    require(config_attr is not None,"missing original configChanges")
    out=[make_pool(pool)];skipping=0;component=None;added_permission=False
    removed=set();found=set()
    for c in entries[1:]:
        k=u16(c,0)
        if skipping:
            if k==0x102:skipping+=1
            elif k==0x103:skipping-=1
            continue
        if k==0x102:
            tag=original[u32(c,20)];attrs=attributes(c);by={original[u32(a,4)]:a for a in attrs}
            if tag=="manifest":
                require(u32(by["versionCode"],16)==253,"unexpected old version")
                setvalue(by["versionCode"],265);c=setattrs(c,attrs)
            elif tag=="application":
                require("label" in by,"missing label");setvalue(by["label"],label,3,label);c=setattrs(c,attrs)
            elif tag=="uses-sdk":
                require(u32(by["minSdkVersion"],16)==9 and u32(by["targetSdkVersion"],16)==28,"unexpected SDK")
                # Android native multidex and Material/platform UI APIs require 21.
                setvalue(by["minSdkVersion"],21);c=setattrs(c,attrs)
            elif tag=="uses-permission":
                if original[u32(by["name"],16)]=="android.permission.INTERNET":
                    new=[bytearray(a) for a in attrs];setvalue(new[0],fore,3,fore)
                    # Insert a start/end pair using the exact existing name/permission chunk template.
                    end=struct.pack("<HHI",0x103,16,24)+c[8:16]+c[16:24]
                    out.append(setattrs(c,new));out.append(end);added_permission=True
            elif tag in ("activity","service","receiver"):
                old=original[u32(by["name"],16)]
                if old not in names[1:]:
                    removed.add(old);skipping=1;continue
                component=old;found.add(old)
                if old==names[1]:
                    require("label" in by,"missing launcher label");setvalue(by["label"],label,3,label)
                    attrs.append(setvalue(bytearray(config_attr),0xfa0))
                elif old==names[2]:
                    setvalue(by["configChanges"],0xfa0)
                    attrs=[a for a in attrs if original[u32(a,4)]!="theme"]
                    # Clone the original internal player's attribute envelope, without
                    # any intent filter. Separate debug-only Activity keeps native replay unchanged.
                    ha=[bytearray(a) for a in attrs]
                    for a in ha:
                        if original[u32(a,4)]=="name":setvalue(a,hosted,3,hosted)
                    out.append(setattrs(c,ha))
                    out.append(struct.pack("<HHI",0x103,16,24)+c[8:16]+c[16:24])
                c=setattrs(c,attrs)
            elif tag=="intent-filter" and component==names[3]:
                # Remove the obsolete externally callable service action. Service is internal
                # (target 28, no exported flag or intent filters), as is the player Activity.
                skipping=1;continue
        elif k==0x103 and original[u32(c,20)] in ("activity","service","receiver"):
            component=None
        out.append(c)
    require(added_permission and found==set(names[1:]) and len(removed)==11,"unexpected manifest inventory")
    data=b"".join(out);return struct.pack("<HHI",3,8,len(data)+8)+data

def descriptors(d):
    require(d[:8]==b"dex\n035\0","expected DEX 035")
    require(hashlib.sha1(d[32:]).digest()==d[12:32],"bad native DEX SHA-1")
    import zlib
    require(zlib.adler32(d[12:])&0xffffffff==u32(d,8),"bad native DEX checksum")
    ns,ss=struct.unpack_from("<II",d,56);nt,ts=struct.unpack_from("<II",d,64);nc,cs=struct.unpack_from("<II",d,96)
    def string(i):
        p=u32(d,ss+i*4)
        while d[p]&128:p+=1
        p+=1
        return d[p:d.index(0,p)].decode("utf-8")
    values=[]
    for i in range(nc):
        typ=u32(d,cs+i*32);require(typ<nt,"bad class type")
        idx=u32(d,ts+typ*4);require(idx<ns,"bad string index")
        values.append(string(idx))
    return values
def signature(name):
    return name.upper()=="META-INF/MANIFEST.MF" or (name.upper().startswith("META-INF/") and name.upper().endswith((".SF",".RSA",".DSA",".EC")))
def debug_dex(base,tool):
    require(hashlib.sha256(tool.read_bytes()).hexdigest()==rename.TOOL_SHA,"wrong apktool")
    oldpath=("/data/data/"+OLD+"/databases/").encode();newpath=("/data/data/"+DEBUG+"/databases/").encode()
    with tempfile.TemporaryDirectory(prefix="kol-debug-identity-") as tmp:
        decoded=Path(tmp)/"decoded";cmd=["java","-jar",str(tool)]
        subprocess.run(cmd+["d","-f","-r",str(base),"-o",str(decoded)],check=True)
        app=decoded/"smali/com/khl/kiosk"
        for name,count in [("MyApp.smali",9),("DataBaseHelper.smali",1)]:
            rename.replace_exact(app/name,oldpath,newpath,count)
        rename.replace_exact(app/"BuildConfig.smali",b'APPLICATION_ID:Ljava/lang/String; = "'+OLD.encode()+b'"',b'APPLICATION_ID:Ljava/lang/String; = "'+DEBUG.encode()+b'"',1)
        rename.replace_exact(decoded/"apktool.yml",b"minSdkVersion: 23",b"minSdkVersion: 9",1)
        subprocess.run(cmd+["b","--no-apk","-f",str(decoded)],check=True)
        dex=(decoded/"build/apk/classes.dex").read_bytes()
        with zipfile.ZipFile(base) as z:
            old=rename.dex_strings(z.read("classes.dex"));new=rename.dex_strings(dex)
        before={s for s in old if s.startswith(oldpath)}|{OLD.encode()}
        after={s.replace(oldpath,newpath) if s!=OLD.encode() else DEBUG.encode() for s in before}
        require(len(before)==5 and old-new==before and new-old==after,"unexpected legacy DEX changes")
        require(not any(s.startswith(oldpath) for s in new),"stable private path still present")
        # Independent full class/method roundtrip after only exact identity replacements.
        packed=Path(tmp)/"roundtrip.apk"
        with zipfile.ZipFile(base) as original,zipfile.ZipFile(packed,"w") as out:
            for e in original.infolist():
                out.writestr(copy.copy(e),dex if e.filename=="classes.dex" else original.read(e.filename))
        check=Path(tmp)/"check"
        subprocess.run(cmd+["d","-f","-r",str(packed),"-o",str(check)],check=True)
        a=decoded/"smali";b=check/"smali"
        paths={x.relative_to(a) for x in a.rglob("*.smali")}
        require(paths=={x.relative_to(b) for x in b.rglob("*.smali")},"changed legacy class inventory")
        for name in paths:
            require((a/name).read_bytes()==(b/name).read_bytes(),"changed legacy methods: "+str(name))
        return dex
def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("base",type=Path);p.add_argument("dex",type=Path);p.add_argument("out",type=Path);p.add_argument("apktool",type=Path);a=p.parse_args()
    require(not a.out.exists(),"refusing overwrite")
    require(hashlib.sha256(a.base.read_bytes()).hexdigest()==BASE_SHA,"wrong authorized baseline")
    native=a.dex.read_bytes();classes=descriptors(native)
    require(len(classes)>=20 and len(classes)==len(set(classes)) and all(x.startswith("Lcom/shomer/kolh/nativeui/") or x=="Lcom/android/tools/r8/annotations/LambdaMethod;" for x in classes),"unexpected native class or leaked compile-only stub")
    for name in ("HomeActivity","PlayerActivity","HostedPlayerActivity","PlaybackService"):
        require("Lcom/shomer/kolh/nativeui/"+name+";" in classes,"missing entry point "+name)
    legacy=debug_dex(a.base.resolve(),a.apktool.resolve());rename.OLD=OLD;rename.NEW=DEBUG
    with zipfile.ZipFile(a.base) as original:
        entries=original.namelist();require(len(entries)==len(set(entries)) and "classes2.dex" not in entries,"unexpected baseline inventory")
        old_manifest=original.read("AndroidManifest.xml");manifest=patch_manifest(old_manifest)
        replacements={"AndroidManifest.xml":manifest,"classes.dex":legacy,"resources.arsc":rename.patch_resources(original.read("resources.arsc"))}
        with zipfile.ZipFile(a.out,"x") as dst:
            for item in original.infolist():
                if not signature(item.filename):dst.writestr(copy.copy(item),replacements.get(item.filename,original.read(item.filename)))
            info=zipfile.ZipInfo("classes2.dex",(2008,2,28,21,33,0));info.compress_type=zipfile.ZIP_DEFLATED;dst.writestr(info,native)
        with zipfile.ZipFile(a.out) as dst:
            require(dst.testzip() is None,"bad candidate CRC")
            require(set(dst.namelist())=={x for x in entries if not signature(x)}|{"classes2.dex"},"unexpected payload entries")
            for name in original.namelist():
                if not signature(name):
                    require(dst.read(name)==replacements.get(name,original.read(name)),"changed original entry: "+name)
            require(dst.read("AndroidManifest.xml")==manifest and dst.read("classes2.dex")==native,"bad patched payload")
    print("Native overlay verified:",len(classes),"new classes; legacy DEX and resource package identity isolated; all other original assets and catalog byte-identical.")
    print("Unsigned APK",a.out.stat().st_size,hashlib.sha256(a.out.read_bytes()).hexdigest())
if __name__=="__main__":main()
