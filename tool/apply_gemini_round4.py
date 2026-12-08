"""Round 4 (Gemini, from IslamHouse books): Nawawi 40 hadith text + summary in ur/hi/ml/fil,
and the 22 morning/evening adhkar whose wording differs from Hisnul. Sources: tool/data_src/round4/sources.md."""
import json
D = 'tool/data_src/round4/'; LANGS = ['ur', 'hi', 'ml', 'fil']

tr_p = 'assets/data/hadith_nawawi_tr.json'; tr = json.load(open(tr_p, encoding='utf-8'))
sm_p = 'assets/data/hadith_nawawi_summary.json'; sm = {}
n = 0
for L in LANGS:
    for x in json.load(open(D + f'hadith_{L}.json', encoding='utf-8')):
        i, text = str(x['id']), x['text'].strip()
        if not text:
            continue
        nar = (x.get('narrator') or '').strip()
        if nar and nar[:15] not in text:          # fil keeps the narrator apart; others have it inline
            text = nar + ' ' + text
        tr.setdefault(i, {})[L] = text; n += 1
        if (x.get('summary') or '').strip():
            sm.setdefault(i, {})[L] = x['summary'].strip()
json.dump(tr, open(tr_p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
json.dump(sm, open(sm_p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)

ad_p = 'assets/data/adhkar_morning_evening.json'; ad = json.load(open(ad_p, encoding='utf-8')); a = 0
for L in LANGS:
    for x in json.load(open(D + f'adhkar_{L}.json', encoding='utf-8')):
        if not x['text'].strip():
            continue
        s, i = x['key'].split(':')
        for d in ad[s]:
            if d['id'] == i:
                d.setdefault('translations', {})[L] = x['text'].strip(); a += 1
json.dump(ad, open(ad_p, 'w', encoding='utf-8'), ensure_ascii=False, indent=2)
print('hadith', n, 'summaries', sum(len(v) for v in sm.values()), 'adhkar', a)
