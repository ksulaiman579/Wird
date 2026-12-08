"""Urdu from Mukhtasar Hisn al-Muslim on islamicurdubooks.com (bookid=19), Urdu by Hafiz Zubair
Ali Zai, matched on each page's Arabic and read in full. Kept: hm-101, hm-118, hm-203, hm-240.
Rejected: evening:hm-80 / evening:hm-90 (this edition prints only the morning wording) and the
multi-part duas (the abridged edition omits the second part)."""
import json
KEEP = ['hm-101', 'hm-118', 'hm-203', 'hm-240']
m = json.load(open('tool/data_src/haramain/islamicurdubooks_ur_match.json', encoding='utf-8'))
d = json.load(open('assets/data/hisnul_muslim.json', encoding='utf-8')); n = 0
for c in d['categories']:
    for x in c['duas']:
        if x['id'] in KEEP and m[x['id']]['ok'] and not x.get('translations', {}).get('ur', '').strip():
            x.setdefault('translations', {})['ur'] = m[x['id']]['text'].strip(); n += 1
json.dump(d, open('assets/data/hisnul_muslim.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('filled', n)
