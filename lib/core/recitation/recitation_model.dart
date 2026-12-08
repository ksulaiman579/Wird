// The on-device recitation model. The real one (whisper.cpp through FFI)
// only exists on phones and desktop; the web build (PWA) gets a stand-in
// that reports "not available", so the PWA still compiles.
export 'recitation_model_stub.dart' if (dart.library.ffi) 'recitation_model_io.dart';
