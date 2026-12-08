import wave, array, time, json
from pywhispercpp.model import Model
m = Model('model/ggml-tarteel.bin', language='ar', suppress_non_speech_tokens=True, no_context=True, print_progress=False, print_realtime=False, n_threads=4)
pcm = array.array('h'); bounds = []
for a in range(1, 8):
    w = wave.open(f'audio/Husary_128kbps_00100{a}.wav'); pcm.frombytes(w.readframes(w.getnframes())); bounds.append(len(pcm) / 16000)
total = len(pcm) / 16000
words_by_ayah = [4, 4, 2, 3, 4, 3, 9]
def spoken_words(t):   # words fully spoken by time t (ayah granularity)
    return sum(n for n, b in zip(words_by_ayah, bounds) if b <= t)
print(f'al-Fatihah (Husary) {total:.1f}s, 29 words')
rows = []
for full in (True, False):
    t, last_end = 3.0, 0.0
    print('\n== re-read ALL audio so far (app today)' if full else '\n== read only the NEW audio (proposed)')
    clock = 0.0; heard_words = 0
    while t <= total + 3:
        start = 0 if full else max(0, last_end - 1.0)       # 1 s overlap
        seg = pcm[int(start * 16000):int(min(t, total) * 16000)]
        w = wave.open('seg.wav', 'wb'); w.setnchannels(1); w.setsampwidth(2); w.setframerate(16000); w.writeframes(seg.tobytes()); w.close()
        t0 = time.time(); text = ' '.join(s.text for s in m.transcribe('seg.wav')).strip(); dt = time.time() - t0
        n = len(text.split())
        heard_words = n if full else heard_words + n
        print(f't={min(t,total):5.1f}s  audio read {len(seg)/16000:5.1f}s  took {dt:4.2f}s on PC (~{dt*6:4.1f}s on a phone)  words heard {min(heard_words,29):2}  spoken by now {spoken_words(min(t,total)):2}')
        last_end = min(t, total); t += 3
