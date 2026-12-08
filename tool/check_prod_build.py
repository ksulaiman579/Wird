"""Fail if a production APK contains test-only code.

python tool/check_prod_build.py path/to/app-release.apk [--expect-test]

Looks inside every compiled Dart library (lib/*/libapp.so) for strings that exist only in
test-only code. A production build must contain none of them. With --expect-test the check is
inverted (used on the test build to prove the markers are real and the check can see them).
"""
import sys, zipfile

MARKERS = [
    b'selftest_reports',          # self-test upload table
    b'Run self-test',             # More-screen entry
    b'/selftest',                 # route path
    b'SelfTestScreen',            # screen class name
    b'recitation-eval',           # recording upload bucket (RecordingSetScreen)
]


def main():
    apk = sys.argv[1]; expect_test = '--expect-test' in sys.argv
    found = {}
    with zipfile.ZipFile(apk) as z:
        libs = [n for n in z.namelist() if n.endswith('/libapp.so')]
        if not libs:
            sys.exit(f'no libapp.so in {apk}')
        for n in libs:
            data = z.read(n)
            hits = [m.decode() for m in MARKERS if m in data]
            found[n] = hits
    for n, hits in found.items():
        print(f'{n}: {hits or "no test-only markers"}')
    any_hit = any(found.values())
    if expect_test and not any_hit:
        sys.exit('FAIL: test build has no test-only markers (check is blind)')
    if not expect_test and any_hit:
        sys.exit('FAIL: production APK contains test-only code')
    print('OK')


main()
