"""Stage 4 review (2026-11-29): write the reviewed dua references into hisnul_muslim.json.

Sources (copied into docs/wird2/review_stage4/): dua_references.json (47 approved rows) and the
Decision column of DUA_SOURCE_DIFFERENCES.md (21 rows). Run once: python tool/apply_stage4_dua_refs.py
"""
import json, os, re
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
R = os.path.join(ROOT, 'docs', 'wird2', 'review_stage4')
refs = {x['id']: x['confirmed_reference'] for x in json.load(open(os.path.join(R, 'dua_references.json'), encoding='utf-8'))['items']
        if x.get('approved') and x.get('confirmed_reference')}
for l in open(os.path.join(R, 'DUA_SOURCE_DIFFERENCES.md'), encoding='utf-8'):
    if re.match(r'\| \d+ \|', l):
        n = l.split('|')[1].strip(); dec = l.split('|')[-2]
        m = re.findall(r'Clean ref: `([^`]+)`', dec) or re.findall(r'`([^`]{25,})`', dec)
        if m:
            refs['hm-' + n] = m[0].lstrip('.').strip()
p = os.path.join(ROOT, 'assets', 'data', 'hisnul_muslim.json')
d = json.load(open(p, encoding='utf-8'))
done = 0
for c in d['categories']:
    for x in c['duas']:
        if x['id'] in refs and x.get('source') != refs[x['id']]:
            x['source'] = refs[x['id']]; done += 1
json.dump(d, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(len(refs), 'reviewed refs,', done, 'written')
