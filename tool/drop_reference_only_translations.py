"""Drop dua translations that are only a pointer or a note ("see no. 71", "whoever recites ...")
rather than the dua text. They fall back to English until the real text is sourced."""
import json
BAD = {'ml': ['hm-75', 'hm-76', 'hm-92', 'hm-100', 'hm-109', 'hm-117', 'hm-137'], 'ur': ['hm-75', 'hm-76']}
n = 0
for path in ('assets/data/hisnul_muslim.json', 'assets/data/adhkar_morning_evening.json'):
    d = json.load(open(path, encoding='utf-8'))
    lists = [x for c in d['categories'] for x in c['duas']] if 'categories' in d else d['morning'] + d['evening']
    for x in lists:
        for lang, ids in BAD.items():
            if x['id'] in ids and lang in (x.get('translations') or {}):
                del x['translations'][lang]; n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1 if 'categories' in d else 2)
print('dropped', n)
