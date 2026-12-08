import wave, array, time, json
from pywhispercpp.model import Model
m = Model('model/ggml-tarteel.bin', language='ar', suppress_non_speech_tokens=True, no_context=True, print_progress=False, print_realtime=False, n_threads=4)
R, F = 16000, 320
def tr(x):
    w = wave.open('seg.wav', 'wb'); w.setnchannels(1); w.setsampwidth(2); w.setframerate(R); w.writeframes(x.tobytes()); w.close()
    t = time.time(); s = ' '.join(z.text for z in m.transcribe('seg.wav')).strip(); return s, time.time() - t
def pause_cuts(pcm, merge_max=12, min_pause=0.3, rel=0.08):
    e = [sum(x * x for x in pcm[i:i + F]) / F for i in range(0, len(pcm) - F, F)]
    thr = rel * (sum(e) / len(e))
    cuts, run = [], 0
    for i, v in enumerate(e):
        if v < thr: run += 1
        else:
            if run * F >= min_pause * R: cuts.append((i - run // 2) * F)
            run = 0
    cuts = [c for c in cuts if 0.5 * R < c < len(pcm) - 0.5 * R]
    pieces, start, last = [], 0, 0
    for c in cuts + [len(pcm)]:
        if c - start > merge_max * R and last > start:
            pieces.append(last); start = last
        last = c
    return pieces + [len(pcm)]
res = {}
runs = {f'{r}': [f'audio/{r}_00100{a}.wav' for a in range(1, 8)] for r in ('Husary_128kbps', 'Alafasy_128kbps', 'Minshawy_Murattal_128kbps', 'Maher_AlMuaiqly_64kbps')}
runs['both_95s'] = runs['Husary_128kbps'] + runs['Alafasy_128kbps']
for mm, rel in ((6, .08), (8, .08), (6, .15), (0.1, .08)):
  for name, files in runs.items():
    pcm = array.array('h')
    for f in files:
        w = wave.open(f); pcm.frombytes(w.readframes(w.getnframes()))
    cs = pause_cuts(pcm, merge_max=mm, rel=rel); parts, s, tt = [], 0, 0
    for c in cs:
        t, dt = tr(pcm[s:c]); parts.append(t); tt += dt; s = c
    name2 = f'{name} m{mm} r{rel}'
    res[name2] = {'total_s': round(len(pcm) / R, 1), 'chunks': [], 'final_chunked': ' '.join(parts), 'final_secs': round(tt, 2), 'final_whole_old': '', 'whole_secs': 0, 'pieces': len(cs)}
    print(name2, len(cs), 'pieces', [round((b - a) / R, 1) for a, b in zip([0] + cs, cs)], flush=True)
json.dump(res, open('pause_eval.json', 'w', encoding='utf-8'), ensure_ascii=False)
