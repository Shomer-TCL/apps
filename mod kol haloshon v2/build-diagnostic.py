#!/usr/bin/env python3
"""Build the current 0.0.3 candidate from exact no-Google upstream baseline.
Keep native original media/PDF/download engine, add Shomer shell and bounded diagnostics.
No provider media requests, credentials, or vendor code committed.
"""
import argparse, copy, hashlib, re, struct, subprocess, tempfile, zipfile
from pathlib import Path
import lifecycle_guard
BASE='8eecae2da2d55bf5483e8ae11118dc817f73c6f5a55f8d641b17133118519221'
APKTOOL='dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423'
ECJ='29f6d3918ee02db4400c103bc25dd90a22491c3a395867d9393070cb96a7dd29'
SHELL='Lcom/shomer/kolh2/nativeui/Shell;'
DIAG='Lcom/shomer/kolh2/nativeui/Diagnostics;'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def once(s,pattern,replacement):
    s,n=re.subn(pattern,replacement,s,flags=re.S);assert n==1,(pattern,n);return s
def after_locals(s,signature,code):
    return once(s,r'(\.method[^\n]* '+re.escape(signature)+r'\n    \.locals \d+\n)',lambda m:m[1]+'\n'+code+'\n')
def setversion(raw):
    typ,h,total=struct.unpack_from('<HHI',raw);assert (typ,h,total)==(3,8,len(raw))
    kind,head,n=struct.unpack_from('<HHI',raw,8);pool=raw[8:8+n]
    count,styles,flags,start,sty=struct.unpack_from('<5I',pool,8);assert kind==1 and head==28 and styles==flags==sty==0
    buf=bytearray();offsets=[];strings=[]
    for i in range(count):
        off=start+struct.unpack_from('<I',pool,28+i*4)[0];ln=struct.unpack_from('<H',pool,off)[0]
        s=pool[off+2:off+2+ln*2].decode('utf-16le');strings.append(s);s='0.0.3' if s=='2.14' else s
        b=s.encode('utf-16le');offsets.append(len(buf));buf+=struct.pack('<H',len(b)//2)+b+b'\0\0'
    assert strings.count('2.14')==1
    # A distinct launcher/Store label without altering bundled resources.
    label_index=count
    label='Kol Haloshon v2'
    b=label.encode('utf-16le');offsets.append(len(buf));buf+=struct.pack('<H',len(b)//2)+b+b'\0\0';count+=1
    buf+=b'\0'*(-len(buf)%4);start=28+4*count
    new=struct.pack('<HHI5I',1,28,start+len(buf),count,0,0,start,0)+struct.pack('<'+'I'*count,*offsets)+buf
    rest=bytearray(raw[8+n:]);i=0;changed=0;labeled=0
    while i<len(rest):
        typ,h,n=struct.unpack_from('<HHI',rest,i);assert n>=h>=8
        if typ==0x102:
            name=struct.unpack_from('<I',rest,i+20)[0]
            if strings[name]=='manifest':
                ast,sz,num=struct.unpack_from('<HHH',rest,i+24);assert ast==sz==20
                for j in range(num):
                    a=i+36+20*j;name=struct.unpack_from('<I',rest,a+4)[0]
                    if strings[name]=='versionCode':
                        assert struct.unpack_from('<I',rest,a+16)[0]==20140
                        struct.pack_into('<I',rest,a+16,3);changed+=1
            if strings[name]=='application':
                ast,sz,num=struct.unpack_from('<HHH',rest,i+24);assert ast==sz==20
                for j in range(num):
                    a=i+36+20*j;attr=struct.unpack_from('<I',rest,a+4)[0]
                    if strings[attr]=='label':
                        struct.pack_into('<I',rest,a+8,label_index);rest[a+15]=3;struct.pack_into('<I',rest,a+16,label_index);labeled+=1
        i+=n
    assert changed==labeled==1 and i==len(rest)
    return struct.pack('<HHI',3,8,8+len(new)+len(rest))+new+rest
def patch(root):
    app=root/'smali/com/khl/www2'
    f=app/'MyApp.smali';s=f.read_text()
    s=once(s,r'(invoke-super \{p0\}, Landroid/app/Application;->onCreate\(\)V)',lambda m:m[1]+'\n\n    invoke-static {p0}, '+SHELL+'->init(Landroid/app/Application;)V');f.write_text(s)
    # Original AppCompat base dispatchKeyEvent is final. Patch its entry
    # rather than illegal subclass overrides; Shell.handle returns false for
    # all unowned activities/keys, then exact original dispatch continues.
    f=root/'smali/f/o.smali';s=f.read_text()
    s=after_locals(s,'dispatchKeyEvent(Landroid/view/KeyEvent;)Z',
        '    invoke-static {p0, p1}, '+SHELL+'->handle(Landroid/app/Activity;Landroid/view/KeyEvent;)Z\n'
        '    move-result v0\n    if-eqz v0, :shomer_original\n    return v0\n    :shomer_original')
    f.write_text(s)
    f=app/'MainActivity.smali';s=f.read_text()
    # Original compatibility branch launches a general custom tab under WebView
    # 100. Diagnostic trial uses actual installed WebView and original provider
    # in-app route, without spoofing version or defeating server authorization.
    a=s.index('    if-lez p1, :cond_2',s.index('.method public final onCreate'))
    b=s.index('    :cond_2\n',a)
    assert 'customtabs.extra.TITLE_VISIBILITY' in s[a:b] and '->finish()V' in s[a:b]
    s=s[:a]+'    goto :cond_2\n\n'+s[b:]
    # Original external intent must not become a generic WebView URL entry.
    # Preserve official first-party app links only; use exact provider URI predicate.
    part=s.index('    :goto_5\n',s.index('.method public final onCreate'))
    end=s.index('    :cond_9\n',part)
    middle=s[part:end]
    middle=once(middle,r'(    invoke-virtual \{p1\}, Landroid/net/Uri;->toString\(\)Ljava/lang/String;\s+move-result-object v0)',lambda m:m[1]+'\n\n    invoke-static {v0}, '+DIAG+'->providerPage(Ljava/lang/String;)Z\n    move-result v4\n    if-eqz v4, :cond_9')
    s=s[:part]+middle+s[end:];f.write_text(s)
    f=root/'smali/C2/v.smali';s=f.read_text()
    # Request and error observations without changing original return values.
    s=after_locals(s,'shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;','    invoke-static {p2}, '+DIAG+'->request(Landroid/webkit/WebResourceRequest;)V')
    s=after_locals(s,'onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V','    invoke-static {p2}, '+DIAG+'->pageStart(Ljava/lang/String;)V')
    s=after_locals(s,'onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V','    invoke-static {p1, p2}, '+DIAG+'->pageFinish(Landroid/webkit/WebView;Ljava/lang/String;)V')
    s=after_locals(s,'onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V','    invoke-static {p2, p3}, '+DIAG+'->netError(Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V')
    s=after_locals(s,'onReceivedHttpError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V','    invoke-static {p2, p3}, '+DIAG+'->httpError(Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V')
    f.write_text(s)
    # Observe startup console exceptions from the existing WebChromeClient,
    # without retaining raw messages or private script URLs.
    f=root/'smali/C2/q.smali';s=f.read_text()
    s=once(s,r'(\.method public final onConsoleMessage\(Landroid/webkit/ConsoleMessage;\)Z).*?\.end method',
        lambda m:m[1]+'\n    .locals 1\n    invoke-static {p1}, '+DIAG+'->console(Landroid/webkit/ConsoleMessage;)V\n    const/4 v0, 0x1\n    return v0\n.end method')
    f.write_text(s)
    lifecycle_guard.patch(root)
def main():
    p=argparse.ArgumentParser()
    for n in ('base','apktool','ecj','platform','build_tools','out'):p.add_argument(n,type=Path)
    a=p.parse_args(); assert sha(a.base)==BASE and sha(a.apktool)==APKTOOL and sha(a.ecj)==ECJ and not a.out.exists()
    with tempfile.TemporaryDirectory(prefix='kol2-diagnostic-') as temp:
        temp=Path(temp);root=temp/'decoded';classes=temp/'classes';classes.mkdir();dexdir=temp/'dex';dexdir.mkdir()
        tool=str(a.apktool.resolve())
        subprocess.run(['java','-jar',tool,'d','-r','-f',str(a.base.resolve()),'-o',str(root)],check=True)
        patch(root)
        subprocess.run(['java','-jar',tool,'b','--no-apk','-f',str(root)],check=True)
        sources=sorted(Path(__file__).resolve().parent.glob('src/**/*.java'))
        assert len(sources)==5
        subprocess.run(['java','-jar',str(a.ecj.resolve()),'-1.8','-proc:none','-classpath',str(a.platform.resolve()),'-d',str(classes),*[str(s) for s in sources]],check=True)
        jar=temp/'shell.jar'
        with zipfile.ZipFile(jar,'w') as z:
            for f in sorted(classes.rglob('*.class')):
                entry=zipfile.ZipInfo(f.relative_to(classes).as_posix(),(1980,1,1,0,0,0));z.writestr(entry,f.read_bytes())
        subprocess.run([str((a.build_tools/'d8').resolve()),'--min-api','29','--lib',str(a.platform.resolve()),'--output',str(dexdir),str(jar)],check=True)
        assert (dexdir/'classes.dex').is_file()
        newdex=(root/'build/apk/classes.dex').read_bytes();helper=(dexdir/'classes.dex').read_bytes()
        with zipfile.ZipFile(a.base) as src,zipfile.ZipFile(a.out,'w') as out:
            assert 'classes2.dex' not in src.namelist()
            for e in src.infolist():
                if re.fullmatch(r'META-INF/(MANIFEST\.MF|[^/]+\.(SF|RSA|DSA|EC))',e.filename,re.I):continue
                out.writestr(copy.copy(e),newdex if e.filename=='classes.dex' else setversion(src.read(e.filename)) if e.filename=='AndroidManifest.xml' else src.read(e.filename))
            out.writestr(zipfile.ZipInfo('classes2.dex',(1980,1,1,0,0,0)),helper)
            assert 'assets/shomer-keypad.js' not in src.namelist()
            out.writestr(zipfile.ZipInfo('assets/shomer-keypad.js',(1980,1,1,0,0,0)),(Path(__file__).resolve().parent/'assets/shomer-keypad.js').read_bytes())
        with zipfile.ZipFile(a.base) as src,zipfile.ZipFile(a.out) as out:
            assert out.testzip() is None
            assert {n for n in src.namelist() if n in out.namelist() and src.read(n)!=out.read(n)}=={'classes.dex','AndroidManifest.xml'}
        print('Diagnostic candidate unsigned SHA256',sha(a.out),'size',a.out.stat().st_size)
if __name__=='__main__':main()
