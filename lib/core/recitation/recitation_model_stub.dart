/// Web stand-in for [RecitationModel]: recitation checking needs the
/// on-device model, which the browser can't run.
class RecitationModel {
  static const url = '';
  static const sha256Hex = '';
  static const sizeBytes = 0;

  static Future<bool> isInstalled() async => false;

  static Future<bool> download({void Function(double)? onProgress}) async => false;

  static Future<String> transcribe(String wavPath) async =>
      throw UnsupportedError('Recitation checking is not available on the web');
}
