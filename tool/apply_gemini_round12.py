"""Round 12 (Gemini): explanations checked on the method of the Salaf against the Arabic and
published explanations (as-Sa'di, Ibn 'Uthaymin, HadeethEnc). 43 findings; every English fix
read and accepted. Rejected: hi name:76 (the fix still says 'सर्वव्यापी'). Where only the English
was fixed, the other languages' text still carries the old (flawed) meaning, so it is removed and
falls back to the corrected English until round 14 translates it. Arabic hadith summaries (from
HadeethEnc, round 8) had no findings and stay."""
import json
D = 'tool/data_src/round12/'
fix = json.load(open(D + 'explanation_fixes.json', encoding='utf-8'))
REJECT = {('name:76', 'hi')}
LANGS = ['ur', 'hi', 'bn', 'ml', 'fil']

ap = 'assets/data/asma_ul_husna.json'; names = {str(x['number']): x for x in json.load(open(ap, encoding='utf-8'))}
hp = 'assets/data/hadith_nawawi.json'; hadith = json.load(open(hp, encoding='utf-8'))
hb = {str(x['id']): x for x in hadith}
sp = 'assets/data/hadith_nawawi_summary.json'; sm = json.load(open(sp, encoding='utf-8'))
log = {'applied': [], 'cleared': []}
for key, langs in fix.items():
    kind, i = key.split(':')
    for L, v in langs.items():
        if (key, L) in REJECT:
            continue
        t = v['text'].strip()
        if kind == 'name':
            x = names[i]
            if L == 'en':
                x['explanation'] = t
            else:
                tr = x.setdefault('translations', {}).setdefault(L, {})
                if ' — ' in t and key == 'name:35':
                    tr['meaning'], tr['explanation'] = [s.strip() for s in t.split(' — ', 1)]
                else:
                    tr['explanation'] = t
        else:
            if L == 'en':
                hb[i]['summary'] = t
            else:
                sm.setdefault(i, {})[L] = t
        log['applied'].append(f'{key} {L}')
    if 'en' in langs:   # other languages still say the old thing: clear them unless fixed here too
        for L in LANGS:
            if L in langs and (key, L) not in REJECT:
                continue
            if kind == 'name':
                tr = names[i].get('translations', {}).get(L)
                if tr and tr.pop('explanation', None) is not None:
                    log['cleared'].append(f'{key} {L}')
            else:
                if sm.get(i, {}).pop(L, None) is not None:
                    log['cleared'].append(f'{key} {L}')
# hi name:76 was rejected: its old Hindi still has the same problem, clear it too
if names['76'].get('translations', {}).get('hi', {}).pop('explanation', None) is not None:
    log['cleared'].append('name:76 hi')
json.dump(list(names.values()), open(ap, 'w', encoding='utf-8'), ensure_ascii=False, indent=2)
json.dump(hadith, open(hp, 'w', encoding='utf-8'), ensure_ascii=False, separators=(',', ':'))
json.dump(sm, open(sp, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
json.dump(log, open(D + 'applied.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('applied', len(log['applied']), 'cleared', len(log['cleared']))
