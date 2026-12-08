"""Full text audit of every language: screen strings (ARB) and every content file.

Run: python -I -X utf8 tool/audit_text.py  -> docs/audit/11-text-audit.json (+ prints a summary)
Checks are mechanical; each finding is then read by a person before anything is changed.
"""
import collections
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LANGS = ['ar', 'ur', 'hi', 'bn', 'ml', 'fil']
CONTENT_LANGS = ['ur', 'hi', 'bn', 'ml', 'fil']
SCRIPT = {'ar': r'[؀-ۿ]', 'ur': r'[؀-ۿ]', 'hi': r'[ऀ-ॿ]',
          'bn': r'[ঀ-৿]', 'ml': r'[ഀ-ൿ]', 'fil': r'[A-Za-z]'}
ARABIC = r'[ء-ي]'
LATIN_WORD = r'\b[A-Za-z]{4,}\b'
# Words that must never describe Allah (rounds 12-14) + leftovers from source books.
FORBIDDEN = ['सर्वव्यापी', 'सर्वव्यापक', 'സർവ്വവ്യാപി', 'സര്‍വ്വവ്യാപി', 'সর্বব্যাপী', 'ہر جگہ موجود',
             'मूर्ति', 'প্রতিমূর্তি', 'മൂർത്തീഭാവം', 'مجسم', 'स्वयंभू', 'omnipresent', 'embodiment',
             'innermost reality', 'ആന്തരിക യാഥാർത്ഥ്യം', 'باطنی حقیقت', 'अंतरतम वास्तविकता']
POINTERS = ['നോക്കുക', 'see no.', 'নং দেখুন', 'नंबर देखें', 'نمبر دیکھیں']
KEEP_ENGLISH = {'PayPal', 'Buy Me a Coffee', 'English', 'AMOLED', 'Wird', 'HadeethEnc', 'IslamHouse',
                'QuranEnc', 'Shabab', 'YouTube', 'GitHub', 'Sentry', 'Supabase'}

findings = []


def add(area, lang, key, kind, detail, text=''):
    findings.append(dict(area=area, lang=lang, key=str(key), kind=kind, detail=detail, text=text[:160]))


def check_text(area, lang, key, text, english='', allow_arabic=False, quran_ok=False):
    t = (text or '').strip()
    if not t:
        add(area, lang, key, 'empty', 'no text'); return
    script = SCRIPT[lang]
    letters = re.findall(r'\w', t)
    own = len(re.findall(script, t))
    if lang not in ('ar', 'ur', 'fil') and letters and own / len(letters) < 0.5:
        add(area, lang, key, 'wrong-script', f'only {own}/{len(letters)} letters in {lang} script', t)
    if lang not in ('ar', 'ur') and not allow_arabic:
        ar = len(re.findall(ARABIC, t))
        if letters and ar / len(letters) > 0.15:
            add(area, lang, key, 'arabic-left-in', f'{ar} Arabic letters', t)
    if lang not in ('fil',):
        latin = [w for w in re.findall(LATIN_WORD, t) if w not in KEEP_ENGLISH]
        if len(latin) >= 3:
            add(area, lang, key, 'english-left-in', ', '.join(latin[:6]), t)
    if english and t == english.strip() and lang != 'fil':
        add(area, lang, key, 'same-as-english', '', t)
    if re.match(r'^\s*[\(\[]?\s*[0-9٠-٩۰-۹০-৯०-९]{1,3}\s*[\)\].-]', t):
        add(area, lang, key, 'leading-number', '', t)
    if re.search(r'(?<=[^\d\s])[0-9]{2,3}(?=\s|$)', t) and not quran_ok:
        add(area, lang, key, 'footnote-number?', '', t)
    for p in POINTERS:
        if p in t:
            add(area, lang, key, 'pointer', p, t)
    for w in FORBIDDEN:
        if w.lower() in t.lower():
            add(area, lang, key, 'forbidden-word', w, t)
    if english:
        r = len(t) / max(1, len(english))
        if r < 0.3 or r > 3.0:
            add(area, lang, key, 'length', f'{r:.2f}x the English', t)
    if t.count('(') != t.count(')') or t.count('[') != t.count(']'):
        add(area, lang, key, 'brackets', 'unbalanced', t)
    half = len(t) // 2
    if len(t) > 60 and t[:half].strip() == t[half:].strip():
        add(area, lang, key, 'doubled', 'text printed twice', t)


def arb():
    en = json.load(open(ROOT / 'lib/l10n/app_en.arb', encoding='utf-8'))
    keys = [k for k in en if not k.startswith('@')]
    for lang in LANGS:
        d = json.load(open(ROOT / f'lib/l10n/app_{lang}.arb', encoding='utf-8'))
        for k in keys:
            v, e = d.get(k), en[k]
            if v is None:
                add('ui', lang, k, 'missing', ''); continue
            if not isinstance(v, str):
                continue
            ph_en = set(re.findall(r'\{(\w+)', e)); ph = set(re.findall(r'\{(\w+)', v))
            if ph_en != ph:
                add('ui', lang, k, 'placeholders', f'en {sorted(ph_en)} vs {sorted(ph)}', v)
            if v.strip() == e.strip() and re.search(r'[A-Za-z]{3}', e) and e.strip() not in KEEP_ENGLISH \
                    and lang != 'fil':
                add('ui', lang, k, 'same-as-english', '', v)
            if lang == 'fil' and v.strip() == e.strip() and len(e.split()) >= 3:
                add('ui', lang, k, 'same-as-english', '', v)
            if len(v) > 2.6 * max(12, len(e)):
                add('ui', lang, k, 'long', f'{len(v)} chars vs {len(e)} in English', v)


