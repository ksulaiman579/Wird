import 'dart:convert';
import '../build_flags.dart';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart' show MethodChannel;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:open_filex/open_filex.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';

/// The app is self-distributed (not via a store), so it updates itself: it
/// checks a small JSON manifest published on the GitHub "latest release", and
/// if a newer build exists, downloads that release's APK and hands it to the
/// system installer. Android only — the PWA already auto-updates via its
/// service worker, and iOS can't sideload.
///
/// To publish an update: bump `version` in pubspec (e.g. 1.1.1+2), build the
/// APK, and create a GitHub release whose assets are `wird.apk` and an
/// `update.json` like:
///   { "versionCode": 2, "versionName": "1.1.1",
///     "notes": "What's new…",
///     "apkUrl": "https://github.com/ksulaiman579/Wird/releases/latest/download/wird.apk",
///     "sha256": "(hex sha256 of wird.apk)" }
/// `sha256` is optional for old manifests, but when present the download is
/// refused unless it matches.
const _manifestUrl =
    'https://github.com/ksulaiman579/Wird/releases/latest/download/update.json';

class UpdateInfo {
  const UpdateInfo({
    required this.versionName,
    required this.versionCode,
    required this.notes,
    required this.apkUrl,
    this.sha256,
  });

  final String versionName;
  final int versionCode;
  final String notes;
  final String apkUrl;

  /// Expected hex sha256 of the APK, if the manifest gives one.
  final String? sha256;
}

/// Why an update download was refused; the UI shows a message per kind.
enum UpdateFailure { network, corrupt, identity }

class UpdateDownloadException implements Exception {
  UpdateDownloadException(this.message, [this.kind = UpdateFailure.corrupt]);
  final String message;
  final UpdateFailure kind;
  @override
  String toString() => message;
}

class AppUpdateService {
  AppUpdateService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  bool get supportsInAppUpdate =>
      !kStoreBuild &&
      !kIsWeb &&
      defaultTargetPlatform == TargetPlatform.android;

