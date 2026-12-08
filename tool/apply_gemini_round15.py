"""Round 15 (Gemini): the last 13 Malayalam duas, assembled from published Malayalam wording
(the IslamHouse Malayalam Hisn al-Muslim, kanzululoom.com, QuranEnc/HadeethEnc), with small
connecting parts composed by Gemini. Checked against our Arabic and English.
One change: hm-106 uses the book's own clearer phrase for سبحان الله ('അല്ലാഹു എത്ര പരിശുദ്ധന്',
no. 236) instead of 'അല്ലാഹുവിനെ ഞാൻ പരിശുദ്ധനാക്കുന്നു', which can read as 'I make Allah pure'.
Rows marked composed/evening-adapted/misprint-fixed are NOT from a single published text and are
listed in tool/data_src/round15/REVIEW_LIST.md for a qualified Malayalam reviewer."""
import json
r = json.load(open('tool/data_src/round15/ml_round15.json', encoding='utf-8'))
r['hm-106']['text'] = r['hm-106']['text'].replace('അല്ലാഹുവിനെ ഞാൻ പരിശുദ്ധനാക്കുന്നു', 'അല്ലാഹു എത്ര പരിശുദ്ധന്')
n = 0
for path, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    d = json.load(open(path, encoding='utf-8'))
    rows = ([(x['id'], x) for c in d['categories'] for x in c['duas']] if 'categories' in d
            else [(f'{k}:{x["id"]}', x) for k in ('morning', 'evening') for x in d[k]])
    for key, x in rows:
        v = r.get(key)
        if v and v['text'].strip() and not x.get('translations', {}).get('ml', '').strip():
            x.setdefault('translations', {})['ml'] = v['text'].strip(); n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
lines = ['# Malayalam duas to review (round 15)', '',
         'Assembled from published Malayalam wording; parts not from one published text are listed.',
         'A qualified Malayalam reviewer should confirm these before release.', '']
for k, v in r.items():
    if v['method'] != 'published':
        lines.append(f"- **{k}** ({v['method']}): composed parts: {', '.join(v.get('composed_parts') or []) or 'none (joined published phrases)'}")
open('tool/data_src/round15/REVIEW_LIST.md', 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
print('filled', n, '| to review', sum(v['method'] != 'published' for v in r.values()))
