"""Round 10: Gemini sourced 32 of the 108 removed translations. Checked against our Arabic:
9 rejected (ml hm-92 x3 still the hm-72 text with 'gives life and death'; hi hm-160, hi/bn hm-162,
bn hm-67, bn hm-179, hi hm-19 still missing the second dua or the closing clauses).
The ml Ayat al-Kursi / Quls keep the book's source bracket but lose the 'recite after every
prayer' note, which belongs to the post-prayer chapter."""
import json, re
REJECT = {('hm-92', 'ml'), ('morning:hm-92', 'ml'), ('evening:hm-92', 'ml'), ('hm-160', 'hi'),
          ('hm-162', 'hi'), ('hm-162', 'bn'), ('hm-67', 'bn'), ('hm-179', 'bn'), ('hm-19', 'hi')}
NOTE = re.compile(r'\s*\[(എല്ലാ നമസ്കാരത്തിന്റേയും പിറകെ ഇത് ചൊല്ലുക|ഇവ മൂന്നും നമസ്കാര ശേഷം ഓതുക)\]')
rep = json.load(open('tool/data_src/round10/dua_replacements.json', encoding='utf-8'))
n = 0
for path, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    d = json.load(open(path, encoding='utf-8'))
    rows = ([(x['id'], x) for c in d['categories'] for x in c['duas']] if 'categories' in d
            else [(f'{k}:{x["id"]}', x) for k in ('morning', 'evening') for x in d[k]])
    for key, x in rows:
        for L, v in rep.get(key, {}).items():
            t = (v.get('text') or '').strip()
            if t and (key, L) not in REJECT:
                x.setdefault('translations', {})[L] = NOTE.sub('', t).strip(); n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
print('imported', n)
