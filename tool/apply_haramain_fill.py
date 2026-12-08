"""Fill missing dua/adhkar translations from Hisn al-Muslim on risala.prh.gov.sa (General Presidency
of the Two Holy Mosques), web editions: hi /hi/contents/134, bn /bn/contents/44, tl /tl/contents/1481.
Each of our duas was matched to the edition's own Arabic (every ((...)) part, >=0.7 trigram overlap,
parts joined in our Arabic's order). Footnote numbers stuck to words are removed.
Match data: tool/data_src/haramain/*_match.json."""
import json, re
clean = lambda t: re.sub(r'(?<=[^\d\s])\d{1,3}(?=[\s,.;:!?”")\]]|$)', '', t).strip()
fill = {L: json.load(open(f'tool/data_src/haramain/haramain_{L}_match.json', encoding='utf-8')) for L in ('hi', 'bn', 'fil')}
n = 0
for path, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    d = json.load(open(path, encoding='utf-8'))
    rows = ([(x['id'], x) for c in d['categories'] for x in c['duas']] if 'categories' in d
            else [(f'{k}:{x["id"]}', x) for k in ('morning', 'evening') for x in d[k]])
    for key, x in rows:
        for L, m in fill.items():
            v = m.get(key)
            if v and v['ok'] and v['text'] and not x.get('translations', {}).get(L, '').strip():
                x.setdefault('translations', {})[L] = clean(v['text']); n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
print('filled', n)
