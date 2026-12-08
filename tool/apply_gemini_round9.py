"""Round 9: Gemini checked every dua/adhkar translation against the Arabic (report only).
108 flags (76 missing clauses, 21 added text, 7 wrong item, 4 flipped); spot checks of the
serious ones held up (ur hm-224 negation, fil hm-17 agent, ur hm-240 wrong text, hi hm-21 the
entering-mosque dua). A wrong or partial dua is worse than English for memorising, so each
flagged translation is removed and falls back to English until a correct text is sourced
(round 10). Gemini's one 'fix' (hi hm-21 from hisnmuslim.com/i/hi/13) is the same page that
gave the wrong text, so it is not used."""
import json
flags = json.load(open('tool/data_src/round9/flags.json', encoding='utf-8'))
drop = {}
for r in flags:
    drop.setdefault(r[0], set()).add(r[1])
n = 0
for path, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    d = json.load(open(path, encoding='utf-8'))
    if 'categories' in d:
        rows = [(x['id'], x) for c in d['categories'] for x in c['duas']]
    else:
        rows = [(f'{k}:{x["id"]}', x) for k in ('morning', 'evening') for x in d[k]]
    for key, x in rows:
        for L in drop.get(key, ()):
            if L in (x.get('translations') or {}):
                del x['translations'][L]; n += 1
    json.dump(d, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
print('removed', n, 'of', len(flags))
