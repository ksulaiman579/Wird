"""Build assets/data/quran/tajweed.json: Tajweed rule spans on the app's OWN Quran text.

Source: alquran.cloud edition `quran-tajweed` (GlobalQuran tajweed annotations), downloaded with
    curl -o tajweed.json https://api.alquran.cloud/v1/quran/quran-tajweed
Usage: python tool/build_tajweed.py path/to/tajweed.json

The source's Arabic spelling differs slightly from ours (e.g. ى/ي, sukun form), so its text is NEVER
used. Only its rule markers are moved onto our letters: both texts are reduced to base letters, aligned,
and a rule span is kept only if every letter it covers lines up with one of our letters. Spans that
cover only a mark (e.g. a madd on a superscript alif) are attached to the letter that carries the mark.

Stage 4 review fixes (2026-11-29):
- the source's `o` covers both madd muttasil and munfasil. A madd whose hamza is in the next word
  becomes `j` (madd ja'iz munfasil); `o` stays for a hamza in the same word.
- span ends are trimmed of spaces and waqf signs; noon/tanween rules no longer swallow a leading
  letter with sukun (e.g. the ي in شَيۡءٖ).

Output: {"<surah>:<ayah>": [[start, end, ruleCode], ...]} with UTF-16 offsets into our `arabic` text.
"""
import difflib, json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LETTER = re.compile('[ء-غف-يٱ]')
UNIFY = str.maketrans('ى', 'ي')
TOKEN = re.compile(r'\[([a-z])(?::\d+)?\[|\]')


def parse_source(t):
    """-> (plain text, [(start, end, rule)] in plain-text offsets)."""
    out, spans, stack, pos = [], [], [], 0
    i = 0
    while i < len(t):
        m = TOKEN.match(t, i)
        if m:
            if m.group(0) == ']':
                if stack:
                    rule, st = stack.pop()
                    spans.append((st, pos, rule))
            else:
                stack.append((m.group(1), pos))
            i = m.end()
            continue
        out.append(t[i]); pos += 1; i += 1
    return ''.join(out), spans


def letters(s):
    return [(m.start(), m.group().translate(UNIFY)) for m in LETTER.finditer(s)]


def cluster_end(s, li, lets):
    """End offset of letter li's cluster (letter + following marks)."""
    return lets[li + 1][0] if li + 1 < len(lets) else len(s.rstrip())


TRAIL = ' ۖۗۘۙۚۛۜ۝۞۩'
HAMZA = 'ءأإؤئ'
NOON_RULES = set('afiu')
TANWEEN_MARKS = 'ًࣰٌࣱٍࣲٖۭٗٞۢ'  # idgham with/without ghunnah, ikhfa, iqlab


def tidy(text, st, en, rule, lets):
    """Trim the span and split madd o/j. Returns (st, en, rule) or None."""
    while en > st and text[en - 1] in TRAIL:
        en -= 1
    if rule in NOON_RULES:
        # The rule belongs to the noon/tanween letter. If the span starts on the
        # silent alif after a tanween, or on the following letter (iqlab ب),
        # move it back onto the letter that carries the noon sound.
        for _ in range(2):
            starts = [p for p, _ in lets]
            k = starts.index(st) if st in starts else -1
            if k > 0 and text[st] in 'اىب' and text[st] != 'ن':
                prev = starts[k - 1]
                cluster = text[prev:st]
                if any(c in TANWEEN_MARKS for c in cluster) or text[prev] == 'ن':
                    st = prev
                    break
                if text[st] in 'اى':
                    st = prev
            else:
                break
        inner = [p for p, _ in lets if st <= p < en]
        if len(inner) > 1 and text[inner[0]] not in 'نم' and 'ۡ' in text[inner[0]:inner[1]]:
            st = inner[1]
    if rule == 'o':
        rest = text[en:]
        word = rest.split(' ', 1)[0]
        if not any(c in HAMZA for c in word):
            rule = 'j'
    return (st, en, rule) if en > st else None


def main():
    src = json.load(open(sys.argv[1], encoding='utf-8'))['data']['surahs']
    out, kept, dropped, ayahs_with = {}, 0, 0, 0
    overlap = [0]
    for su in src:
        ours = json.load(open(os.path.join(ROOT, 'assets', 'data', 'quran', f"surah_{su['number']:03d}.json"), encoding='utf-8'))
        for a, b in zip(su['ayahs'], ours['ayahs']):
            plain, spans = parse_source(a['text'])
            sl, ol = letters(plain), letters(b['arabic'])
            sm = difflib.SequenceMatcher(None, [c for _, c in sl], [c for _, c in ol], autojunk=False)
            m = {}
            for blk in sm.get_matching_blocks():
                for k in range(blk.size):
                    m[blk.a + k] = blk.b + k
            starts = [p for p, _ in sl]
            res = []
            for st, en, rule in spans:
                idx = [k for k, p in enumerate(starts) if st <= p < en]
                if not idx:  # mark-only span: belongs to the letter before it
                    prev = [k for k, p in enumerate(starts) if p < st]
                    idx = prev[-1:] if prev else []
                if not idx or any(k not in m for k in idx):
                    dropped += 1
                    continue
                o0, o1 = m[idx[0]], m[idx[-1]]
                if o1 - o0 != idx[-1] - idx[0]:
                    dropped += 1
                    continue
                t = tidy(b['arabic'], ol[o0][0], cluster_end(b['arabic'], o1, ol), rule, ol)
                if not t:
                    dropped += 1
                    continue
                res.append(list(t))
                kept += 1
            # Two rules can land on the same letter cluster; keep the first so
            # spans never overlap (the reader colours each letter once).
            res.sort(); clean, last = [], 0
            for x in res:
                if x[0] >= last:
                    clean.append(x); last = x[1]
                else:
                    overlap[0] += 1
            res = clean
            if res:
                out[f"{su['number']}:{b['ayah']}"] = res
                ayahs_with += 1
    p = os.path.join(ROOT, 'assets', 'data', 'quran', 'tajweed.json')
    json.dump(out, open(p, 'w', encoding='utf-8'), separators=(',', ':'))
    print(f'spans kept {kept - overlap[0]}, dropped {dropped}, overlapping removed {overlap[0]}, ayahs with spans {ayahs_with}, size {os.path.getsize(p)} bytes')


main()
