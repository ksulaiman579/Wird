import wave, array, json, time
from pywhispercpp.model import Model
m = Model('model/ggml-tarteel.bin', language='ar', suppress_non_speech_tokens=True, no_context=True, print_progress=False, print_realtime=False, n_threads=4)
cuts = json.load(open('dart_cuts.json')); res = {}
for r, cs in cuts.items():
    pcm = array.array('h')
    for a in range(1, 8):
        w = wave.open(f'audio/{r}_00100{a}.wav'); pcm.frombytes(w.readframes(w.getnframes()))
    parts, s, tt = [], 0, 0
    for c in cs:
        w = wave.open('seg.wav', 'wb'); w.setnchannels(1); w.setsampwidth(2); w.setframerate(16000); w.writeframes(pcm[s:c].tobytes()); w.close()
        t = time.time(); parts.append(' '.join(z.text for z in m.transcribe('seg.wav')).strip()); tt += time.time() - t; s = c
    res[r] = {'total_s': round(len(pcm) / 16000, 1), 'chunks': [], 'final_chunked': ' '.join(parts), 'final_secs': round(tt, 2), 'final_whole_old': '', 'whole_secs': 0, 'pieces': len(cs)}
json.dump(res, open('dart_cut_eval.json', 'w', encoding='utf-8'), ensure_ascii=False)
