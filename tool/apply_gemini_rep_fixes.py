"""Repeat counts flagged by the Gemini check (2026-12-04), checked by hand against the text.

- hm-195: Ibn Umar counted the dua 100 times in one sitting -> 100.
- hm-236: the whole dhikr at Safa is said three times -> 3.
- hm-243: Bismillah 3 times, then the dua itself seven times -> 7 (the counter is for the dua).
hm-217 (three takbirs inside the text), hm-66/106/114/138 (count is for part of it or an action) stay 1.
"""
import json, os
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FIX = {'hm-195': 100, 'hm-236': 3, 'hm-243': 7}
p = os.path.join(ROOT, 'assets/data/hisnul_muslim.json')
d = json.load(open(p, encoding='utf-8')); n = 0
for c in d['categories']:
    for x in c['duas']:
        if x['id'] in FIX and x.get('repetitions') != FIX[x['id']]:
            x['repetitions'] = FIX[x['id']]; n += 1
json.dump(d, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(n, 'changes')
