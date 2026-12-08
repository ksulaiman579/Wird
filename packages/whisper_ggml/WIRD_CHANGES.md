Local copy of whisper_ggml 2.10.0 (MIT, Hrvoje Cukman) for Wird.
Changes: removed the ffmpeg_kit dependency and the audio conversion step
(Wird records 16 kHz mono WAV itself). This drops ~15 MB of native
libraries from the app. Removed: example/, macos/, linux/, windows/ (not built).
