"""Apply an approved language review: python tool/l10n_import.py review_<locale>.json [--dry-run]

Only findings with "approved": true are applied. A finding is refused if its proposed text
changes placeholders/formatting tokens, or if "original" no longer matches the ARB (stale review).
"""
import json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def toks(s):
    return sorted(re.findall(r'\{\w+\}|<[^>]+>|\\n|\n|%\w', s or ''))


def main():
    path = sys.argv[1]; dry = '--dry-run' in sys.argv
    r = json.load(open(path, encoding='utf-8'))
    arb_p = os.path.join(ROOT, 'lib', 'l10n', f"app_{r['locale']}.arb")
    arb = json.load(open(arb_p, encoding='utf-8'))
    applied, refused = [], []
    for f in r.get('findings', []):
        if f.get('approved') is not True:
            continue
        k, cur, new = f['key'], arb.get(f['key']), f.get('proposed', '')
        if cur is None:
            refused.append((k, 'unknown key'))
        elif cur != f.get('original'):
            refused.append((k, 'stale: ARB text changed since the review'))
        elif toks(cur) != toks(new) and not re.search(r'\{\w+,\s*(plural|select)', cur):
            refused.append((k, f'placeholders differ {toks(cur)} vs {toks(new)}'))
        else:
            arb[k] = new; applied.append(k)
    if not dry and applied:
        json.dump(arb, open(arb_p, 'w', encoding='utf-8'), ensure_ascii=False, indent=2)
        open(arb_p, 'a', encoding='utf-8').write('\n')
    print(f'applied {len(applied)}, refused {len(refused)}' + (' (dry run)' if dry else ''))
    for k, why in refused:
        print('  refused', k, '-', why)
    if applied and not dry:
        print('Now run: flutter gen-l10n && flutter test test/l10n')


main()
