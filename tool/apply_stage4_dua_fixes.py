"""Stage 4 review (2026-11-29): apply the dua-translation findings that need no printed book.

Arabic text is never touched. Run once: python tool/apply_stage4_dua_fixes.py
Source of every change: Wird_Stage4_Review_Pack/2_Dua_translations/DUA_TRANSLATIONS_REVIEW.md
"""
import json, os, re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
INDENT = {'assets/data/hisnul_muslim.json': 1, 'assets/data/adhkar_morning_evening.json': 2}
FILES = ['assets/data/hisnul_muslim.json', 'assets/data/adhkar_morning_evening.json']

REPS = {'hm-83': 7, 'hm-148': 7, 'hm-119': 3}
HM255_TR = ("The Prophet ﷺ said: 'Whoever says: None has the right to be worshipped except Allah, alone, "
            "without partner, to Him belongs all sovereignty and praise and He is over all things omnipotent "
            "— ten times, will have the reward of freeing four slaves from the descendants of Isma'il.'")
HM255_TL = ("La ilaha illal-lahu wahdahu la shareeka lah, lahul-mulku walahul-hamd, "
            "wahuwa 'ala kulli shay-in qadeer. (ten times)")
EN = [  # (ids or None for all, old, new)
    (['hm-23'], 'His salve', 'His slave'),
    (None, 'angles', 'angels'),
    (['hm-19'], 'in light in my hair', 'light in my hair'),
    (['hm-19'], 'greaten', 'magnify'),
    (None, 'commited', 'committed'),
    (None, 'For surety', 'For surely'),
    (['hm-130'], 'what fear and dread', 'what I fear and dread'),
    (['hm-204'], 'it’s distribution', 'its distribution'),
    (['hm-243'], 'the supplicate seven times', 'then supplicate seven times'),
    (['hm-24'], 'mu.adhdhin', "mu'adhdhin"),
    (['hm-138'], 'othman', 'Uthman'),
    (['hm-148'], '7times', '7 times'),
    (['hm-259'], 'Jabbir', 'Jabir'),
]
CHAPTERS = [('stricken by in your faith', 'stricken by doubt in your faith'),
            ("Ruki'", "Ruku'"), ('vocation for', 'Invocation for')]


def clean_aa(s):
    # Legacy "AA" stands for the letter 'ayn in old transliteration: AAumar -> 'Umar, KaAAbah -> Ka'bah.
    s = re.sub(r'AA(?=[a-z])', "'", s)
    return re.sub(r' {2,}', ' ', s)


def fix_dua(x, log):
    i = x.get('id')
    if i in REPS and x.get('repetitions') != REPS[i]:
        x['repetitions'] = REPS[i]; log.append(f'{i} repetitions -> {REPS[i]}')
    if i == 'hm-255':
        x['translation'] = HM255_TR; x['transliteration'] = HM255_TL; log.append('hm-255 English -> ten-times hadith')
    for f in ('translation', 'transliteration'):
        v = x.get(f)
        if not isinstance(v, str):
            continue
        n = v
        for ids, a, b in EN:
            if ids is None or i in ids:
                n = n.replace(a, b)
        n = clean_aa(n)
        if n != v:
            x[f] = n; log.append(f'{i} {f}')
    bn = (x.get('translations') or {}).get('bn')
    if i in ('hm-70', 'hm-76') and bn:
        # Drop the Bengali-script pronunciation (bracketed) so only the meaning remains, like al-Ikhlas.
        n = re.sub(r'\s*\((?:[^()]*(?:ক্বুল|কুল)[^()]*)\)', '', bn).strip()
        if n != bn:
            x['translations']['bn'] = n; log.append(f'{i} bn transliteration removed')


def walk(o, log):
    if isinstance(o, dict):
        if str(o.get('id', '')).startswith('hm-') and 'arabic' in o:
            fix_dua(o, log)
        for k in ('titleEnglish',):
            if isinstance(o.get(k), str):
                v = o[k]
                for a, b in CHAPTERS:
                    v = re.sub(r'(?<![A-Za-z])' + re.escape(a), b, v)
                if v != o[k]:
                    log.append(f"chapter {o.get('id')}"); o[k] = v
        for v in o.values():
            walk(v, log)
    elif isinstance(o, list):
        for v in o:
            walk(v, log)


for rel in FILES:
    p = os.path.join(ROOT, rel)
    d = json.load(open(p, encoding='utf-8'))
    log = []
    walk(d, log)
    json.dump(d, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=INDENT[rel])
    print(rel, len(log), 'changes'); [print('  ', l) for l in log]
