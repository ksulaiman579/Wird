"""Fixes from the full text audit (docs/audit/11-text-audit.json), each read before changing:
- Name 45 (al-Wasi'): the one-line MEANING still said 'omnipresent' in hi/bn/ml (round 12 fixed only
  the explanation). Now QuranEnc's own rendering of واسع in 2:115: hi 'विस्तार वाला' (hindi_omari),
  bn 'প্রাচুর্যময়' (bengali_zakaria), ml 'വിപുലമായ കഴിവുകളുള്ളവൻ' (malayalam_kunhi).
- bn hm-240: the book's number '২৪০-' removed from the start.
- hm-138 ur/fil left out "then spit to your left three times" (وَاتْفُلْ عَلَى يَسَارِكَ ثلاثاً): now the
  Haramain editions' full text (Urdu PDF pages 102-103; Filipino web edition, chapter 42)."""
import json, re
ap = 'assets/data/asma_ul_husna.json'; names = json.load(open(ap, encoding='utf-8'))
for x in names:
    if x['number'] == 45:
        for L, m in {'hi': 'विस्तार वाला', 'bn': 'প্রাচুর্যময়', 'ml': 'വിപുലമായ കഴിവുകളുള്ളവൻ'}.items():
            x['translations'][L]['meaning'] = m
json.dump(names, open(ap, 'w', encoding='utf-8'), ensure_ascii=False, indent=2)
hp = 'assets/data/hisnul_muslim.json'; h = json.load(open(hp, encoding='utf-8'))
for c in h['categories']:
    for d in c['duas']:
        if d['id'] == 'hm-240':
            d['translations']['bn'] = re.sub(r'^\s*২৪০\s*-\s*', '', d['translations']['bn'])
        if d['id'] == 'hm-138':
            d['translations']['ur'] = '«میں شیطان مردود سے اللہ کی پناہ مانگتا ہوں، اور اپنی بائیں جانب تھتکاریں۔ (تین مرتبہ)»'
            d['translations']['fil'] = '"Nagpapakupkop ako kay Allāh laban sa Demonyong kasumpa-sumpa." Dumura ka sa gawing kaliwa mo nang tatlong ulit.'
json.dump(h, open(hp, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('ok')