def content():
    h = json.load(open(ROOT / 'assets/data/hisnul_muslim.json', encoding='utf-8'))
    rows = [(d['id'], d) for c in h['categories'] for d in c['duas']]
    a = json.load(open(ROOT / 'assets/data/adhkar_morning_evening.json', encoding='utf-8'))
    rows += [(f'{k}:{d["id"]}', d) for k in ('morning', 'evening') for d in a[k]]
    seen = collections.defaultdict(list)
    for key, d in rows:
        for L in CONTENT_LANGS:
            t = d.get('translations', {}).get(L, '')
            check_text('dua', L, key, t, d['translation'], quran_ok=True)
            if t:
                seen[(L, t.strip())].append(key)
        if key.startswith('evening:'):
            for L, mw in {'ur': 'صبح', 'hi': 'सुबह', 'bn': 'সকাল', 'ml': 'പ്രഭാത', 'fil': 'umaga'}.items():
                t = d.get('translations', {}).get(L, '')
                ew = {'ur': 'شام', 'hi': 'शाम', 'bn': 'সন্ধ', 'ml': 'വൈകുന്നേര|പ്രദോഷ', 'fil': 'gabi'}[L]
                if mw in t and not re.search(ew, t) and re.search(r'أمسي|أمسى', d['arabic']):
                    add('dua', L, key, 'morning-in-evening', mw, t)
    by_id_arabic = {key: re.sub(r'\W', '', d['arabic']) for key, d in rows}
    for (L, t), keys in seen.items():
        bare = {by_id_arabic[k] for k in keys}
        if len(keys) > 1 and len(bare) > 1:
            add('dua', L, ','.join(keys), 'same-text-different-dua', f'{len(keys)} rows', t)
    titles = json.load(open(ROOT / 'assets/data/dua_title_l10n.json', encoding='utf-8'))
    for cid, m in titles.items():
        for L in ['ar'] + CONTENT_LANGS:
            check_text('dua-title', L, cid, m.get(L, ''), m.get('en', ''), allow_arabic=(L in ('ar', 'ur')))
    nw = {str(x['id']): x for x in json.load(open(ROOT / 'assets/data/hadith_nawawi.json', encoding='utf-8'))}
    tr = json.load(open(ROOT / 'assets/data/hadith_nawawi_tr.json', encoding='utf-8'))
    sm = json.load(open(ROOT / 'assets/data/hadith_nawawi_summary.json', encoding='utf-8'))
    ti = json.load(open(ROOT / 'assets/data/hadith_nawawi_titles.json', encoding='utf-8'))
    for i, x in nw.items():
        for L in CONTENT_LANGS:
            check_text('hadith', L, i, tr.get(i, {}).get(L, ''), x['translation'], allow_arabic=True)
            check_text('hadith-summary', L, i, sm.get(i, {}).get(L, ''), x['summary'])
        for L in ['ar'] + CONTENT_LANGS:
            check_text('hadith-title', L, i, ti.get(i, {}).get(L, ''), x['titleEnglish'])
        check_text('hadith-summary', 'ar', i, sm.get(i, {}).get('ar', ''), '')
    for x in json.load(open(ROOT / 'assets/data/asma_ul_husna.json', encoding='utf-8')):
        for L in CONTENT_LANGS:
            t = x.get('translations', {}).get(L, {})
            check_text('names-meaning', L, x['number'], t.get('meaning', ''), x['meaning'])
            check_text('names-explanation', L, x['number'], t.get('explanation', ''), x['explanation'])
        for w in FORBIDDEN:
            if w.lower() in x['explanation'].lower():
                add('names-explanation', 'en', x['number'], 'forbidden-word', w, x['explanation'])
    for i, m in json.load(open(ROOT / 'assets/data/surah_meaning_l10n.json', encoding='utf-8')).items():
        for L in CONTENT_LANGS:
            check_text('surah-meaning', L, i, m.get(L, ''), '')
    for x in nw.values():
        for w in FORBIDDEN:
            if w.lower() in x['summary'].lower():
                add('hadith-summary', 'en', x['id'], 'forbidden-word', w, x['summary'])


arb()
content()
out = ROOT / 'docs/audit/11-text-audit.json'
json.dump(findings, open(out, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
c = collections.Counter((f['area'], f['kind']) for f in findings)
print(len(findings), 'findings')
for (area, kind), n in sorted(c.items()):
    langs = collections.Counter(f['lang'] for f in findings if f['area'] == area and f['kind'] == kind)
    print(f'  {area:18} {kind:24} {n:4}  {dict(langs)}')
