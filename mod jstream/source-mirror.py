"""Generate or verify the deliberately text-only decompiled modified source mirror."""
import hashlib, pathlib, shutil, sys
mode, source, mirror= sys.argv[1], pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3])
def eligible(p):
    return str(p) in ('AndroidManifest.xml','apktool.yml') or p.parts[0]=='smali' or (
        p.parts[0]=='res' and p.suffix in ('.xml','.json') and str(p)!='res/xml/the_tracker.xml')
expected={p.relative_to(source):p for p in source.rglob('*') if p.is_file() and eligible(p.relative_to(source))}
assert expected
if mode=='create':
    assert not mirror.exists()
    mirror.mkdir()
    for path, p in expected.items():
        q=mirror/path
        q.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(p,q)
elif mode!='verify':
    raise ValueError('create or verify')
actual={p.relative_to(mirror):p for p in mirror.rglob('*') if p.is_file()}
assert set(actual)==set(expected), 'unexpected or missing source mirror paths'
for path,p in expected.items():
    assert p.read_bytes()==actual[path].read_bytes(), f'source mirror drift {path}'
assert all(p.suffix in ('.xml','.smali','.yml','.json') for p in actual)
digest=hashlib.sha256()
for p in sorted(expected):
    digest.update(p.as_posix().encode()+b'\x00'+hashlib.sha256(expected[p].read_bytes()).digest())
print('PASS: exact text-only decompiled modified source mirror',len(expected),'files',digest.hexdigest())
