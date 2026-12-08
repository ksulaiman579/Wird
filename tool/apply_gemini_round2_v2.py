"""Gemini check round 2 redo (2026-12-04), checked before import.

- tool/data_src/bn_duas_book.json: the 153 missing Bengali dua translations, copied from the
  Bengali Hisn al-Muslim (risala_bn_hisn_almuslim.pdf), matched to our IDs by meaning.
  Spot-checked against our English (shifted hm-24/188/256-265 now line up).
- tool/data_src/dua_titles_book_v2.json: ur/hi/fil category titles + ml hm-cat-33.
  A title not in the right script (ur cat-33 came back in English) is skipped and falls back to English.
"""
import json, os
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
src = lambda n: json.load(open(os.path.join(ROOT, 'tool', 'data_src', n), encoding='utf-8'))
p = os.path.join(ROOT, 'assets', 'data', 'hisnul_muslim.json')
d = json.load(open(p, encoding='utf-8'))
bn = {r['id']: r['bn'].strip() for r in src('bn_duas_book.json')}
n = 0
for c in d['categories']:
    for x in c['duas']:
        if x['id'] in bn and 'bn' not in x.get('translations', {}):
            x.setdefault('translations', {})['bn'] = bn[x['id']]; n += 1
json.dump(d, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('bn duas added:', n)

SCRIPT = {'ur': ('؀', 'ۿ'), 'hi': ('ऀ', 'ॿ'), 'ml': ('ഀ', 'ൿ')}
def ok(l, t):
    if l not in SCRIPT: return bool(t)
    a, b = SCRIPT[l]; return any(a <= ch <= b for ch in t)
q = os.path.join(ROOT, 'assets', 'data', 'dua_title_l10n.json')
T = json.load(open(q, encoding='utf-8')); m = 0; skip = []
for cid, langs in src('dua_titles_book_v2.json').items():
    for l, e in langs.items():
        t = e['text'].strip().rstrip('.۔।').strip()
        if ok(l, t): T[cid][l] = t; m += 1
        else: skip.append((cid, l))
with open(q, 'w', encoding='utf-8', newline='\n') as f:
    json.dump(T, f, ensure_ascii=False, indent=2); f.write('\n')
print('titles added:', m, 'skipped:', skip)
