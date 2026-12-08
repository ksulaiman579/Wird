import 'dart:typed_data';

/// A mono 16-bit PCM WAV file around [pcm] (little-endian samples).
Uint8List wavBytes(Uint8List pcm, {int sampleRate = 16000}) {
  final b = ByteData(44);
  void s(int o, String t) {
    for (var i = 0; i < 4; i++) {
      b.setUint8(o + i, t.codeUnitAt(i));
    }
  }

  s(0, 'RIFF');
  b.setUint32(4, 36 + pcm.length, Endian.little);
  s(8, 'WAVE');
  s(12, 'fmt ');
  b.setUint32(16, 16, Endian.little);
  b.setUint16(20, 1, Endian.little); // PCM
  b.setUint16(22, 1, Endian.little); // mono
  b.setUint32(24, sampleRate, Endian.little);
  b.setUint32(28, sampleRate * 2, Endian.little);
  b.setUint16(32, 2, Endian.little);
  b.setUint16(34, 16, Endian.little);
  s(36, 'data');
  b.setUint32(40, pcm.length, Endian.little);
  return Uint8List.fromList([...b.buffer.asUint8List(), ...pcm]);
}

/// PCM bytes as 16-bit samples (drops a trailing odd byte).
Int16List samplesOf(Uint8List pcm) {
  final even = pcm.length - pcm.length % 2;
  return Int16List.view(Uint8List.fromList(pcm.sublist(0, even)).buffer);
}
