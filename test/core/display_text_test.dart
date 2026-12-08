import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/hadith/display_text.dart';

void main() {
  test('drops private-use code points, keeps the honorific sign (WQA-016)', () {
    const src = 'عائشہ ؓ سے';
    expect(forDisplay(src), 'عائشہ ؓ سے');
  });

  test('leaves ordinary text untouched', () {
    const src = 'Narrated Abu Huraira: the Prophet ﷺ said';
    expect(forDisplay(src), src);
  });
}
