"""Check every Tajweed highlight against the rule it claims (letters and conditions from the
Tajweed books: al-Burhan fi Tajwid al-Quran, al-Muyassar fi 'Ilm al-Tajwid, Mu'allim al-Tajwid).
Usage: python tool/check_tajweed_spans.py [--fix]   (--fix drops spans that fail)
"""
import json, os, re, sys, collections
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LET = re.compile('[ء-غف-يٱ]')
TANWEEN = 'ًٌٍۭۢۨ'  # incl. Uthmani open tanween forms (ٖ ٗ ٞ handled below)
TAN = set('ًࣰٌࣱٍࣲٖۭٗٞۢ')  # + Uthmani open tanween, small meem (iqlab)  # fathatan, dammatan, kasratan + Uthmani variants
SUK = 'ْۡ'
SHADDA = 'ّ'
IKHFA = set('تثجدذزسشصضطظفقك')
spans = json.load(open(os.path.join(ROOT, 'assets/data/quran/tajweed.json'), encoding='utf-8'))
text = {}
for n in range(1, 115):
    for a in json.load(open(os.path.join(ROOT, f'assets/data/quran/surah_{n:03d}.json'), encoding='utf-8'))['ayahs']:
        text[f'{n}:{a["ayah"]}'] = a['arabic']

def letters_in(s):
    return [m.group() for m in LET.finditer(s)]

def noon_or_tanween(seg):
    """Span starts on noon sakinah or a tanween letter."""
    ms = list(LET.finditer(seg))
    if not ms: return False
    ls = [m.group() for m in ms]
    first = seg[:ms[1].start()] if len(ms) > 1 else seg
    return (ls[0] == 'ن') or any(c in first for c in TAN) or 'ٰ' in first and False or any(ord(c) in (0x08F0, 0x08F1, 0x08F2, 0x065E) for c in first)

def next_letter(t, end, seg):
    ls = letters_in(seg)
    if len(ls) > 1: return ls[-1]
    m = LET.search(t, end)
    return m.group() if m else None

def check(code, t, s, e):
    seg = t[s:e]; ls = letters_in(seg)
    if code == 'q': return bool(ls) and ls[0] in 'قطبجد'
    if code == 'h': return seg.startswith('ٱ')
    if code == 'l': return bool(ls) and ls[0] == 'ل'
    if code == 'g': return bool(ls) and ls[0] in 'نم' and SHADDA in seg
    if code in 'faiu':
        nxt = next_letter(t, e, seg)
        ok_src = noon_or_tanween(seg) or (ls and ls[0] == 'ن')
        want = {'f': IKHFA, 'a': set('ينمو'), 'u': set('لر'), 'i': set('ب')}[code]
        return bool(ok_src) and nxt in want
    if code == 'c': return bool(ls) and ls[0] == 'م' and next_letter(t, e, seg) == 'ب'
    if code == 'w': return bool(ls) and ls[0] == 'م' and next_letter(t, e, seg) == 'م'
    return True  # madd kinds, silent letters, d/b: positional, checked by sample review

bad = collections.defaultdict(list); total = collections.Counter()
for k, L in spans.items():
    t = text[k]
    for s, e, c in L:
        total[c] += 1
        if not check(c, t, s, e):
            bad[c].append((k, t[s:e]))
for c in sorted(total):
    print(c, total[c], 'fail', len(bad[c]), [f'{k} {w!r}' for k, w in bad[c][:4]])
if '--fix' in sys.argv:
    drop = {(k, w) for c in bad for k, w in bad[c]}
    out = {k: [x for x in L if (k, text[k][x[0]:x[1]]) not in drop or x[2] not in bad] for k, L in spans.items()}
    json.dump(out, open(os.path.join(ROOT, 'assets/data/quran/tajweed.json'), 'w', encoding='utf-8'), separators=(',', ':'))
    print('dropped', sum(len(v) for v in bad.values()))
