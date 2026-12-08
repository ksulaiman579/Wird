import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/content/library_download_service.dart';

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('wird_lib'));
  tearDown(() => dir.deleteSync(recursive: true));

  test('a real PDF passes', () async {
    final f = File('${dir.path}/a.pdf')..writeAsBytesSync([...'%PDF-1.7\n'.codeUnits, ...List.filled(2000, 32)]);
    expect(await LibraryDownloadService.looksLikeBook(f.path, 'pdf'), isTrue);
  });

  test('an HTML error page saved as .pdf is rejected and deleted', () async {
    final f = File('${dir.path}/b.pdf')..writeAsStringSync('<html>${'x' * 2000}</html>');
    expect(await LibraryDownloadService.looksLikeBook(f.path, 'pdf'), isFalse);
    expect(f.existsSync(), isFalse);
  });

  test('a tiny file is rejected', () async {
    final f = File('${dir.path}/c.epub')..writeAsStringSync('short');
    expect(await LibraryDownloadService.looksLikeBook(f.path, 'epub'), isFalse);
  });
}
