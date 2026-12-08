"""Urdu from the official Haramain Urdu Hisn al-Muslim, transcribed from page images
(tool/data_src/haramain_ur/transcribed.json, with printed page numbers)."""
import json
t = json.load(open('tool/data_src/haramain_ur/transcribed.json', encoding='utf-8'))
n = 0
for path, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    d = json.load(open(path, encoding='utf-8'))
    rows = ([(x['id'], x) for c in d['categories'] for x in c['duas']] if 'categories' in d
            else [(f'{k}:{x["id"]}', x) for k in ('morning', 'evening') for x in d[k]])
    for key, x in rows:
        v = t.get(key)
        if v and not x.get('translations', {}).get('ur', '').strip():
            x.setdefault('translations', {})['ur'] = v['text']; n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
print('filled', n)
