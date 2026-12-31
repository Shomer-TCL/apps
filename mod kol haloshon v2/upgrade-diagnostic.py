#!/usr/bin/env python3
"""Reproduce the 0.0.3 update from the exact prior published modified APK.
No proprietary original XAPK is uploaded or required. All prior resources
remain byte-identical; reassemble the original engine only for the proven
nullable background-playback lifecycle bug and verify other methods."""

import argparse, copy, hashlib, re, struct, subprocess, tempfile, zipfile
from pathlib import Path
import lifecycle_guard

BASE='f236a900e010a0c80ae46ac985fa423e5a76dc0e2927949fe14244d92de4b1d5'
APKTOOL='dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423'
ECJ='29f6d3918ee02db4400c103bc25dd90a22491c3a395867d9393070cb96a7dd29'
ROOT=Path(__file__).resolve().parent
ASSET='assets/shomer-keypad.js'
SIGNATURE=re.compile(r'META-INF/(MANIFEST\.MF|[^/]+\.(SF|RSA|DSA|EC))',re.I)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def upgrade_manifest(raw):
    # Expected AXML format verified against the prior exact digest. Preserve
    # every byte other than the version string character and versionCode.
    out=bytearray(raw)
    assert struct.unpack_from('<HHI',raw)==(3,8,len(raw))
    typ,h,n=struct.unpack_from('<HHI',raw,8)
    count,styles,flags,start,sty=struct.unpack_from('<5I',raw,16)
    assert (typ,h,styles,flags,sty)==(1,28,0,0,0)
    strings=[];version_at=[]
    for i in range(count):
        off=8+start+struct.unpack_from('<I',raw,36+i*4)[0]
        length=struct.unpack_from('<H',raw,off)[0];assert length<0x8000
        st=raw[off+2:off+2+length*2].decode('utf-16le')
        strings.append(st)
        if st=='0.0.2':
            version_at.append(off+2+8);out[off+2:off+2+10]='0.0.3'.encode('utf-16le')
    assert len(version_at)==1
    i=8+n;code_at=[]
    while i<len(raw):
        typ,h,n=struct.unpack_from('<HHI',raw,i);assert n>=h>=8 and i+n<=len(raw)
        if typ==0x102:
            name=struct.unpack_from('<I',raw,i+20)[0]
            if strings[name]=='manifest':
                ast,sz,num=struct.unpack_from('<HHH',raw,i+24);assert ast==sz==20
                for k in range(num):
                    a=i+36+k*20;attr=struct.unpack_from('<I',raw,a+4)[0]
                    if strings[attr]=='versionCode':
                        assert struct.unpack_from('<I',raw,a+16)[0]==2
                        struct.pack_into('<I',out,a+16,3);code_at.append(a+16)
        i+=n
    assert i==len(raw) and len(code_at)==1
    assert [i for i,(a,b) in enumerate(zip(raw,out)) if a!=b]==sorted(version_at+code_at)
    return bytes(out)
def main():
    p=argparse.ArgumentParser()
    for a in ('base','apktool','ecj','platform','build_tools','out'):p.add_argument(a,type=Path)
    a=p.parse_args();assert sha(a.base)==BASE and sha(a.apktool)==APKTOOL and sha(a.ecj)==ECJ and not a.out.exists()
    with tempfile.TemporaryDirectory(prefix='kol2-helper-upgrade-') as temp:
        temp=Path(temp);classes=temp/'classes';classes.mkdir();dex=temp/'dex';dex.mkdir()
        root=temp/'prior-decoded';check=temp/'candidate-decoded';tool=str(a.apktool.resolve())
        subprocess.run(['java','-jar',tool,'d','-r','-f',str(a.base.resolve()),'-o',str(root)],check=True)
        lifecycle_guard.patch(root)
        subprocess.run(['java','-jar',tool,'b','--no-apk','-f',str(root)],check=True)
        engine=(root/'build/apk/classes.dex').read_bytes()
        sources=sorted(ROOT.glob('src/**/*.java'));assert len(sources)==4
        subprocess.run(['java','-jar',str(a.ecj.resolve()),'-1.8','-proc:none','-classpath',str(a.platform.resolve()),'-d',str(classes),*[str(s) for s in sources]],check=True)
        jar=temp/'helper.jar'
        with zipfile.ZipFile(jar,'w') as z:
            for f in sorted(classes.rglob('*.class')):
                z.writestr(zipfile.ZipInfo(f.relative_to(classes).as_posix(),(1980,1,1,0,0,0)),f.read_bytes())
        subprocess.run([str((a.build_tools/'d8').resolve()),'--min-api','29','--lib',str(a.platform.resolve()),'--output',str(dex),str(jar)],check=True)
        with zipfile.ZipFile(a.base) as old,zipfile.ZipFile(a.out,'w') as new:
            assert old.testzip() is None and len(set(old.namelist()))==len(old.namelist())
            assert ASSET not in old.namelist() and 'classes2.dex' in old.namelist()
            for e in old.infolist():
                if SIGNATURE.fullmatch(e.filename) or e.filename=='stamp-cert-sha256':continue
                data=engine if e.filename=='classes.dex' else (dex/'classes.dex').read_bytes() if e.filename=='classes2.dex' else upgrade_manifest(old.read(e.filename)) if e.filename=='AndroidManifest.xml' else old.read(e.filename)
                new.writestr(copy.copy(e),data)
            new.writestr(zipfile.ZipInfo(ASSET,(1980,1,1,0,0,0)),(ROOT/ASSET).read_bytes())
        with zipfile.ZipFile(a.base) as old,zipfile.ZipFile(a.out) as new:
            assert new.testzip() is None
            assert set(new.namelist())-set(old.namelist())=={ASSET}
            removed=set(old.namelist())-set(new.namelist());assert all(SIGNATURE.fullmatch(n) or n=='stamp-cert-sha256' for n in removed)
            changed={n for n in new.namelist() if n in old.namelist() and new.read(n)!=old.read(n)}
            assert changed=={'AndroidManifest.xml','classes.dex','classes2.dex'},changed
            print('PASS unchanged prior runtime entries:',len(set(new.namelist())&set(old.namelist())-changed))
            print('PASS manifest changed only versionName last UTF-16 byte and versionCode; original resources unchanged')
        subprocess.run(['java','-jar',tool,'d','-r','-f',str(a.out.resolve()),'-o',str(check)],check=True)
        lifecycle_guard.verify_roundtrip(root,check)
        print('Diagnostic 0.0.3 unsigned SHA256',sha(a.out),'size',a.out.stat().st_size)
if __name__=='__main__':main()
