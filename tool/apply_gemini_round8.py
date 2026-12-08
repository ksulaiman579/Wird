"""Round 8: Gemini compared our Nawawi 40 translations with HadeethEnc (hadeethenc.com).
15 problems confirmed against our own Arabic (hi 35 was not one: our Arabic has ولا يكذبه).
Those hadith/language texts are replaced with HadeethEnc's translation of the same hadith
(free reuse with attribution). Also: Urdu 34-42 had the matn repeated after the takhrij (cut),
and Arabic summaries are now condensed from HadeethEnc's explanation_ar."""
import json, re
D = 'tool/data_src/round8/'
p = 'assets/data/hadith_nawawi_tr.json'; t = json.load(open(p, encoding='utf-8'))
for i, langs in json.load(open(D + 'hadeethenc_replacements.json', encoding='utf-8')).items():
    for L, x in langs.items():
        text = x['text'].replace('{', '').replace('}', '').strip()
        if x.get('attribution'):
            text += f" [{x['attribution']}]"
        t[i][L] = text
cut = 0
for i in map(str, range(34, 43)):
    u = t[i].get('ur', '')
    m = re.search(r'”([^“]{20,})“', u)
    if m:
        j = u.find(m.group(1)[:40], m.end())
        if j > 0:
            t[i]['ur'] = u[:j - 1].rstrip(); cut += 1
json.dump(t, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
sp = 'assets/data/hadith_nawawi_summary.json'; sm = json.load(open(sp, encoding='utf-8'))
for x in json.load(open(D + 'summaries_ar_v2.json', encoding='utf-8')):
    if x['summary'].strip():
        sm[str(x['id'])]['ar'] = x['summary'].strip()
json.dump(sm, open(sp, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('replaced 15, urdu repeats cut', cut)
