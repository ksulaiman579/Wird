"""Fill missing dua/adhkar translations from HadeethEnc (hadeethenc.com) where its hadith is the
same dua, complete, not much longer than our Arabic (<=1.6x), the right morning/evening form, and
fully translated (no dhikr left in Arabic). 9 rows. Data: tool/data_src/round10/hadeethenc_fill.json."""
import json
fill = json.load(open('tool/data_src/round10/hadeethenc_fill.json', encoding='utf-8'))
n = 0
for path, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    d = json.load(open(path, encoding='utf-8'))
    rows = ([(x['id'], x) for c in d['categories'] for x in c['duas']] if 'categories' in d
            else [(f'{k}:{x["id"]}', x) for k in ('morning', 'evening') for x in d[k]])
    for key, x in rows:
        for L, v in fill.get(key, {}).items():
            if not x.get('translations', {}).get(L, '').strip():
                x.setdefault('translations', {})[L] = v['text']; n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
print('filled', n)
