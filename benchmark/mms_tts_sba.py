"""Generate speech with Meta MMS TTS for Ngambay (sba).

Usage: python mms_tts_sba.py sentences.txt out/

The model facebook/mms-tts-sba is licensed CC BY-NC 4.0 (non-commercial).
It is downloaded at run time and not redistributed. Output audio is synthetic.
Input sentences must be written and checked by native Ngambay speakers.
Quality is not measured by this script: native speakers rate the output (see README).
"""
import sys
from pathlib import Path

import torch
from scipy.io import wavfile
from transformers import AutoTokenizer, VitsModel

MODEL_ID = "facebook/mms-tts-sba"


def main(src: str, out_dir: str) -> None:
    lines = [l.strip() for l in Path(src).read_text(encoding="utf-8").splitlines()]
    lines = [l for l in lines if l and not l.startswith("#")]
    if not lines:
        sys.exit("sentences.txt is empty: add Ngambay sentences checked by a native speaker.")

    out = Path(out_dir)
    out.mkdir(parents=True, exist_ok=True)
    tokenizer = AutoTokenizer.from_pretrained(MODEL_ID)
    model = VitsModel.from_pretrained(MODEL_ID)
    model.eval()

    for i, text in enumerate(lines, 1):
        inputs = tokenizer(text, return_tensors="pt")
        with torch.no_grad():
            wav = model(**inputs).waveform[0].cpu().numpy()
        path = out / f"synthetic-mms-sba-{i:02d}.wav"
        wavfile.write(path, model.config.sampling_rate, wav)
        print(f"{path}  <-  {text}")

    print("Done. These files are SYNTHETIC. Ask native speakers to rate them (see README).")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2])
