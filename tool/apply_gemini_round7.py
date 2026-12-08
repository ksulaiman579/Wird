"""Round 7 (Gemini): 99 Names meaning + explanation in ur/hi/bn/ml/fil (meanings from IslamHouse
books or QuranEnc, explanations translated from ours), 6 Filipino evening adhkar from the IslamHouse
Filipino Hisnul, Arabic summaries for the 40 Hadith (translated from ours). Sources: data_src/round7/sources.md."""
import json
D = 'tool/data_src/round7/'
p = 'assets/data/asma_ul_husna.json'; names = json.load(open(p, encoding='utf-8'))
by = {x['number']: x for x in names}
for L in ['ur', 'hi', 'bn', 'ml', 'fil']:
    for x in json.load(open(D + f'asma_{L}.json', encoding='utf-8')):
        if x['meaning'].strip():
            by[x['number']].setdefault('translations', {})[L] = {'meaning': x['meaning'].strip(), 'explanation': x['explanation'].strip()}
json.dump(names, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=2)

fix = json.load(open(D + 'duas_round7.json', encoding='utf-8')); ap = 'assets/data/adhkar_morning_evening.json'
ad = json.load(open(ap, encoding='utf-8')); n = 0
for k in ('morning', 'evening'):
    for d in ad[k]:
        for L, v in fix.get(f'{k}:{d["id"]}', {}).items():
            if v.get('text', '').strip():
                d.setdefault('translations', {})[L] = v['text'].strip(); n += 1
json.dump(ad, open(ap, 'w', encoding='utf-8'), ensure_ascii=False, indent=2)

sp = 'assets/data/hadith_nawawi_summary.json'; sm = json.load(open(sp, encoding='utf-8'))
for x in json.load(open(D + 'summaries_ar.json', encoding='utf-8')):
    if x['summary'].strip():
        sm.setdefault(str(x['id']), {})['ar'] = x['summary'].strip()
json.dump(sm, open(sp, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('names', sum(len(x.get('translations', {})) for x in names), 'adhkar', n, 'ar summaries', sum('ar' in v for v in sm.values()))
