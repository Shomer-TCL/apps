#!/usr/bin/env python3
"""Remove exposed Google sign-in from the exact package-only upstream baseline.
Retain unrelated provider login, local/PDF/download behavior; keep unused linked
library classes rather than break unrelated AndroidX dependencies. All
decompilation occurs in a temporary directory; no vendor code is committed.
"""
import argparse, copy, hashlib, pathlib, re, subprocess, tempfile, zipfile
from pathlib import Path
BASE='5f2fa49a139a5f78a933c14d371b8ba31d7e49bb9e2b6551628fc949fb25a330'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def change_once(s,pattern,replacement):
    s,n=re.subn(pattern,replacement,s,flags=re.S)
    assert n==1, (pattern,n)
    return s
def main():
    p=argparse.ArgumentParser();p.add_argument('apk',type=Path);p.add_argument('apktool',type=Path);p.add_argument('out',type=Path);a=p.parse_args()
    assert sha(a.apk)==BASE and sha(a.apktool)=="dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423" and not a.out.exists()
    with tempfile.TemporaryDirectory(prefix='kol2-no-google-') as t:
        root=Path(t)/'decoded'; tool=str(a.apktool.resolve())
        subprocess.run(['java','-jar',tool,'d','-r','-f',str(a.apk.resolve()),'-o',str(root)],check=True)
        f=root/'smali/com/khl/www2/MainActivity.smali'
        s=f.read_text()
        # Remove only the exact Google sign-in bridge initialization. PDF and blob bridges remain.
        s=change_once(s,r'    iget-object p1, p0, Lcom/khl/www2/MainActivity;->P:Lcom/khl/www2/MediaWebView;\s+new-instance v0, LC2/e;\s+invoke-direct[^\n]+LC2/e;-><init>[^\n]*\s+const-string v4, "AndroidGoogleSignIn"\s+invoke-virtual[^\n]+->addJavascriptInterface[^\n]*\n','')
        assert 'AndroidGoogleSignIn' not in s and 'AndroidPdfViewer' in s and 'AndroidBlobDownload' in s;f.write_text(s)
        f=root/'smali/C2/v.smali';s=f.read_text()
        # Exact host admission no longer lists Google Accounts. Preserve Drive/Docs
        # original routes pending provider feature inspection.
        s=change_once(s,r'const-string v8, "accounts\.google\.com"','const-string v8, "www.kolhalashon.com"')
        # In the original WebView callback, Google/oauth/gsi opens a custom tab.
        # Keep the existing branch check but consume that action without launch.
        begin=s.index('.method public final shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z')
        end=s.index('.end method',begin)
        method=s[begin:end]
        assert method.count('startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V')==1
        method=change_once(method,r'    :cond_2\n    :goto_0\n.*?    return v2\s*$', '    :cond_2\n    :goto_0\n    return v2\n')
        s=s[:begin]+method+s[end:]; f.write_text(s)
        # Original bridge class retained but its callable entry becomes inert
        # to prevent a future accidentally restored JS bridge from triggering auth.
        f=root/'smali/C2/e.smali';s=f.read_text()
        s=change_once(s,r'(\.method public signIn\(Ljava/lang/String;\)V).*?\.end method',r'\1\n    .locals 0\n    return-void\n.end method')
        f.write_text(s)
        # A provider page may unconditionally initialize the Google widget. Serve
        # an inert UI compatibility stub, never collect credentials or invoke a
        # success/failure callback. Existing original interception is limited to
        # Google's exact GIS client resource.
        stub=b"""/* Shomer: Google sign-in is not available in this app. */
(function () {
  'use strict';
  const inactive = function () {};
  const id = {
    initialize: inactive, renderButton: function (node) {
      if (node && node.style) { node.style.display = 'none'; }
    }, prompt: inactive, cancel: inactive, disableAutoSelect: inactive,
    revoke: inactive
  };
  window.google = window.google || {};
  window.google.accounts = window.google.accounts || {};
  window.google.accounts.id = id;
})();
"""
        (root/'assets/gsi_native.js').write_bytes(stub)
        # Raw-resource rebuild leaves original binary resources and manifest
        # intact; use only the newly assembled dex and inert asset.
        subprocess.run(['java','-jar',tool,'b','--no-apk','-f',str(root)],check=True)
        dex=(root/'build/apk/classes.dex').read_bytes()
        assert b'AndroidGoogleSignIn\0' not in dex
        assert b'AndroidPdfViewer\0' in dex and b'AndroidBlobDownload\0' in dex
        with zipfile.ZipFile(a.apk) as src,zipfile.ZipFile(a.out,'w') as out:
            for e in src.infolist():
                if re.fullmatch(r'META-INF/(MANIFEST\.MF|[^/]+\.(SF|RSA|DSA|EC))',e.filename,re.I):continue
                out.writestr(copy.copy(e),dex if e.filename=='classes.dex' else stub if e.filename=='assets/gsi_native.js' else src.read(e.filename))
        with zipfile.ZipFile(a.apk) as src,zipfile.ZipFile(a.out) as out:
            assert out.testzip() is None
            assert {n for n in out.namelist() if src.read(n)!=out.read(n)}=={'classes.dex','assets/gsi_native.js'}
        print('PASS: native Google bridge removed, credential entry inactive, Google custom-tab path consumed, inert widget stub; only DEX and Google widget asset modified.')
        print(sha(a.out),a.out.stat().st_size)
if __name__=='__main__':main()
