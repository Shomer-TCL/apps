#!/usr/bin/env python3
"""Rebuild a specific owner-supplied Kol Halashon 2.53 APK, package identity only.
Input and tool digests are pinned. Output is unsigned; align/sign separately.
No network access, original assets and resource IDs preserved.
"""
import argparse
import copy
import hashlib
import os
from pathlib import Path
import struct
import subprocess
import tempfile
import zipfile

BASE_SHA = '6acf66f5a27e2e5298b95694ba87676b12be8dd3a888e132d449d7217cfa6305'
TOOL_SHA = 'dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423'
OLD = 'com.android.cts.khl.kiosk'
NEW = 'com.shomer.kolh'
OLD_PATH = '/data/data/com.khl.kiosk/databases/'
NEW_PATH = '/data/data/com.shomer.kolh/databases/'
SIGNATURES = {'META-INF/MANIFEST.MF','META-INF/CERT.SF','META-INF/CERT.RSA'}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def chunks(data, begin, end):
    while begin < end:
        kind, head, size = struct.unpack_from('<HHI', data, begin)
        require(8 <= head <= size and begin + size <= end, 'invalid chunk bounds')
        yield begin, kind, head, size
        begin += size
    require(begin == end, 'chunk length mismatch')


def patch_manifest(raw):
    d = bytearray(raw)
    kind, header, size = struct.unpack_from('<HHI', d)
    require(kind == 3 and size == len(d), 'unexpected binary manifest')
    count = 0
    for base, kind, head, size in chunks(d, header, len(d)):
        if kind != 1:
            continue
        n, styles, flags, strings, _ = struct.unpack_from('<5I', d, base + 8)
        require(flags & 0x100 == 0 and styles == 0, 'expected unstyled UTF-16 pool')
        for i in range(n):
            offset = struct.unpack_from('<I', d, base + head + i*4)[0]
            pos = base + strings + offset
            length = struct.unpack_from('<H', d, pos)[0]
            if length != len(OLD):
                continue
            record = struct.pack('<H', length) + OLD.encode('utf-16le') + b'\0\0'
            if d[pos:pos+len(record)] != record:
                continue
            replacement = struct.pack('<H', len(NEW)) + NEW.encode('utf-16le') + b'\0\0'
            d[pos:pos+len(record)] = replacement.ljust(len(record), b'\0')
            count += 1
    require(count == 1 and len(d) == len(raw), 'unexpected manifest package occurrence')
    return bytes(d)


def patch_resources(raw):
    d = bytearray(raw)
    kind, header, size = struct.unpack_from('<HHI', d)
    require(kind == 2 and size == len(d), 'unexpected resource table')
    count = 0
    for base, kind, head, size in chunks(d, header, len(d)):
        if kind != 0x0200:
            continue
        require(head >= 268 and struct.unpack_from('<I', d, base+8)[0] == 0x7f, 'unexpected resource package')
        pos = base + 12
        require(d[pos:pos+256] == OLD.encode('utf-16le').ljust(256,b'\0'), 'unexpected resource package name')
        d[pos:pos+256] = NEW.encode('utf-16le').ljust(256,b'\0')
        count += 1
    require(count == 1 and len(d) == len(raw), 'unexpected resource package count')
    return bytes(d)


def replace_exact(path, source, dest, count):
    s = path.read_bytes()
    require(s.count(source) == count, f'unexpected occurrence in {path.name}')
    path.write_bytes(s.replace(source, dest))


