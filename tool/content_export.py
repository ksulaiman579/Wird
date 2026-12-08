"""Export religious content for human review (separate class from UI strings).

l10n_export/content/adhkar_<locale>.json  - each adhkar/dua: Arabic (read-only), the translation the app
                                             shows in that locale, and where it came from
l10n_export/content/dua_references.json   - the duas still needing a confirmed reference, with the
                                             Bengali edition footnote in full
Never edit Arabic here. Reviewers return findings; nothing is imported without a person's approval.
"""
import json, os, re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'l10n_export', 'content')
LANGS = ['en', 'ar', 'ur', 'hi', 'bn', 'ml', 'fil']
SRC = {'en': 'hisnmuslim.com English (Darussalam translation)', 'bn': 'IslamHouse Bengali Hisn al-Muslim (Word edition)'}


def items():
    A = json.load(open(os.path.join(ROOT, 'assets/data/adhkar_morning_evening.json'), encoding='utf-8'))
    H = json.load(open(os.path.join(ROOT, 'assets/data/hisnul_muslim.json'), encoding='utf-8'))
    for part in ('morning', 'evening'):
        for d in A[part]:
            yield f'Adhkar > {part}', d
    for c in H['categories']:
        for d in c['duas']:
            yield f"Hisn al-Muslim > {c['titleEnglish']}", d


def main():
    os.makedirs(OUT, exist_ok=True)
    stats = {}
    for lang in LANGS:
        rows = []
        for where, d in items():
            tr = (d.get('translations') or {}).get(lang)
            shown = tr or d.get('translation', '')
            src = SRC.get(lang) if tr or lang == 'en' else None
            status = ('arabic_only' if lang == 'ar' else 'sourced' if src else 'english_fallback')
            rows.append({'id': d['id'], 'where': where, 'arabic_readonly': d.get('arabic', ''),
                         'translation_shown': '' if lang == 'ar' else shown, 'status': status,
                         'translation_source': src, 'reference': d.get('source') or d.get('reference', ''),
                         'repetitions': d.get('repetitions')})
        stats[lang] = {s: sum(r['status'] == s for r in rows) for s in ('sourced', 'english_fallback', 'arabic_only')}
        json.dump({'locale': lang, 'count': len(rows), 'note': 'Arabic is read-only. Report problems; do not rewrite religious text.',
                   'items': rows}, open(os.path.join(OUT, f'adhkar_{lang}.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    # dua references: parse the review sheet (it already holds full footnotes + notes)
    md = open(os.path.join(ROOT, 'docs/wird2/DUA_REFERENCES_REVIEW.md'), encoding='utf-8').read()
    refs = []
    for line in md.splitlines():
        m = re.match(r'^\| (\d+) \| (.*?) \| (.*?) \| (.*?) \| (.*?) \| (.*?) \| (.*?) \|$', line)
        if m:
            n, ch, dua, afn, fn, st, note = m.groups()
            refs.append({'dua_number': int(n), 'id': f'hm-{n}', 'chapter': ch, 'translation_start': dua[:200],
                         'arabic_edition_footnote': afn, 'bengali_edition_footnote': fn, 'status': st, 'note': note,
                         'confirmed_reference': None, 'confirmed_from': None, 'approved': False})
    json.dump({'count': len(refs), 'instructions': 'Fill confirmed_reference and confirmed_from (book, edition, page/number) '
               'only from a printed or official edition. Set approved: true only after checking.', 'items': refs},
              open(os.path.join(OUT, 'dua_references.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(json.dumps(stats), 'refs', len(refs))


main()
