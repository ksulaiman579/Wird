#!/usr/bin/env python3
"""Fills real author names into assets/data/knowledge_library.json (audit
WQA-007). The original corpus index had no author field, so most books said
"IslamHouse". Each book's IslamHouse page carries schema.org JSON-LD with
its authors; this reads that (and only that) and caches results in
tool/downloads/ih_authors.json so re-runs are cheap.

Usage: python tool/fill_library_authors.py [--workers 6]
"""
import json
import re
import sys
import time
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CAT = ROOT / "assets" / "data" / "knowledge_library.json"
CACHE = ROOT / "tool" / "downloads" / "ih_authors.json"
UA = "Mozilla/5.0 (WirdCatalogueBuilder)"
LD = re.compile(r'<script type="application/ld\+json">(.*?)</script>', re.S)
META = re.compile(r'<meta name="author" content="([^"]*)"')


def authors_for(book_id, lang):
    url = f"https://islamhouse.com/{lang}/books/{book_id}/"
    for attempt in range(3):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA})
            with urllib.request.urlopen(req, timeout=30) as r:
                html = r.read().decode("utf-8", "ignore")
            for block in LD.findall(html):
                try:
                    data = json.loads(block)
                except ValueError:
                    continue
                if data.get("@type") != "Book":
                    continue
                names = [a.get("name", "").strip() for a in data.get("author") or []
                         if isinstance(a, dict)]
                names = [n for n in names if n]
                if names:
                    return names
            # Some pages only carry the author in the meta tag.
            m = META.search(html)
            name = " ".join(m.group(1).split()) if m else ""
            return [name] if name and name.lower() != "islamhouse" else []
        except Exception:
            time.sleep(2 * (attempt + 1))
    return None  # failed — leave as is


def main():
    workers = int(sys.argv[sys.argv.index("--workers") + 1]) if "--workers" in sys.argv else 6
    sys.stdout.reconfigure(encoding="utf-8")
    books = json.loads(CAT.read_text(encoding="utf-8"))
    cache = json.loads(CACHE.read_text(encoding="utf-8")) if CACHE.exists() else {}
    # Re-check books cached with no author (meta-tag fallback added later).
    todo = [b for b in books if b.get("author") == "IslamHouse" and not cache.get(str(b["id"]))]
    print(f"{len(todo)} to look up ({len(cache)} cached)")

    def job(b):
        return str(b["id"]), authors_for(b["id"], b["languageCode"])

    done = 0
    with ThreadPoolExecutor(max_workers=workers) as ex:
        for key, names in ex.map(job, todo):
            if names is not None:
                cache[key] = names
            done += 1
            if done % 100 == 0:
                CACHE.write_text(json.dumps(cache, ensure_ascii=False), encoding="utf-8")
                print(done, flush=True)
    CACHE.write_text(json.dumps(cache, ensure_ascii=False), encoding="utf-8")

    filled = 0
    for b in books:
        names = cache.get(str(b["id"]))
        if b.get("author") == "IslamHouse" and names:
            b["author"] = " · ".join(names[:3])
            filled += 1
    CAT.write_text(json.dumps(books, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    left = sum(1 for b in books if b.get("author") == "IslamHouse")
    print(f"filled {filled}; still 'IslamHouse': {left}")


if __name__ == "__main__":
    main()
