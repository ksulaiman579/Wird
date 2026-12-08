"""Round 6 (Gemini): surah name meanings in ur/hi/bn/ml/fil, and the last book/IslamHouse duas.
Footnote markers like [1] from quranenc are stripped. bn 114 set to মানবজাতি (76 and 114 both came back মানুষ)."""
import json, re
D = 'tool/data_src/round6/'
sm = {}
for L in ['ur', 'hi', 'bn', 'ml', 'fil']:
    for x in json.load(open(D + f'surahs_{L}.json', encoding='utf-8')):
        if x['meaning'].strip():
            sm.setdefault(str(x['number']), {})[L] = x['meaning'].strip()
sm['114']['bn'] = 'মানবজাতি'
json.dump(sm, open('assets/data/surah_meaning_l10n.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)

fix = json.load(open(D + 'duas_missing.json', encoding='utf-8'))
clean = lambda t: re.sub(r'\s*\[\d+\]', '', t).strip()
_h = json.load(open('assets/data/hisnul_muslim.json', encoding='utf-8'))
n = 0
for path, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    d = json.load(open(path, encoding='utf-8'))
    if 'categories' in d:
        rows = [(x['id'], x) for c in d['categories'] for x in c['duas']]
    else:
        rows = [(f'{k}:{x["id"]}', x) for k in ('morning', 'evening') for x in d[k]]
    for key, x in rows:
        for L, v in fix.get(key, {}).items():
            t = clean(v.get('text', ''))
            if t:
                x.setdefault('translations', {})[L] = t; n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
print('surahs', len(sm), 'dua rows', n)
