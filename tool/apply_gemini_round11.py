"""Round 11 (Gemini, sources found by searching in each language). 27 offered; checked against our
Arabic. Rejected: dhikr left in Arabic (ml hm-23, ml hm-25, bn hm-254, bn/ml hm-255, bn hm-256),
incomplete (hi hm-22, bn hm-67, bn hm-179, bn hm-243), reward commentary or long narration added
(ml evening:hm-80, ml evening:hm-81, ur hm-243). Mechanical clean-ups only: a text printed twice in
a row keeps one copy; bn evening:hm-81 keeps the part after 'অর্থ:' (drops the transliteration) and
its footnote number. Anything still over 1.6x the English length is left out."""
import json, re
REJECT = {('hm-23', 'ml'), ('hm-25', 'ml'), ('hm-254', 'bn'), ('hm-255', 'bn'), ('hm-255', 'ml'), ('hm-256', 'bn'),
          ('hm-22', 'hi'), ('hm-67', 'bn'), ('hm-179', 'bn'), ('hm-243', 'bn'), ('hm-243', 'ur'),
          ('evening:hm-80', 'ml'), ('evening:hm-81', 'ml')}
def undouble(t):
    t = t.strip(); h = len(t) // 2
    for cut in range(h - 3, h + 4):
        a, b = t[:cut].strip(), t[cut:].strip()
        if a and a == b:
            return a
    return t
r = json.load(open('tool/data_src/round11/dua_round11.json', encoding='utf-8'))
n, skipped = 0, []
for path, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    d = json.load(open(path, encoding='utf-8'))
    rows = ([(x['id'], x) for c in d['categories'] for x in c['duas']] if 'categories' in d
            else [(f'{k}:{x["id"]}', x) for k in ('morning', 'evening') for x in d[k]])
    for key, x in rows:
        for L, v in r.get(key, {}).items():
            t = (v.get('text') or '').strip()
            if not t or (key, L) in REJECT or x.get('translations', {}).get(L, '').strip():
                continue
            t = undouble(t)
            if (key, L) == ('evening:hm-81', 'bn'):
                t = re.sub(r'\s*\d+\s*$', '', t.split('অর্থ:', 1)[1]).strip().strip('‘’ ')
            if len(t) > 1.6 * len(x['translation']):
                skipped.append((key, L)); continue
            x.setdefault('translations', {})[L] = t; n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
print('imported', n, 'skipped (too long)', skipped)
