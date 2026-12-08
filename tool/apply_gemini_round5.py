"""Round 5 (Gemini): the 9 ml/ur duas that came in as pointers, now the real text from each
language's Hisnul book; Bengali summaries for the 40 Hadith."""
import json
D = 'tool/data_src/round5/'
fix = json.load(open(D + 'dua_fixes.json', encoding='utf-8')); n = 0
_h = json.load(open('assets/data/hisnul_muslim.json', encoding='utf-8'))
HISNUL_AR = {x['id']: x['arabic'] for c in _h['categories'] for x in c['duas']}
for path, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    d = json.load(open(path, encoding='utf-8'))
    rows = [x for c in d['categories'] for x in c['duas']] if 'categories' in d else d['morning'] + d['evening']
    for x in rows:
        for lang, items in fix.items():
            t = items.get(x['id'], {}).get('text', '').strip()
            # adhkar: only where the wording is the same as Hisnul (hm-92 differs; round 4 covers it)
            if t and (ind == 1 or x['arabic'] == HISNUL_AR.get(x['id'])):
                x.setdefault('translations', {})[lang] = t; n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
p = 'assets/data/hadith_nawawi_summary.json'; sm = json.load(open(p, encoding='utf-8'))
for x in json.load(open(D + 'summaries_bn.json', encoding='utf-8')):
    if x['summary'].strip():
        sm.setdefault(str(x['id']), {})['bn'] = x['summary'].strip()
json.dump(sm, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('dua rows', n, 'bn summaries', sum('bn' in v for v in sm.values()))
