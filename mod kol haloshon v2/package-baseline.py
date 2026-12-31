#!/usr/bin/env python3
"""Exact package-only identity baseline for upstream 2.14 merged APK.
No functional code changes; don't use as production before testing.
"""
import copy, hashlib, re, struct, sys, zipfile
from pathlib import Path
OLD='com.khl.www2'; NEW='com.shomer.kolh2'
MERGED='84e0756d1c2cebb8aaab512a5f7807732d296f733b9729de4edd8d1c516fca22'
def chunks(d,begin,end):
    while begin<end:
        typ,header,size=struct.unpack_from('<HHI',d,begin)
        assert 8<=header<=size and begin+size<=end
        yield begin,typ,header,size
        begin+=size
    assert begin==end
def manifest(raw):
    typ,head,size=struct.unpack_from('<HHI',raw)
    assert (typ,head,size)==(3,8,len(raw))
    first,kind,h,n=next(chunks(raw,8,len(raw)))
    pool=raw[first:first+n]
    count,styles,flags,start,sty=struct.unpack_from('<5I',pool,8)
    assert kind==1 and h==28 and styles==flags==sty==0
    wanted={OLD,OLD+'.provider',OLD+'.androidx-startup',OLD+'.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION'}
    seen=set(); buf=bytearray(); offsets=[]
    for i in range(count):
        off=start+struct.unpack_from('<I',pool,28+i*4)[0]
        ln=struct.unpack_from('<H',pool,off)[0]
        assert ln<32768
        s=pool[off+2:off+2+ln*2].decode('utf-16le')
        if s in wanted:
            seen.add(s);s=NEW+s[len(OLD):]
        b=s.encode('utf-16le');offsets.append(len(buf));buf+=struct.pack('<H',len(b)//2)+b+b'\0\0'
    assert seen==wanted
    buf+=b'\0'*(-len(buf)%4)
    start=28+4*count
    new=struct.pack('<HHI5I',1,28,start+len(buf),count,0,0,start,0)+struct.pack('<'+'I'*count,*offsets)+buf
    rest=raw[first+n:]
    return struct.pack('<HHI',3,8,8+len(new)+len(rest))+new+rest
def resources(raw):
    d=bytearray(raw);typ,h,size=struct.unpack_from('<HHI',d)
    assert typ==2 and size==len(d)
    num=0
    for off,typ,h,size in chunks(d,h,len(d)):
        if typ==0x200:
            assert h>=268 and struct.unpack_from('<I',d,off+8)[0]==0x7f
            p=off+12
            assert d[p:p+256]==OLD.encode('utf-16le').ljust(256,b'\0')
            d[p:p+256]=NEW.encode('utf-16le').ljust(256,b'\0');num+=1
    assert num==1
    return bytes(d)
def main():
    src,dst=map(Path,sys.argv[1:])
    assert hashlib.sha256(src.read_bytes()).hexdigest()==MERGED and not dst.exists()
    with zipfile.ZipFile(src) as z:
        assert len(z.namelist())==len(set(z.namelist()))
        dex=z.read('classes.dex')
        assert OLD.encode() not in dex, 'review package-dependent DEX literals before change'
        repl={'AndroidManifest.xml':manifest(z.read('AndroidManifest.xml')),'resources.arsc':resources(z.read('resources.arsc'))}
        with zipfile.ZipFile(dst,'w') as out:
            for e in z.infolist():
                if re.fullmatch(r'META-INF/(MANIFEST\.MF|[^/]+\.(SF|RSA|DSA|EC))',e.filename,re.I):continue
                out.writestr(copy.copy(e),repl.get(e.filename,z.read(e.filename)))
    with zipfile.ZipFile(dst) as z: assert z.testzip() is None and z.read('classes.dex')==dex
    print('Unsigned package baseline SHA256',hashlib.sha256(dst.read_bytes()).hexdigest(),dst.stat().st_size)
if __name__=='__main__': main()
