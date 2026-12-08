"""Write update.json for a release, with the sha256 of every APK.

The app refuses an update whose manifest has no checksum (audit WQA-022),
so always build the manifest with this instead of by hand.

Usage (after `flutter build apk --release --split-per-abi`):
    python tool/make_update_json.py --notes "What changed" [--out update.json]

Reads versionName/versionCode from pubspec.yaml and the APKs from
build/app/outputs/flutter-apk/. Also writes release.json: the one shared
release record for Android and the PWA (same product version and notes,
each platform with its own build number). Publish it with the release and
copy it to web/ so the PWA build carries the same identity. Upload update.json and the APKs (named
wird-<abi>.apk, plus wird.apk = the arm64 build) to the GitHub release.
"""
import argparse, datetime, hashlib, json, os, re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
APKS = os.path.join(ROOT, 'build', 'app', 'outputs', 'flutter-apk')
BASE = 'https://github.com/ksulaiman579/Wird/releases/latest/download'
ABIS = ['arm64-v8a', 'armeabi-v7a', 'x86_64']


def sha256(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--notes', required=True)
    ap.add_argument('--out', default=os.path.join(ROOT, 'update.json'))
    ap.add_argument('--channel', default='stable', choices=['test', 'beta', 'stable'])
    a = ap.parse_args()
    pub = open(os.path.join(ROOT, 'pubspec.yaml'), encoding='utf-8').read()
    name, code = re.search(r'^version:\s*([\d.]+)\+(\d+)', pub, re.M).groups()
    abis = {}
    for abi in ABIS:
        p = os.path.join(APKS, f'app-{abi}-release.apk')
        if not os.path.exists(p):
            raise SystemExit(f'missing {p} - build with --split-per-abi first')
        abis[abi] = {'url': f'{BASE}/wird-{abi}.apk', 'sha256': sha256(p), 'size': os.path.getsize(p)}
    manifest = {
        'versionCode': int(code),
        'versionName': name,
        'notes': a.notes,
        # wird.apk is the arm64 build, for devices whose ABI isn't matched.
        'apkUrl': f'{BASE}/wird.apk',
        'sha256': abis['arm64-v8a']['sha256'],
        'apks': abis,
    }
    db = open(os.path.join(ROOT, 'lib', 'core', 'db', 'database.dart'), encoding='utf-8').read()
    schema = int(re.search(r'schemaVersion\s*=>\s*(\d+)', db).group(1))
    bk = open(os.path.join(ROOT, 'lib', 'core', 'backup', 'backup_service.dart'), encoding='utf-8').read()
    backup = int(re.search(r'backupSchemaVersion\s*=\s*(\d+)', bk).group(1))
    sw = open(os.path.join(ROOT, 'web', 'pwa_cache_worker.js'), encoding='utf-8').read()
    cache = re.search(r"CACHE_NAME = '([^']+)'", sw).group(1)
    today = datetime.date.today().isoformat()
    release_id = f'{name}+{code}'
    manifest.update({'releaseId': release_id, 'channel': a.channel, 'releaseDate': today, 'dbSchema': schema})
    release = {
        'product': 'Wird', 'version': name, 'releaseId': release_id, 'channel': a.channel,
        'releaseDate': today, 'notes': a.notes,
        'data': {'dbSchema': schema, 'backupSchema': backup,
                 'note': 'Older backups (lower backupSchema) still restore; newer ones are refused.'},
        'android': {'versionCode': int(code), 'versionName': name, 'apks': abis},
        'pwa': {'buildId': release_id, 'serviceWorkerCache': cache, 'url': 'https://wird-alpha.vercel.app'},
    }
    json.dump(manifest, open(a.out, 'w', encoding='utf-8'), ensure_ascii=False, indent=2)
    rel = os.path.join(os.path.dirname(a.out), 'release.json')
    json.dump(release, open(rel, 'w', encoding='utf-8'), ensure_ascii=False, indent=2)
    print(f'wrote {a.out} and {rel} for {release_id} ({a.channel})')


if __name__ == '__main__':
    main()
