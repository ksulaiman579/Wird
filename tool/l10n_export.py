"""Export every UI string, per locale, with context, for an outside language reviewer.

python tool/l10n_export.py            -> l10n_export/<locale>.json + manifest/schema/glossary/README
Reviewers never edit these files directly: they return review JSON (see README), and
tool/l10n_import.py applies only the rows a person has marked "approved": true.
"""
import datetime, json, os, re, subprocess

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ARB = os.path.join(ROOT, 'lib', 'l10n')
OUT = os.path.join(ROOT, 'l10n_export')
LANGS = ['en', 'ar', 'ur', 'hi', 'bn', 'ml', 'fil']
RTL = {'ar', 'ur'}
SCREEN = {
    'ob': 'Onboarding', 'tour': 'Onboarding > tour', 'zakah': 'Tools > Zakah', 'settings': 'Settings',
    'hadith': 'Hadith', 'grade': 'Hadith > grading', 'common': 'Shared (many screens)', 'today': 'Today',
    'explore': 'Explore', 'ach': 'Achievements', 'achievements': 'Achievements', 'reader': 'Quran reader',
    'khatmah': 'Tools > Khatmah', 'session': 'Memorisation session', 'flow': 'Memorisation session',
    'more': 'More', 'tasbih': 'Tools > Tasbih', 'shabab': 'Explore > Shabab Us Sunnah', 'progress': 'Progress',
    'plan': 'Settings > memorisation plan', 'hijri': 'Dates (Hijri calendar)', 'duas': 'Duas', 'dua': 'Duas',
    'quran': 'Quran', 'duration': 'Time and duration text', 'palette': 'Settings > colour', 'recitation': 'Memorisation > recitation check',
    'qibla': 'Tools > Qibla', 'nav': 'Bottom navigation', 'library': 'Library', 'lib': 'Library',
    'downloads': 'Library > downloads', 'notif': 'Notifications', 'location': 'Location / prayer times',
    'about': 'Settings > about', 'reading': 'Read hub', 'city': 'Location / city picker', 'update': 'App update',
    'search': 'Search', 'book': 'Library > book reader', 'adhkar': 'Morning/evening adhkar', 'data': 'Settings > data sources',
    'prayer': 'Prayer times', 'knowledge': 'Library > knowledge', 'almanhaj': 'Explore > Al-Manhaj', 'theme': 'Settings > theme',
    'logs': 'Settings > logs', 'adhan': 'Adhan', 'storage': 'Storage warning', 'bookmarks': 'Bookmarks', 'epub': 'Library > EPUB reader',
    'backup': 'Settings > backup', 'celebration': 'Celebration moment', 'asma': 'Tools > 99 Names', 'audio': 'Audio player',
    'share': 'Share card', 'header': 'Screen headers',
}
GLOSSARY = [
    ('Quran', 'Name of the Book. Keep the locale\'s usual Muslim spelling (e.g. ar القرآن, ur قرآن).'),
    ('Surah', 'Chapter of the Quran.'), ('Ayah', 'Verse of the Quran.'), ('Juz', 'One of 30 parts of the Quran.'),
    ('Hadith', 'Report of the Prophet ﷺ.'), ('Dua', 'Supplication.'), ('Adhkar / Dhikr', 'Remembrance of Allah.'),
    ('Hisn al-Muslim', 'Book title (Fortress of the Muslim), by Sa\'id al-Qahtani.'), ('Tasbih', 'Counting dhikr.'),
    ('Qibla', 'Direction of the Ka\'bah.'), ('Wird', 'App name. Never translate.'),
    ('Shabab Us Sunnah', 'Publisher name. Never translate.'), ('Tajweed', 'Rules of Quran recitation.'),
    ('Sahih / Hasan / Da\'if / Mawdu\'', 'Hadith grades. Use the established term in the locale; do not soften or strengthen.'),
    ('memorise / revise', 'Hifz (new learning) and muraja\'ah (revision). Keep the two distinct.'),
    ('Allah', 'Never translate as "God" in Muslim-language locales.'), ('ﷺ', 'Keep the symbol as is.'),
]


def usages():
    """key -> source files that use it (context for the reviewer)."""
    out = {}
    for dp, _, fs in os.walk(os.path.join(ROOT, 'lib')):
        if os.sep + 'gen' in dp:
            continue
        for f in fs:
            if f.endswith('.dart'):
                p = os.path.join(dp, f); rel = os.path.relpath(p, ROOT).replace(os.sep, '/')
                for k in set(re.findall(r'\.(\w+)\b', open(p, encoding='utf-8').read())):
                    out.setdefault(k, set()).add(rel)
    return out


def tokens(s):
    return sorted(set(re.findall(r'\{\w+\}|<[^>]+>|\\n|%\w', s)))


def main():
    os.makedirs(OUT, exist_ok=True)
    en = json.load(open(os.path.join(ARB, 'app_en.arb'), encoding='utf-8'))
    use = usages()
    sha = subprocess.run(['git', '-C', ROOT, 'rev-parse', '--short', 'HEAD'], capture_output=True, text=True).stdout.strip()
    ver = re.search(r'(?m)^version:\s*(\S+)', open(os.path.join(ROOT, 'pubspec.yaml'), encoding='utf-8').read()).group(1)
    today = datetime.date.today().isoformat()
    manifest = {'app': 'Wird', 'app_version': ver, 'source_commit': sha, 'extracted': today, 'source_locale': 'en', 'locales': {}}
    for lang in LANGS:
        loc = json.load(open(os.path.join(ARB, f'app_{lang}.arb'), encoding='utf-8'))
        rows = []
        for k, v in en.items():
            if k.startswith('@') or not isinstance(v, str):
                continue
            meta = en.get('@' + k, {})
            t = loc.get(k)
            pre = re.match(r'[a-z]+', k).group(0)
            rows.append({
                'key': k, 'source_locale': 'en', 'source_text': v,
                'translated_text': t if lang != 'en' else v,
                'status': 'missing' if t is None else ('same_as_english' if lang != 'en' and t == v else 'translated'),
                'context': meta.get('description', ''),
                'screen': SCREEN.get(pre, 'Other'),
                'used_in': sorted(use.get(k, [])),
                'suggested_max_chars': max(12, round(len(v) * 1.5)),
                'placeholders': sorted((meta.get('placeholders') or {}).keys()),
                'formatting_tokens': tokens(v),
                'icu_plural_or_select': bool(re.search(r'\{\w+,\s*(plural|select)', v)),
                'direction': 'rtl' if lang in RTL else 'ltr',
            })
        miss = sum(r['status'] == 'missing' for r in rows); same = sum(r['status'] == 'same_as_english' for r in rows)
        json.dump({'locale': lang, 'direction': 'rtl' if lang in RTL else 'ltr', 'app_version': ver,
                   'source_commit': sha, 'extracted': today, 'count': len(rows), 'strings': rows},
                  open(os.path.join(OUT, f'{lang}.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
        manifest['locales'][lang] = {'strings': len(rows), 'missing': miss, 'same_as_english': same}
    json.dump(manifest, open(os.path.join(OUT, 'manifest.json'), 'w', encoding='utf-8'), indent=1)
    json.dump([{'term': a, 'note': b} for a, b in GLOSSARY], open(os.path.join(OUT, 'glossary.json'), 'w', encoding='utf-8'),
              ensure_ascii=False, indent=1)
    print(json.dumps(manifest['locales']))


main()
