#!/usr/bin/env python3
"""Verify the single-APK packaging stage; no network/media tests."""
import argparse, hashlib, pathlib, re, subprocess, tempfile, zipfile
from collections import Counter
from pathlib import Path
XAPK_SHA = 'a592521b89bac7408f2fa7b8bf6a7c11a30ba35538b6e5b6bc4a8531ede891dd'
TOOL_SHA = 'a9cd40df818845456be6d696de6110c89edf4b0a0580cb83438ed6b25a366e67'
SPLITS = {'com.khl.www2.apk', 'config.en.apk', 'config.fr.apk', 'config.xxhdpi.apk'}
EXPECTED = {'com.khl.www2.apk':'5b91815a138b26efebb2a47bc5e79d5ad490b86bf45e40e60a974486c191b84b',
'config.en.apk':'9712df5860520c4eddde34302f4b4f679d75113a17711aebb7aae0be64381573',
'config.fr.apk':'39f72170124355f5d0f3d05fb250038d5e6815d3d8b5026fb06aee8f1f878105',
'config.xxhdpi.apk':'80647dde79ecf10f09510964fedd526a6404fba9314ecdcc563d6c1f5063c44a'}
CERT = '5b32d78ade54ca6e75c5681755778fed96e412e8ea0c4119d1c0c80642f0b530'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def run(*args): return subprocess.check_output([str(x) for x in args],text=True,stderr=subprocess.STDOUT)
def resources(aapt2,apk):
    d=set(); rid=None
    for line in run(aapt2,'dump','resources',apk).splitlines():
        m=re.match(r'\s+resource (0x[\da-f]+) (\S+)',line)
        if m: rid=m[1]; continue
        m=re.match(r'\s+\(([^)]*)\) (.*)',line)
        if rid and m: d.add((rid,m[1]))
    return d
def permissions(aapt,apk):
    return sorted(re.findall(r"^uses-permission(?:-sdk-23)?: name='([^']+)'",run(aapt,'dump','badging',apk),re.M))
def verify(args):
    aapt,aapt2,signer=[args.build_tools/n for n in ('aapt','aapt2','apksigner')]
    assert sha(args.xapk)==XAPK_SHA and sha(args.apkeditor)==TOOL_SHA
    with tempfile.TemporaryDirectory() as td:
        td=Path(td)
        with zipfile.ZipFile(args.xapk) as z:
            assert set(n for n in z.namelist() if n.endswith('.apk'))==SPLITS
            for name in SPLITS:
                p=td/name;p.write_bytes(z.read(name));assert sha(p)==EXPECTED[name]
                assert CERT in run(signer,'verify','--print-certs',p)
        assert not args.apk.exists(), 'Use a fresh output path'
        print(run('java','-jar',args.apkeditor,'m','-i',args.xapk,'-o',args.apk))
        base=td/'com.khl.www2.apk'
        orig=set().union(*(resources(aapt2,td/n) for n in SPLITS))
        merged=resources(aapt2,args.apk)
        assert orig-merged=={('0x7f150006','')} and not merged-orig
        assert len(merged)==4350
        assert permissions(aapt,base)==permissions(aapt,args.apk)
        with zipfile.ZipFile(args.apk) as m:
            for name in SPLITS:
                with zipfile.ZipFile(td/name) as z:
                    assert all(n in m.namelist() and m.read(n)==z.read(n)
                        for n in z.namelist() if n.startswith(('res/','assets/','lib/')) and not n.endswith('/') and n!='res/xml/splits0.xml')
            with zipfile.ZipFile(base) as b:
                assert m.read('classes.dex')==b.read('classes.dex')
        manifest=run(aapt,'dump','xmltree',args.apk,'AndroidManifest.xml')
        assert not any(v in manifest for v in ['requiredSplitTypes','com.android.vending.splits.required','com.android.vending.splits"'])
        print('PASS: 4,350 resource ID/config pairs, exact DEX and original payload files, permissions unchanged, split attributes removed.')
        print('Merged SHA256:',sha(args.apk),'size:',args.apk.stat().st_size)
if __name__=='__main__':
    p=argparse.ArgumentParser()
    for a in ('xapk','apkeditor','build_tools','apk'): p.add_argument(a,type=Path)
    verify(p.parse_args())
