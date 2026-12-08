"""Gemini check round 3 (2026-12-05): ur/hi/ml/fil dua translations + 2 Urdu titles, checked before import.

Sources: tool/data_src/duas_<lang>_book.json (copied from each language's Hisn al-Muslim, matched by meaning).
Left out (shown in English instead), because one text was given to different items:
  ur hm-138/193 and hm-141/142/143; hi and fil hm-70/76/99.
Empty rows (book misprint or not in the book) are skipped too: ur hm-26/118/203, hi hm-21/220.
"""
import json, os
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
src = lambda n: json.load(open(os.path.join(ROOT, 'tool', 'data_src', n), encoding='utf-8'))
SKIP = {'ur': {'hm-138', 'hm-193', 'hm-141', 'hm-142', 'hm-143'},
        'hi': {'hm-70', 'hm-76', 'hm-99'}, 'fil': {'hm-70', 'hm-76', 'hm-99'}, 'ml': set()}
p = os.path.join(ROOT, 'assets', 'data', 'hisnul_muslim.json')
d = json.load(open(p, encoding='utf-8'))
duas = {x['id']: x for c in d['categories'] for x in c['duas']}
for l, skip in SKIP.items():
    n = 0
    for r in src(f'duas_{l}_book.json'):
        t = r['text'].strip()
        if t and r['id'] not in skip:
            duas[r['id']].setdefault('translations', {})[l] = t; n += 1
    print(l, n)
json.dump(d, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
q = os.path.join(ROOT, 'assets', 'data', 'dua_title_l10n.json')
T = json.load(open(q, encoding='utf-8'))
for cid, e in src('ur_titles_fix.json').items():
    T[cid]['ur'] = e['text'].strip().rstrip('.۔')
with open(q, 'w', encoding='utf-8', newline='\n') as f:
    json.dump(T, f, ensure_ascii=False, indent=2); f.write('\n')
print('ur titles fixed')
