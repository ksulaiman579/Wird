"""Download the recitation test set uploaded to Supabase Storage (bucket recitation-eval).
Reading needs the service_role key, kept OUT of the repo: put it in the env var
WIRD_SUPABASE_SERVICE_KEY or in %TEMP%/claude/wirdtool/sk.txt.
Usage: python tool/fetch_recordings.py [outdir]
"""
import json, os, sys, urllib.request
URL = 'https://ylimsmydocpqzprnmzpj.supabase.co'
key = os.environ.get('WIRD_SUPABASE_SERVICE_KEY') or open(os.path.join(os.environ['TEMP'], 'claude', 'wirdtool', 'sk.txt')).read().strip()
H = {'apikey': key, 'Authorization': 'Bearer ' + key}
out = sys.argv[1] if len(sys.argv) > 1 else 'tool/downloads/recordings'
os.makedirs(out, exist_ok=True)
req = urllib.request.Request(f'{URL}/storage/v1/object/list/recitation-eval', data=json.dumps({'prefix': '', 'limit': 10000}).encode(),
                             headers={**H, 'Content-Type': 'application/json'})
names = [o['name'] for o in json.load(urllib.request.urlopen(req))]
new = 0
for n in names:
    p = os.path.join(out, n)
    if os.path.exists(p):
        continue
    data = urllib.request.urlopen(urllib.request.Request(f'{URL}/storage/v1/object/recitation-eval/{n}', headers=H)).read()
    open(p, 'wb').write(data); new += 1
print(len(names), 'files in bucket,', new, 'new ->', out)