def dex_strings(data):
    require(data[:8] == b'dex\n035\0', 'expected DEX version 035')
    require(hashlib.sha1(data[32:]).digest() == data[12:32], 'DEX SHA-1 header mismatch')
    import zlib
    require(zlib.adler32(data[12:]) & 0xffffffff == struct.unpack_from('<I',data,8)[0], 'DEX Adler-32 mismatch')
    count, base = struct.unpack_from('<II', data, 56)
    result = set()
    for i in range(count):
        pos = struct.unpack_from('<I', data, base+4*i)[0]
        while data[pos] & 128:
            pos += 1
        pos += 1
        result.add(data[pos:data.index(0,pos)])
    return result


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('original', type=Path)
    p.add_argument('apktool', type=Path)
    p.add_argument('output', type=Path)
    a = p.parse_args()
    original, tool, output = map(Path.resolve,(a.original,a.apktool,a.output))
    require(original != output and not output.exists(), 'refusing to overwrite input or output')
    require(digest(original) == BASE_SHA, 'wrong original APK bytes')
    require(digest(tool) == TOOL_SHA, 'wrong apktool bytes')
    with tempfile.TemporaryDirectory(prefix='kolh-package-') as tmp:
        tmp = Path(tmp)
        decoded = tmp/'decoded'
        cmd = ['java','-jar',str(tool)]
        subprocess.run(cmd+['d','-f','-r',str(original),'-o',str(decoded)],check=True)
        app = decoded/'smali/com/khl/kiosk'
        for name,count in [('MyApp.smali',9), ('DataBaseHelper.smali',1)]:
            replace_exact(app/name,OLD_PATH.encode(),NEW_PATH.encode(),count)
        replace_exact(app/'BuildConfig.smali',b'APPLICATION_ID:Ljava/lang/String; = "com.khl.kiosk"',b'APPLICATION_ID:Ljava/lang/String; = "com.shomer.kolh"',1)
        # Apktool's raw-resources decode defaults to 23; keep the source's 9.
        replace_exact(decoded/'apktool.yml',b'minSdkVersion: 23',b'minSdkVersion: 9',1)
        subprocess.run(cmd+['b','--no-apk','-f',str(decoded)],check=True)
        dex = (decoded/'build/apk/classes.dex').read_bytes()
        with zipfile.ZipFile(original) as src:
            old_strings = dex_strings(src.read('classes.dex'))
            new_strings = dex_strings(dex)
            expected_old = {s for s in old_strings if s.startswith(OLD_PATH.encode())} | {b'com.khl.kiosk'}
            expected_new = {s.replace(OLD_PATH.encode(), NEW_PATH.encode()) if s != b'com.khl.kiosk' else NEW.encode() for s in expected_old}
            # Apktool drops the original unused D8 compiler marker (not in any smali).
            markers = {s for s in old_strings if s.startswith(b'~~D8') and hashlib.sha256(s).hexdigest() == '910c0d9894246f0f62110a7ac2753ba25b249eec98a40d077a11292f2d0c311b'}
            require(len(markers) == 1 and len(expected_old) == 5 and old_strings-new_strings == expected_old | markers and new_strings-old_strings == expected_new,'unexpected DEX string changes')
            replacements = {'AndroidManifest.xml':patch_manifest(src.read('AndroidManifest.xml')),
                            'resources.arsc':patch_resources(src.read('resources.arsc')),
                            'classes.dex':dex}
            names = src.namelist()
            require(len(names)==len(set(names)) and SIGNATURES.issubset(names) and set(replacements).issubset(names),'unexpected ZIP inventory')
            candidate = tmp/'unsigned.apk'
            with zipfile.ZipFile(candidate,'w') as dst:
                for entry in src.infolist():
                    if entry.filename not in SIGNATURES:
                        dst.writestr(copy.copy(entry),replacements.get(entry.filename,src.read(entry.filename)))
            with zipfile.ZipFile(candidate) as dst:
                require(dst.testzip() is None,'bad output ZIP CRC')
                require(set(dst.namelist()) == set(names)-SIGNATURES,'unexpected output entries')
                for name in dst.namelist():
                    require(dst.read(name) == replacements.get(name,src.read(name)),f'entry differs: {name}')
                # Independent smali round trip: all methods/classes, including untouched code.
                check = tmp/'check'
                subprocess.run(cmd+['d','-f','-r',str(candidate),'-o',str(check)],check=True)
                a_smali = decoded/'smali'
                b_smali = check/'smali'
                a_paths = {f.relative_to(a_smali) for f in a_smali.rglob('*.smali')}
                b_paths = {f.relative_to(b_smali) for f in b_smali.rglob('*.smali')}
                require(a_paths==b_paths,'unexpected classes after rebuild')
                # DEX assembly omits two explicit boolean default-false static
                # values; VM initialization is identical. Require exact evidence.
                defaults = {
                    'android/support/v4/view/ViewCompat$ICSViewCompatImpl.smali': b'.field static accessibilityDelegateCheckFailed:Z = false',
                    'android/support/v4/view/ViewPager.smali': b'.field private static final USE_CACHE:Z = false',
                }
                for path in sorted(a_paths):
                    expected = (a_smali/path).read_bytes()
                    field = defaults.get(path.as_posix())
                    if field is not None:
                        require(expected.count(field)==1,'missing known default field')
                        expected = expected.replace(field,field.removesuffix(b' = false'))
                    require(expected==(b_smali/path).read_bytes(),f'round-trip changed smali: {path}')
        # Copy only the verified candidate to its requested new path.
        with output.open('xb') as out:
            out.write(candidate.read_bytes())
    print(f'Unsigned candidate SHA-256 {digest(output)} ({output.stat().st_size} bytes)')


if __name__=='__main__':
    main()
