"""Malayalam morning/evening adhkar from kanzululoom.com/dikr-morning-evening/ (Kerala Salafi site,
Arabic + transliteration + Malayalam meaning with references). Matched on the page's Arabic and read
in full; only these 7 rows were confirmed (hm-255 matched a transliteration line, rejected)."""
import json
KEEP = ['hm-77', 'hm-89', 'hm-92', 'hm-93', 'morning:hm-92', 'morning:hm-93', 'evening:hm-92']
m = json.load(open('tool/data_src/haramain/kanzululoom_ml_match.json', encoding='utf-8'))
n = 0
for path, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    d = json.load(open(path, encoding='utf-8'))
    rows = ([(x['id'], x) for c in d['categories'] for x in c['duas']] if 'categories' in d
            else [(f'{k}:{x["id"]}', x) for k in ('morning', 'evening') for x in d[k]])
    for key, x in rows:
        if key in KEEP and m[key]['ok'] and not x.get('translations', {}).get('ml', '').strip():
            x.setdefault('translations', {})['ml'] = m[key]['text'].strip(); n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
print('filled', n)