  /// Returns update details if the latest published build is newer than the
  /// installed one, else null (also null off-Android, on network error, or if
  /// the manifest is missing/malformed — a failed check must never surface as
  /// an error to the user).
  Future<UpdateInfo?> checkForUpdate() async {
    if (!supportsInAppUpdate) return null;
    try {
      final info = await PackageInfo.fromPlatform();
      final current = int.tryParse(info.buildNumber) ?? 0;
      final resp = await _client
          .get(Uri.parse(_manifestUrl))
          .timeout(const Duration(seconds: 10));
      if (resp.statusCode != 200) return null;
      final json = jsonDecode(resp.body) as Map<String, dynamic>;
      final latest = (json['versionCode'] as num?)?.toInt();
      // Per-ABI APKs are ~40 MB instead of one ~100 MB fat APK (M27.8).
      // Older manifests only have apkUrl; that still works.
      final apkUrl = pickApkUrl(json, currentAbiKey());
      final sha = pickApkSha256(json, currentAbiKey());
      if (latest == null || apkUrl == null || latest <= current) return null;
      // No checksum, no update: without it a swapped or truncated APK
      // can't be caught before the installer (audit WQA-022). Write the
      // manifest with tool/make_update_json.py so it is never forgotten.
      if (sha == null || sha.isEmpty) return null;
      return UpdateInfo(
        versionName: json['versionName'] as String? ?? '',
        versionCode: latest,
        notes: json['notes'] as String? ?? '',
        apkUrl: apkUrl,
        sha256: sha.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  /// Downloads the APK to a temp file (reporting 0..1 progress) and opens it
  /// with the system package installer. The user then confirms the install
  /// (and, first time, grants "install unknown apps").
  Future<void> downloadAndInstall(
    String apkUrl, {
    void Function(double progress)? onProgress,
    String? expectedSha256,
    int? expectedVersionCode,
  }) async {
    final dir = await getTemporaryDirectory();
    // One partial file per target version, so an interrupted download resumes
    // instead of starting again (and never mixes two versions).
    final file = File(
      '${dir.path}/wird-update-${expectedVersionCode ?? 0}.apk.part',
    );
    var have = await file.exists() ? await file.length() : 0;
    final req = http.Request('GET', Uri.parse(apkUrl));
    if (have > 0) req.headers['Range'] = 'bytes=$have-';
    final resp = await _client.send(req).timeout(const Duration(seconds: 30));
    // An error page must never reach the installer as an "APK" (M26.11).
    if (resp.statusCode != 200 && resp.statusCode != 206) {
      throw UpdateDownloadException(
        'Download failed (HTTP ${resp.statusCode})',
        UpdateFailure.network,
      );
    }
    final resumed = resp.statusCode == 206 && have > 0;
    if (!resumed) have = 0;
    final total = (resp.contentLength ?? 0) > 0
        ? have + resp.contentLength!
        : 0;
    var received = have;
    final digestSink = _DigestSink();
    final hasher = sha256.startChunkedConversion(digestSink);
    if (resumed) {
      await for (final chunk in file.openRead()) {
        hasher.add(chunk);
      }
    }
    final sink = file.openWrite(
      mode: resumed ? FileMode.append : FileMode.write,
    );
    try {
      // A stalled connection fails instead of hanging forever; the partial
      // file is kept so the next attempt resumes.
      await for (final chunk in resp.stream.timeout(
        const Duration(seconds: 30),
      )) {
        sink.add(chunk);
        hasher.add(chunk);
        received += chunk.length;
        if (total > 0) onProgress?.call(received / total);
      }
    } catch (e) {
      await sink.close();
      throw UpdateDownloadException(
        'Download stopped: $e',
        UpdateFailure.network,
      );
    } finally {
      await sink.close();
    }
    hasher.close();

    Future<void> reject(String why) async {
      try {
        await file.delete();
      } catch (_) {}
      throw UpdateDownloadException(why);
    }

    final problem = verifyApkDownload(
      received: received,
      expectedLength: total,
      firstBytes: await file.openRead(0, 2).first.catchError((_) => <int>[]),
      actualSha256: digestSink.value.toString(),
      expectedSha256: expectedSha256,
    );
    if (problem != null) return reject(problem);
    final apk = File(file.path.replaceAll('.part', ''));
    await file.rename(apk.path);
    // Same app, newer version, same signing key - checked before the system
    // installer opens, so the user gets a clear reason instead of a cryptic
    // "app not installed".
    try {
      const ch = MethodChannel('wird/apk');
      final installed = await ch.invokeMapMethod<String, dynamic>('installed');
      final downloaded = await ch.invokeMapMethod<String, dynamic>('inspect', {
        'path': apk.path,
      });
      final why = checkApkIdentity(
        installed: installed,
        downloaded: downloaded,
        expectedVersionCode: expectedVersionCode,
      );
      if (why != null) {
        try {
          await apk.delete();
        } catch (_) {}
        throw UpdateDownloadException(why, UpdateFailure.identity);
      }
    } on UpdateDownloadException {
      rethrow;
    } catch (e) {
      try {
        await apk.delete();
      } catch (_) {}
      throw UpdateDownloadException(
        'Could not check the downloaded update',
        UpdateFailure.identity,
      );
    }
    await OpenFilex.open(
      apk.path,
      type: 'application/vnd.android.package-archive',
    );
  }
}

/// Compares the downloaded APK with the installed app. Returns a reason to
/// refuse it, or null. Pure so it can be unit-tested.
String? checkApkIdentity({
  required Map<String, dynamic>? installed,
  required Map<String, dynamic>? downloaded,
  int? expectedVersionCode,
}) {
  if (installed == null) return 'Could not read the installed app';
  if (downloaded == null) return 'Downloaded file is not a valid app';
  if (downloaded['packageName'] != installed['packageName']) {
    return 'Downloaded file is a different app';
  }
  final newCode = (downloaded['versionCode'] as num?)?.toInt() ?? 0;
  final oldCode = (installed['versionCode'] as num?)?.toInt() ?? 0;
  if (newCode <= oldCode) {
    return 'Downloaded file is not newer than this version';
  }
  if (expectedVersionCode != null && newCode != expectedVersionCode) {
    return 'Downloaded file is not the expected version';
  }
  final have = {...?(installed['certs'] as List?)?.cast<String>()};
  final got = {...?(downloaded['certs'] as List?)?.cast<String>()};
  if (have.isEmpty || got.isEmpty || have.intersection(got).isEmpty) {
    return 'Downloaded file is signed by a different key';
  }
  return null;
}

/// Checks a finished APK download. Returns a reason it's unusable, or null.
/// Pure so it can be unit-tested without a network.
String? verifyApkDownload({
  required int received,
  required int expectedLength,
  required List<int> firstBytes,
  required String actualSha256,
  String? expectedSha256,
}) {
  if (received == 0) return 'Download was empty';
  if (expectedLength > 0 && received != expectedLength) {
    return 'Download was incomplete';
  }
  // An APK is a zip file: it starts with "PK".
  if (firstBytes.length < 2 || firstBytes[0] != 0x50 || firstBytes[1] != 0x4B) {
    return 'Downloaded file is not an APK';
  }
  if (expectedSha256 != null &&
      expectedSha256.isNotEmpty &&
      actualSha256.toLowerCase() != expectedSha256.toLowerCase()) {
    return 'Downloaded file failed its integrity check';
  }
  return null;
}

class _DigestSink implements Sink<Digest> {
  late Digest value;
  @override
  void add(Digest data) => value = data;
  @override
  void close() {}
}

final appUpdateServiceProvider = Provider<AppUpdateService>(
  (ref) => AppUpdateService(),
);

/// One-shot update check (cached for the session). Watch it to show a banner;
/// `ref.refresh` it for a manual "check now".
final updateCheckProvider = FutureProvider<UpdateInfo?>(
  (ref) => ref.watch(appUpdateServiceProvider).checkForUpdate(),
);

/// update.json ABI key for this device ('arm64-v8a', 'armeabi-v7a',
/// 'x86_64'), read from the Dart VM's platform string, or null.
String? currentAbiKey() => abiKeyFromVersion(Platform.version);

String? abiKeyFromVersion(String version) {
  if (version.contains('android_arm64')) return 'arm64-v8a';
  if (version.contains('android_arm')) return 'armeabi-v7a';
  if (version.contains('android_x64')) return 'x86_64';
  return null;
}

/// The APK for this device: `apks[abi].url` when the manifest lists per-ABI
/// builds, else the single `apkUrl`.
String? pickApkUrl(Map<String, dynamic> json, String? abiKey) {
  final entry = _abiEntry(json, abiKey);
  return (entry?['url'] as String?) ?? json['apkUrl'] as String?;
}

/// The hash matching [pickApkUrl]'s choice.
String? pickApkSha256(Map<String, dynamic> json, String? abiKey) {
  final entry = _abiEntry(json, abiKey);
  if (entry != null) return entry['sha256'] as String?;
  return json['sha256'] as String?;
}

Map<String, dynamic>? _abiEntry(Map<String, dynamic> json, String? key) {
  final apks = json['apks'];
  if (apks is! Map || key == null) return null;
  final entry = apks[key];
  return entry is Map<String, dynamic> && entry['url'] is String ? entry : null;
}
