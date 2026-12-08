"""Build the downloadable HadeethEnc hadith packs (one per app language).

Source: HadeethEnc, Encyclopedia of Translated Prophetic Hadiths (hadeethenc.com), pulled with its
free public API (round 7, Job 5; 0 failed ids). Terms: free reuse with attribution.
Input:  C:/Users/Administrator/Documents/WIRD_Check/14_output/hadeethenc/
Output: tool/packs_out/hadeethenc-<lang>.min.json  (upload to the GitHub release 'hadeethenc-v1')

Pack format = the app's hadith pack format (lib/core/content/hadith_pack_repository.dart):
{"collection", "name", "langs", "source", "chapters": {key: {"title", "hadith": [
  {"number", "arabic", "translation" (English), "grades": [{"name", "grade"}],
   "sharh" (explanation in the pack language, else English), "tr": {lang: text}}]}}}
Chapters are HadeethEnc's second-level topics (e.g. Creed > Belief in Allah), titled in the pack
language. A hadith listed under several topics goes under its first one.
"""
import json
import os
import re
import sys

SRC = 'C:/Users/Administrator/Documents/WIRD_Check/14_output/hadeethenc/'
OUT = 'tool/packs_out'
APP_TO_HE = {'en': 'en', 'ur': 'ur', 'hi': 'hi', 'bn': 'bn', 'ml': 'ml', 'fil': 'tl'}
NAME = 'Encyclopedia of Translated Hadith (HadeethEnc)'


def load(name):
    return json.load(open(SRC + name, encoding='utf-8'))


def cats_of(h):
    c = h['categories']
    return c if isinstance(c, list) else json.loads(c.replace("'", '"'))


def clean(t):
    return re.sub(r'[{}]', '', (t or '')).strip()


def main():
    os.makedirs(OUT, exist_ok=True)
    ar = load('hadith_ar_text.json')
    en = {str(h['id']): h for h in load('hadith_en.json')}
    cats_en = {c['id']: c for c in load('categories_en.json')}

    def top2(cid):
        """The topic one level under the root (or the root itself)."""
        chain = [cid]
        while cats_en.get(chain[-1], {}).get('parent_id'):
            chain.append(cats_en[chain[-1]]['parent_id'])
        return chain[-2] if len(chain) >= 2 else chain[-1]

    report = {}
    for app_lang, he_lang in APP_TO_HE.items():
        hs = load(f'hadith_{he_lang}.json')
        cats = {c['id']: c for c in load(f'categories_{he_lang}.json')}
        chapters = {}
        for h in hs:
            hid = str(h['id'])
            a = ar.get(hid, {}).get('hadeeth_ar', '').strip()
            if not a:
                continue
            ids = [c for c in cats_of(h) if c in cats_en] or ['0']
            key = top2(ids[0]) if ids[0] != '0' else '0'
            root = cats_en.get(key, {}).get('parent_id')

            def title(cid):
                return (cats.get(cid) or cats_en.get(cid) or {}).get('title', '')
            t = title(key) if not root else f'{title(root)} › {title(key)}'
            ch = chapters.setdefault(key, {'title': t or 'Other', 'hadith': []})
            e = en.get(hid, {})
            grade = e.get('grade') or ar.get(hid, {}).get('grade_ar', '')
            entry = {
                'number': int(hid),
                'arabic': a,
                'translation': clean(e.get('hadeeth', '')),
                'grades': [{'name': 'HadeethEnc', 'grade': grade}] if grade else [],
                'sharh': clean(h.get('explanation') or e.get('explanation', '')) or None,
            }
            if app_lang != 'en':
                entry['tr'] = {app_lang: clean(h['hadeeth'])}
            ch['hadith'].append(entry)
        for c in chapters.values():
            c['hadith'].sort(key=lambda x: x['number'])
        pack = {'collection': 'hadeethenc', 'name': NAME,
                'langs': ['en'] if app_lang == 'en' else ['en', app_lang],
                'source': 'HadeethEnc — hadeethenc.com (free reuse with attribution)',
                'chapters': dict(sorted(chapters.items(), key=lambda kv: int(kv[0]) if kv[0].isdigit() else 0))}
        path = f'{OUT}/hadeethenc-{app_lang}.min.json'
        json.dump(pack, open(path, 'w', encoding='utf-8'), ensure_ascii=False, separators=(',', ':'))
        n = sum(len(c['hadith']) for c in chapters.values())
        report[app_lang] = {'hadith': n, 'chapters': len(chapters), 'MB': round(os.path.getsize(path) / 1e6, 1)}
    print(json.dumps(report, indent=1))


if __name__ == '__main__':
    sys.exit(main())
