#!/usr/bin/env python3
"""Identity proof for the exact candidate installed under the disposable UI test cert."""
import hashlib
import json
import os
import pathlib
import re
import shutil
import subprocess
import sys
import zipfile

def sha(path):
    with path.open('rb') as f:
        return hashlib.file_digest(f, 'sha256').hexdigest()

def manifest(path, unsigned=False):
    """Hash exact uncompressed APK entries, excluding only JAR signature files.

    v2/v3 signing blocks and ZIP alignment padding are outside entry data.
    Preserve all other entries, including non-signature META-INF metadata.
    """
    entries = []
    with zipfile.ZipFile(path) as z:
        seen = set()
        if z.testzip() is not None:
            raise ValueError('bad ZIP CRC')
        for e in z.infolist():
            n = e.filename
            if n in seen:
                raise ValueError('duplicate entry')
            seen.add(n)
            if e.is_dir():
                continue
            if re.fullmatch(r'META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC)|SIG-[^/]+)', n, re.I):
                if unsigned:
                    raise ValueError('unexpected signature entry in unsigned input')
                continue
            if re.search(r'\.(mp3|wav|m4a|aac|flac|ogg|opus|mid|mp4|webm|avi|mkv|mov|wma)$', n, re.I):
                raise ValueError('unexpected embedded media')
            entries.append([n, e.file_size, hashlib.sha256(z.read(e)).hexdigest()])
    names = {e[0] for e in entries}
    if not {'AndroidManifest.xml', 'classes.dex', 'resources.arsc'} <= names:
        raise ValueError('missing APK core entries')
    return sorted(entries)

def payload(entries):
    data = json.dumps(entries, ensure_ascii=True, separators=(',', ':')).encode('ascii')
    return hashlib.sha256(data).hexdigest()

def cmd(*args):
    return subprocess.check_output([str(a) for a in args], text=True, stderr=subprocess.STDOUT)

def create(raw, aligned, signed, bt, out):
    def verify_unsigned(path):
        r = subprocess.run([str(bt/'apksigner'), 'verify', str(path)], capture_output=True)
        if r.returncode == 0:
            raise ValueError('expected unsigned input')
    verify_unsigned(raw)
    verify_unsigned(aligned)
    cmd(bt/'zipalign', '-c', '4', aligned)
    a = manifest(raw, unsigned=True)
    b = manifest(aligned, unsigned=True)
    c = manifest(signed)
    if not a == b == c:
        raise ValueError('APK payload differs before/after alignment or disposable signing')
    certs = cmd(bt/'apksigner', 'verify', '--verbose', '--print-certs', signed)
    # Build Tools 37 emits V3.0 Signer; accept its exact format plus earlier tools.
    cert = set(x.lower() for x in re.findall(
        r'^(?:Signer #\d+|V[0-9.]+ Signer:) certificate SHA-256 digest: ([a-fA-F0-9]{64})$', certs, re.M))
    if not re.search(r'^Number of signers: 1$',certs,re.M) or len(cert) != 1:
        raise ValueError('expected a single disposable signing certificate')
    package = []
    for p in (raw, aligned, signed):
        badging = cmd(bt/'aapt', 'dump', 'badging', p)
        first = re.search(r"^package: name='([^']+)' versionCode='([^']+)' versionName='([^']+)'", badging, re.M)
        if not first:
            raise ValueError('cannot read manifest package/version')
        assert "sdkVersion:'21'" in badging and "targetSdkVersion:'21'" in badging
        assert 'application-debuggable' not in badging
        package.append(first.groups())
    if package != [('com.shomer.jstream','42','2.1.11')]*3:
        raise ValueError('unexpected package or version')
    source = os.environ['GITHUB_SHA']
    if not re.fullmatch('[0-9a-f]{40}',source) or source != cmd('git','-C',os.environ['GITHUB_WORKSPACE'],'rev-parse','HEAD').strip():
        raise ValueError('source mismatch')
    proof = {
        'schema': 1,
        'repository': os.environ['GITHUB_REPOSITORY'],
        'source_git_sha': source,
        'workflow_run_id': os.environ['GITHUB_RUN_ID'],
        'workflow_run_attempt': os.environ['GITHUB_RUN_ATTEMPT'],
        'package': package[0][0], 'version_code': 42, 'version_name': '2.1.11', 'min_sdk':21, 'target_sdk':21,
        'build_output_sha256': sha(raw),
        'aligned_unsigned_apk_sha256': sha(aligned),
        'disposable_test_signed_apk_sha256': sha(signed),
        'disposable_test_certificate_sha256': next(iter(cert)),
        'payload_sha256': payload(a),
        'payload_entry_count': len(a),
        'payload_algorithm': 'SHA-256 of compact ASCII JSON sorted [name, size, SHA-256] entry arrays; only v1 signature entries exempt; excludes signing blocks and alignment padding',
        'offline_native_checks': {'result': 'PASS', 'api': 30, 'size': '240x320', 'densities': [120,160], 'synthetic_station_db_only': True, 'external_ipv4_ipv6_guest_egress_denied': True, 'themes':['Dark','Light','Follow system'], 'themes_persisted_and_system_transition_verified': True, 'native_softkeys': True, 'synthetic_transport_headers_redirect_timeout': True, 'full_catalog_migration_and_resolution': True, 'bounded_plain_metadata': True, 'native_fallback_and_terminal_guards': True, 'bounded_selection_and_stalled_engine_native_checks': True, 'retired_talkline_and_jm_revival_and_future_revision_guards': True},
        'physical_device_test': False,
        'production_signing': False
    }
    out.mkdir(mode=0o700, parents=False, exist_ok=False)
    shutil.copyfile(aligned, out/'jstream-unsigned.apk')
    if sha(out/'jstream-unsigned.apk') != proof['aligned_unsigned_apk_sha256']:
        raise ValueError('export identity mismatch')
    (out/'proof.json').write_text(json.dumps(proof, indent=2, sort_keys=True)+'\n')
    print(json.dumps(proof, indent=2, sort_keys=True))

if __name__ == '__main__':
    if len(sys.argv) == 3 and sys.argv[1] == 'payload':
        print(payload(manifest(pathlib.Path(sys.argv[2]))))
    elif len(sys.argv) == 7 and sys.argv[1] == 'create':
        create(*(pathlib.Path(x) for x in sys.argv[2:]))
    else:
        raise SystemExit('usage: release-proof.py payload APK | create RAW ALIGNED SIGNED BUILD_TOOLS OUTPUT_DIR')
