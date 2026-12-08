"""Replays the app's new live reveal on reciter audio: same 3 s tick, 2 s minimum new audio,
1.5 s overlap, window moves only when the Dart side reveals more. The Dart side (advanceReveal)
runs afterwards from the recorded chunk transcripts, so the window rule here uses a stand-in:
it advances whenever the chunk produced any words (what advanceReveal does for clean audio)."""
import wave, array, time, json, sys
from pywhispercpp.model import Model
m = Model('model/ggml-tarteel.bin', language='ar', suppress_non_speech_tokens=True, no_context=True, print_progress=False, print_realtime=False, n_threads=4)
def tr(samples):
    w = wave.open('seg.wav', 'wb'); w.setnchannels(1); w.setsampwidth(2); w.setframerate(16000); w.writeframes(samples.tobytes()); w.close()
    t = time.time(); txt = ' '.join(s.text for s in m.transcribe('seg.wav')).strip(); return txt, time.time() - t
out = {}
for name, files in {
    'husary': [f'audio/Husary_128kbps_00100{a}.wav' for a in range(1, 8)],
    'alafasy': [f'audio/Alafasy_128kbps_00100{a}.wav' for a in range(1, 8)],
    'both_95s': [f'audio/{r}_00100{a}.wav' for r in ('Husary_128kbps', 'Alafasy_128kbps') for a in range(1, 8)],
}.items():
    pcm = array.array('h')
    for f in files:
        w = wave.open(f); pcm.frombytes(w.readframes(w.getnframes()))
    total = len(pcm) / 16000; R = 16000
    win, last, t, chunks = 0, 0, 3.0, []
    while t < total + 3:
        end = int(min(t, total) * R)
        if end - last >= 2 * R:
            last = end
            frm = max(0, win - int(1.5 * R))
            txt, dt = tr(pcm[frm:end])
            chunks.append({'t': round(end / R, 1), 'read_s': round((end - frm) / R, 1), 'secs': round(dt, 2), 'heard': txt})
            if txt: win = end
            elif end - win > 12 * R: win = end - 4 * R
        t += 3
    # final pass, cut at the quietest point between 15 and 25 s (same as pauseCuts)
    cuts, s = [], 0
    while len(pcm) - s > 25 * R:
        best, be = s + 25 * R, None
        for f in range(s + 15 * R, s + 25 * R - 320, 320):
            e = sum(x * x for x in pcm[f:f + 320])
            if be is None or e < be: be, best = e, f + 160
        cuts.append(best); s = best
    cuts.append(len(pcm)); parts, s, ft = [], 0, 0
    for c in cuts:
        txt, dt = tr(pcm[s:c]); parts.append(txt); ft += dt; s = c
    whole, wt = tr(pcm)
    out[name] = {'total_s': round(total, 1), 'chunks': chunks, 'final_chunked': ' '.join(parts), 'final_secs': round(ft, 2), 'final_whole_old': whole, 'whole_secs': round(wt, 2), 'pieces': len(cuts)}
    print(name, round(total, 1), 's  max pass', max(c['secs'] for c in chunks), 's  final pieces', len(cuts), flush=True)
json.dump(out, open('reveal_new.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
