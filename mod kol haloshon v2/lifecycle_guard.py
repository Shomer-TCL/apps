"""Narrow upstream null background-playback guard.

The exact frozen original has a TRUE constructor default. Settings' absent
background_play entry yields null on Activity result and is subsequently
unboxed by MediaWebView during visibility changes. Keep the last explicitly
known setting instead, and pass real visibility through if the WebView field
is not initialized. No endpoint, player or explicit true/false policy change.
"""
import hashlib,re
from pathlib import Path

MAIN='com/khl/www2/MainActivity.smali'
WEB='com/khl/www2/MediaWebView.smali'
MAIN_METHOD='onActivityResult(IILandroid/content/Intent;)V'
WEB_METHOD='onWindowVisibilityChanged(I)V'
BACK_METHOD='onKeyPreIme(ILandroid/view/KeyEvent;)Z'
TARGETS={MAIN:(MAIN_METHOD,),WEB:(BACK_METHOD,WEB_METHOD)}

def split_method(text,signature):
    m=list(re.finditer(r'^\.method[^\n]* '+re.escape(signature)+r'\n.*?^\.end method$',text,re.M|re.S))
    assert len(m)==1,signature
    match=m[0];return text[:match.start()],match.group(),text[match.end():]

def replace_once(text,old,new):
    assert text.count(old)==1,old
    return text.replace(old,new,1)

def digest(data):return hashlib.sha256(data).hexdigest()
def hashes(root):
    return {p.relative_to(root).as_posix():digest(p.read_bytes()) for p in root.rglob('*.smali')}

def patch(root):
    smali=root/'smali';before=hashes(smali)
    f=smali/MAIN;s=f.read_text();left,method,right=split_method(s,MAIN_METHOD)
    assert 'const-string p2, "background_play"' in method
    assert method.count('iput-object p1, p0, Lcom/khl/www2/MainActivity;->R:Ljava/lang/Boolean;')==1
    assert ':cond_0\n    return-void' in method
    method=replace_once(method,
        '    check-cast p1, Ljava/lang/Boolean;\n\n    iput-object p1, p0, Lcom/khl/www2/MainActivity;->R:Ljava/lang/Boolean;',
        '    check-cast p1, Ljava/lang/Boolean;\n\n    if-eqz p1, :cond_0\n\n    iput-object p1, p0, Lcom/khl/www2/MainActivity;->R:Ljava/lang/Boolean;')
    f.write_text(left+method+right)
    f=smali/WEB;s=f.read_text();left,method,right=split_method(s,WEB_METHOD)
    method=replace_once(method,
        '    iget-object v0, p0, Lcom/khl/www2/MediaWebView;->o:Ljava/lang/Boolean;\n\n    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z',
        '    iget-object v0, p0, Lcom/khl/www2/MediaWebView;->o:Ljava/lang/Boolean;\n\n    if-eqz v0, :shomer_normal_visibility\n\n    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z')
    method=replace_once(method,
        '    if-nez v0, :cond_0\n\n    invoke-super {p0, p1}, Landroid/webkit/WebView;->onWindowVisibilityChanged(I)V',
        '    if-nez v0, :cond_0\n\n    :shomer_normal_visibility\n    invoke-super {p0, p1}, Landroid/webkit/WebView;->onWindowVisibilityChanged(I)V')
    assert BACK_METHOD not in left+method+right
    # Only the dedicated app WebView receives this override. It delegates
    # ordinary/non-owned Back to the exact original superclass callback.
    pre_ime=""".method public final onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 1

    invoke-static {p0, p1, p2}, Lcom/shomer/kolh2/nativeui/Shell;->handlePreIme(Landroid/webkit/WebView;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :shomer_preime_super

    return v0

    :shomer_preime_super
    invoke-super {p0, p1, p2}, Landroid/webkit/WebView;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

"""
    f.write_text(left+pre_ime+method+right)
    after=hashes(smali);assert set(before)==set(after)
    assert {name for name in before if before[name]!=after[name]}==set(TARGETS)
    print('PASS exact lifecycle source edits limited to two smali files (two guards and one dedicated pre-IME Back override); all other original files unchanged')

def verify_roundtrip(patched,decoded):
    """After reassembly/redecode, all original classes and every non-target
    method must still match. Assembler renumbering of jump labels is allowed
    only inside the two narrowly patched methods."""
    a,b=patched/'smali',decoded/'smali'
    ah,bh=hashes(a),hashes(b);assert set(ah)==set(bh)
    changed={name for name in ah if ah[name]!=bh[name]}
    assert changed<=set(TARGETS),sorted(changed-set(TARGETS))[:8]
    for file,signatures in TARGETS.items():
        pa=(a/file).read_text();va=(b/file).read_text()
        for signature in signatures:
            pl,pm,pr=split_method(pa,signature)
            vl,vm,vr=split_method(va,signature)
            pa=pl+pr;va=vl+vr
            # Map labels to target instruction ordinal, not arbitrary
            # assembler-assigned names or duplicate labels at the same PC.
            def normal(m):
                lines=[];targets={}
                for line in m.splitlines():
                    line=line.strip()
                    if not line or line.startswith('#'):continue
                    if re.fullmatch(r':[A-Za-z0-9_]+',line):targets[line]=len(lines)
                    else:lines.append(line)
                def rename(x):
                    label=x.group()
                    return '@pc'+str(targets[label]) if label in targets else label
                return [re.sub(r'(?<![A-Za-z0-9_]):[A-Za-z0-9_]+',rename,line) for line in lines]
            assert normal(pm)==normal(vm),(file,signature)
        assert pa==va,file
    print('PASS reassembled original engine round-trip: all classes/methods bytecode text unchanged except two verified guards and one dedicated pre-IME Back override')
