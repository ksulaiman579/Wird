"""Round 14 (Gemini): the corrected round-12 explanations carried into every language (96 rows,
22 items). Checked: all rows present; none of the forbidden words for Allah (omnipresent,
embodiment/idol/form, self-born, 'innermost reality') appear; al-Akhir/al-Baqi/al-Batin read right."""
import json
t = json.load(open('tool/data_src/round14/translations.json', encoding='utf-8'))
ap = 'assets/data/asma_ul_husna.json'; names = json.load(open(ap, encoding='utf-8'))
by = {str(x['number']): x for x in names}
sp = 'assets/data/hadith_nawawi_summary.json'; sm = json.load(open(sp, encoding='utf-8'))
n = 0
for key, langs in t.items():
    kind, i = key.split(':')
    for L, text in langs.items():
        text = text.strip()
        if not text:
            continue
        if kind == 'name':
            by[i].setdefault('translations', {}).setdefault(L, {})['explanation'] = text
        else:
            sm.setdefault(i, {})[L] = text
        n += 1
json.dump(names, open(ap, 'w', encoding='utf-8'), ensure_ascii=False, indent=2)
json.dump(sm, open(sp, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('imported', n)
