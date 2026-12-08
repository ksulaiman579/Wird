"""Round 13 (Gemini): 5 of 23 Malayalam duas. Trimmed, never reworded: each text is cut where the
source's narration/reward commentary or reference starts (kanzululoom prints the dua, then the
hadith about its reward, then the reference). hm-216: the book's no. 97 is the same words in the
evening chapter, printed twice with an '[evening, 3 times]' note that does not belong to hm-216
(said when stopping at a place); one copy kept, note removed."""
import json, re
r = json.load(open('tool/data_src/round13/ml_round13.json', encoding='utf-8'))
CUT = {'morning:hm-78': '(തി൪മിദി', 'evening:hm-80': 'അനസില്‍(റ) നിന്നും നിവേദനം',
       'evening:hm-81': 'നബി (സ്വ) അരുളി', 'evening:hm-90': '(സ്വഹീഹ് ജാമിഅ്'}
out = {}
for k, mark in CUT.items():
    out[k] = r[k]['text'].split(mark, 1)[0].strip()
t = re.sub(r'\s*\[വൈകുന്നേരം മൂന്ന് തവണ ചൊല്ലുക\]', '', r['hm-216']['text']).strip()
h = len(t) // 2
out['hm-216'] = t[:h].strip() if t[:h].strip() == t[h:].strip() else t
n = 0
for path, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    d = json.load(open(path, encoding='utf-8'))
    rows = ([(x['id'], x) for c in d['categories'] for x in c['duas']] if 'categories' in d
            else [(f'{k}:{x["id"]}', x) for k in ('morning', 'evening') for x in d[k]])
    for key, x in rows:
        if key in out and not x.get('translations', {}).get('ml', '').strip():
            x.setdefault('translations', {})['ml'] = out[key]; n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
for k, v in out.items():
    print(k, '|', v[-90:])
print('filled', n)
