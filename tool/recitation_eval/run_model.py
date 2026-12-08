import json, glob, os, time, sys
from pywhispercpp.model import Model
m = Model('model/ggml-tarteel.bin', language='ar', suppress_non_speech_tokens=True, no_context=True, print_progress=False, print_realtime=False, n_threads=4)
out = {}
for f in sorted(glob.glob('audio/*.wav')):
    t = time.time(); segs = m.transcribe(f); dt = time.time() - t
    out[os.path.basename(f)[:-4]] = {'heard': ' '.join(s.text for s in segs).strip(), 'secs': round(dt, 2)}
    print(os.path.basename(f), out[os.path.basename(f)[:-4]], flush=True)
json.dump(out, open('heard.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
