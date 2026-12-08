# Wird 2.0 — release notes draft (branch `wird2`, not released)

## For users (short)
- New look: calmer design, new logo and icons, 11 colour themes, dark and AMOLED.
- Four tabs: Today, Read (Quran, Hadith, Duas), Explore, More.
- Today shows one clear daily plan with a single Start button.
- Memorisation steps grouped as Learn, Recall, Test; buttons stay at the bottom.
- Quran reader: line spacing and bigger text sizes.
- Hadith: full book names, Sahih Muslim shows the commonly cited number, notes when text is missing in the source.
- Library: real author names, opens in your language, clear message when offline.
- Adhkar counter is bigger and has undo.
- Much better wording in Urdu, Hindi, Bengali, Malayalam and Filipino.
- Fewer popups on first launch; notifications are asked for only when a reminder is on.

## For us (before shipping)
- Merge `wird2` into `main` (main deploys the web app on Vercel).
- Downloaded Sahih Muslim, Tirmidhi and Ibn Majah re-download once after the update (grouping version 4). About 12–15 MB each.
- Colour preference: users with no saved choice get Evergreen & Ivory; a saved choice is kept.
- Location permission is now coarse only.
- Still open: WQA-036 (dua references, needs a source), WQA-024/030 (check on a real phone), native Urdu review, Asset-pack Duas icon redraw.
- Bump version, build per-ABI APKs, update `update.json` with `tool/make_update_json.py`, add a What's new entry.

## Test version (2026-11-21)
- `2.0.0-test`, build 4 (arm64 code 2004). The real 2.0 release must use build number 5 or higher, or phones with the test version won't update.
- Build: `flutter build apk --release --split-per-abi --build-name=2.0.0-test --build-number=4 --dart-define=WIRD_TEST_BUILD=true` plus the two Supabase dart-defines.
- Self-test reports go to Supabase table `selftest_reports` (SQL: `docs/testing/selftest_reports.sql`).
- Added since the notes above: dua sources (199/264), Gemini language fixes, raised-hands Duas icon, package updates, background recitation.

## Test build 5 (2026-11-27)
`2.0.0-test` build 5 (arm64 code 2005) with the Premium redesign phases 0–7. Next real release must use build ≥ 6. Report: `docs/wird2/REPORT.md`.
