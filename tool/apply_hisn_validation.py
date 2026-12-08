"""Dua validation against hisnmuslim.com, the official site of al-Qahtani's Hisn al-Muslim (2026-12-03).

Source: http://www.hisnmuslim.com/api/ar/<chapter>.json (copies in tool/downloads/hisnmuslim_api/, gitignored).
- hm-130: the whole dua is said three times ("ثلاث مرات" in the text) -> repetitions 3.
- hm-19: our Arabic had typing slips (e.g. "نُوراً عَلَى نُوراً"); replaced with the site's text verbatim.
Counts in hm-66/106/114/138 apply to part of the dua or to an action, so they stay 1.
"""
import glob, json, os
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
site = {}
for f in glob.glob(os.path.join(ROOT, 'tool', 'downloads', 'hisnmuslim_api', '*.json')):
    for v in json.load(open(f, encoding='utf-8-sig')).values():
        for x in v:
            site[x['ID']] = x
FIX = {'hm-130': {'repetitions': 3}, 'hm-19': {'arabic': site[19]['ARABIC_TEXT'].strip()}}
for rel, ind in (('assets/data/hisnul_muslim.json', 1), ('assets/data/adhkar_morning_evening.json', 2)):
    p = os.path.join(ROOT, rel); d = json.load(open(p, encoding='utf-8')); n = 0
    lists = [c['duas'] for c in d['categories']] if 'categories' in d else [d['morning'], d['evening']]
    for L in lists:
        for x in L:
            for k, v in FIX.get(x['id'], {}).items():
                if x.get(k) != v:
                    x[k] = v; n += 1
    json.dump(d, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=ind)
    print(rel, n, 'changes')
