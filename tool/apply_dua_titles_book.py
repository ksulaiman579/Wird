"""Add ur/hi/bn/ml/fil dua category titles (2026-12-04).

Source: tool/data_src/dua_titles_book.json — chapter headings as printed in each language's
Hisn al-Muslim (Gemini check round 2, page refs kept there). Headings only, never dua text.
Only a trailing full stop is dropped, to match the en/ar titles.
Only bn and ml passed the check: ur/hi/fil had titles shifted onto the wrong category, and ml
hm-cat-33 repeats cat-32. Those fall back to English until a fixed file comes back. Run after build_dua_title_l10n.py.
"""
import json, os
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'assets', 'data', 'dua_title_l10n.json')
book = json.load(open(os.path.join(ROOT, 'tool', 'data_src', 'dua_titles_book.json'), encoding='utf-8'))
d = json.load(open(OUT, encoding='utf-8'))
for cid, langs in book.items():
    for l in ('bn', 'ml'):
        if (cid, l) == ('hm-cat-33', 'ml'):
            continue
        t = langs[l]['text'].strip().rstrip('.۔।').strip()
        assert t, (cid, l)
        d[cid][l] = t
assert len(d) == 130
with open(OUT, 'w', encoding='utf-8', newline='\n') as f:
    json.dump(d, f, ensure_ascii=False, indent=2); f.write('\n')
print('titles: bn + ml added')
