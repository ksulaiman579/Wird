"""Copy Hisnul translations into adhkar items whose Arabic is identical (same dua, same wording).
Items with different wording (evening forms, edited text) are left alone; they come from the books via Gemini."""
import json
H = 'assets/data/hisnul_muslim.json'; A = 'assets/data/adhkar_morning_evening.json'
h = json.load(open(H, encoding='utf-8')); m = {d['id']: d for c in h['categories'] for d in c['duas']}
a = json.load(open(A, encoding='utf-8')); n = 0
for k in ('morning', 'evening'):
    for d in a[k]:
        src = m.get(d['id'])
        if src and src['arabic'] == d['arabic']:
            tr = dict(d.get('translations') or {})
            for lang, t in (src.get('translations') or {}).items():
                if lang not in tr and t.strip():
                    tr[lang] = t; n += 1
            d['translations'] = tr
json.dump(a, open(A, 'w', encoding='utf-8'), ensure_ascii=False, indent=2)
print('added', n)
