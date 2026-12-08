import wave, array, time, json
from pywhispercpp.model import Model
m = Model('model/ggml-tarteel.bin', language='ar', suppress_non_speech_tokens=True, no_context=True, print_progress=False, print_realtime=False, n_threads=4)
R = 16000
def tr(x):
    w = wave.open('seg.wav', 'wb'); w.setnchannels(1); w.setsampwidth(2); w.setframerate(R); w.writeframes(x.tobytes()); w.close()
    t = time.time(); s = ' '.join(z.text for z in m.transcribe('seg.wav')).strip(); return s, time.time() - t
def cuts(pcm, lo, hi):
    out, s = [], 0
    while len(pcm) - s > hi * R:
        best, be = s + hi * R, None
        for f in range(s + int(lo * R), s + hi * R - 320, 320):
            e = sum(x * x for x in pcm[f:f + 320])
            if be is None or e < be: be, best = e, f + 160
        out.append(best); s = best
    return out + [len(pcm)]
res = {}
for name, files in {'husary': [f'audio/Husary_128kbps_00100{a}.wav' for a in range(1, 8)],
                    'alafasy': [f'audio/Alafasy_128kbps_00100{a}.wav' for a in range(1, 8)]}.items():
    pcm = array.array('h')
    for f in files:
        w = wave.open(f); pcm.frombytes(w.readframes(w.getnframes()))
    for lo, hi in ((3, 12), (3, 14)):
        parts, s, tt = [], 0, 0
        cs = cuts(pcm, lo, hi)
        for c in cs:
            t, dt = tr(pcm[s:c]); parts.append(t); tt += dt; s = c
        res[f'{name}_{lo}-{hi}'] = {'heard': ' '.join(parts), 'pieces': len(cs), 'secs': round(tt, 2), 'parts': parts}
        print(name, lo, hi, len(cs), 'pieces', round(tt, 2), 's', flush=True)
json.dump(res, open('cut_test.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
