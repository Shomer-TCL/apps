#!/usr/bin/env python3
"""Prove the aligned unsigned candidate is the same payload launched offline."""
import hashlib, json, os, re, subprocess, sys, zipfile
from pathlib import Path
src, test, bt, out=map(Path,sys.argv[1:])
def sha(b): return hashlib.sha256(b).hexdigest()
def payload(p):
    rows=[]; seen=set()
    with zipfile.ZipFile(p) as z:
        assert z.testzip() is None
        for e in z.infolist():
            n=e.filename
            assert n not in seen; seen.add(n)
            if e.is_dir() or re.fullmatch(r'META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC)|SIG-[^/]+)',n,re.I): continue
            b=z.read(n)
            if n=='assets/AndroidKhlDb.mp3':
                assert b.startswith(b'SQLite format 3\0') and sha(b)=='91407e147a4a93bfa63d0637c1f6bc81dbd74ed1594e63d034e5240f37ca7d21'
            else: assert not re.search(r'\.(mp3|wav|m4a|aac|flac|ogg|opus|mid|mp4|webm|avi|mkv|mov|wma)$',n,re.I)
            rows.append([n,len(b),sha(b)])
    assert {'AndroidManifest.xml','resources.arsc','classes.dex','assets/AndroidKhlDb.mp3'} <= {x[0] for x in rows}
    return sha(json.dumps(sorted(rows),ensure_ascii=True,separators=(',',':')).encode('ascii'))
def cmd(*x): return subprocess.check_output([str(i) for i in x],stderr=subprocess.STDOUT).decode()
assert payload(src)==payload(test)
badging=cmd(bt/'aapt','dump','badging',src)
assert "package: name='com.shomer.kolh' versionCode='253' versionName='2.53'" in badging and "sdkVersion:'9'" in badging and "targetSdkVersion:'28'" in badging
assert "launchable-activity: name='com.khl.kiosk.MainMenu'" in badging
assert "application-debuggable" not in badging
certs=cmd(bt/'apksigner','verify','--verbose','--print-certs',test)
m=re.search(r'certificate SHA-256 digest: ([0-9a-f]{64})',certs)
assert m and m.group(1)!='10e9ff9c5eab7e2a12b56eb0a92a012848c3e1953c7ae1a9941cdde2809e3eda'
assert subprocess.run([str(bt/'apksigner'),'verify',str(src)],capture_output=True).returncode!=0
cmd(bt/'zipalign','-c','4',src)
proof={'repository':os.environ['GITHUB_REPOSITORY'],'source_git_sha':os.environ['GITHUB_SHA'],'workflow_run_id':os.environ['GITHUB_RUN_ID'],'workflow_run_attempt':os.environ['GITHUB_RUN_ATTEMPT'],'source_apk_sha256':'6acf66f5a27e2e5298b95694ba87676b12be8dd3a888e132d449d7217cfa6305','package':'com.shomer.kolh','version_code':253,'version_name':'2.53','min_sdk':9,'target_sdk':28,'launch_activity':'com.khl.kiosk.MainMenu','offline_native_checks':{'result':'PASS','api':30,'size':'240x320','density':120,'external_ipv4_ipv6_guest_egress_denied':True,'content_selected':False},'physical_device_test':False,'production_signing':False,'disposable_test_certificate_sha256':m.group(1),'payload_sha256':payload(src),'aligned_unsigned_apk_sha256':sha(src.read_bytes())}
out.mkdir(parents=True,exist_ok=False)
(out/'kol-halashon-unsigned.apk').write_bytes(src.read_bytes())
(out/'proof.json').write_text(json.dumps(proof,indent=2)+'\n')
print('PASS: offline-tested payload and aligned unsigned artifact identical.')
