"""Озвучує приклади розділу «Правила мови» (t_*.ogg) і перевіряє їх.

Голоси ті самі, що в реченнях застосунків: UK — Kokoro bf_emma,
USA — Kokoro af_heart, DE — Piper Eva, FR / ES / IT — Supertonic.
Кожен запис слухає розпізнавач з телефону; якщо почуто не те, робимо
ще дублі й лишаємо найкращий. Наявні файли пропускає.

  pip install sherpa-onnx soundfile scipy piper-tts
  pip install onnx onnxruntime misaki spacy phonemizer-fork espeakng-loader  (для UK і USA, ще модель en_core_web_sm)
  bash tools/get_asr_model.sh
  python3 tools/grammar/make_audio_grammar.py uk        (або usa de fr es it)
  python3 tools/grammar/make_audio_grammar.py fr --redo t_ca_marche__.ogg
"""
from __future__ import annotations

import argparse
import re
import sys
import unicodedata
from difflib import SequenceMatcher
from math import gcd
from pathlib import Path

import numpy as np
import sherpa_onnx as so
import soundfile as sf
from scipy.signal import resample_poly

from build_grammar import ROOT, examples, file_key

VOICES = ROOT / 'build' / 'voices'
AUDIO = {'uk': 'audio', **{x: f'audio_{x}' for x in ('de', 'fr', 'es', 'it')}, 'usa': 'audio_us'}
KOKORO = 'kokoro-multi-lang-v1_0'
KOKORO_SID = {'uk': 21, 'usa': 3}
EVA = 'vits-piper-de_DE-eva_k-x_low'
# Що синтезатор читає не так: як сказати. На екрані лишається звичайне.
SAY_AS = {'de': {'1900': 'neunzehnhundert'}, 'es': {'1900': 'mil novecientos'}, 'it': {'1900': 'millenovecento'}}

sys.path += [str(ROOT / 'tools' / x) for x in ('fr', 'es', 'it')]
from make_audio_es import finish, model  # noqa: E402


class Kokoro:
    """Kokoro через onnxruntime: модель видає ще й тривалість кожного звука.

    На самому початку Kokoro додає дзижчання, тому, як і в
    tools/kokoro/make_audio.py, кажемо «Say: …» і відрізаємо це за таймінгом.
    """

    def __init__(self, ed: str):
        import onnx
        import onnxruntime as ort
        import espeakng_loader
        from misaki import en, espeak
        from phonemizer.backend.espeak.wrapper import EspeakWrapper
        EspeakWrapper.set_library(espeakng_loader.get_library_path())
        EspeakWrapper.set_data_path(espeakng_loader.get_data_path())
        d = model(KOKORO, VOICES)
        m = onnx.load(d / 'model.onnx')
        clip = next(n for n in m.graph.node if n.op_type == 'Clip' and n.input[0] == '/Round_output_0')
        m.graph.output.append(onnx.helper.make_tensor_value_info(clip.output[0], onnx.TensorProto.FLOAT, None))
        opts = ort.SessionOptions()
        opts.intra_op_num_threads = 1
        self.sess = ort.InferenceSession(m.SerializeToString(), opts, providers=['CPUExecutionProvider'])
        self.outs = ['audio', clip.output[0]]
        self.ids = {}
        for line in (d / 'tokens.txt').read_text(encoding='utf-8').splitlines():
            sym, num = line.rsplit(' ', 1)
            self.ids[sym or ' '] = int(num)
        self.style = np.fromfile(d / 'voices.bin', np.float32).reshape(-1, 510, 256)[KOKORO_SID[ed]]
        british = ed == 'uk'
        self.g2p = en.G2P(trf=False, british=british, fallback=espeak.EspeakFallback(british=british))
        self.rate = 24000

    def say(self, text: str, take: int) -> np.ndarray:
        # Голос без випадковості: дублі різняться швидкістю.
        speed = (0.9, 0.85, 0.95, 0.8, 1.0)[take % 5]
        ph = self.g2p('Say: ' + text)[0]
        skip = ph.index(':') + 2  # перший звук тексту після «: »
        missing = set(ph) - set(self.ids)
        assert not missing, f'{text}: {missing}'
        ids = [0, *(self.ids[c] for c in ph), 0]
        a, dur = self.sess.run(self.outs, {'tokens': np.array([ids], np.int64),
                                           'style': self.style[len(ph) - 1][None],
                                           'speed': np.array([speed], np.float32)})
        a, dur = a.reshape(-1), dur.reshape(-1)
        assert len(dur) == len(ids)
        # Один кадр — 600 відліків; пробіл перед словом ділимо навпіл.
        start = int((dur[:skip].sum() + dur[skip] / 2) * 600)
        win = 120
        lo = max(start - 1200, 0)
        cuts = range(lo, start + 480, win // 2)
        at = min(cuts, key=lambda i: float(np.square(a[i:i + win]).sum()))
        a = a[at:].copy()
        a[:win] *= np.linspace(0, 1, win, dtype=np.float32)
        return a


class Eva:
    def __init__(self):
        from piper_tts import PiperVoice
        d = model(EVA, VOICES)
        self.voice = PiperVoice.load(d / 'de_DE-eva_k-x_low.onnx')
        self.rate = self.voice.config.sample_rate

    def say(self, text: str, take: int) -> np.ndarray:
        return np.concatenate([c.audio_float_array for c in self.voice.synthesize(text)]).astype(np.float32)


class Super:
    def __init__(self, ed: str):
        m = __import__(f'make_audio_{ed}')
        self.v = m.Supertonic(VOICES, m.MAIN_SID)
        self.rate = self.v.rate

    def say(self, text: str, take: int) -> np.ndarray:
        return self.v.say(text, False)


def recognizer(ed: str):
    d = ROOT / 'assets' / {'uk': 'asr', 'usa': 'asr'}.get(ed, f'asr_{ed}')
    if ed == 'fr':
        parts = [str(d / f'{p}.onnx') for p in ('encoder', 'decoder', 'joiner')]
        return so.OnlineRecognizer.from_transducer(str(d / 'tokens.txt'), *parts, num_threads=1)
    parts = [str(d / f'{p}.int8.onnx') for p in ('encoder', 'decoder', 'joiner')]
    kind = {} if ed in ('uk', 'usa') else {'model_type': 'nemo_transducer'}
    return so.OfflineRecognizer.from_transducer(*parts, str(d / 'tokens.txt'), num_threads=1, **kind)


def hear(rec, a: np.ndarray, rate: int, pad: float) -> str:
    g = gcd(rate, 16000)
    a = resample_poly(a, 16000 // g, rate // g).astype(np.float32)
    a = a * (0.5 / max(0.01, float(np.abs(a).max())))
    z = np.zeros(int(pad * 16000), np.float32)
    a = np.concatenate([z, a, z])
    st = rec.create_stream()
    st.accept_waveform(16000, a)
    if isinstance(rec, so.OnlineRecognizer):
        st.input_finished()
        while rec.is_ready(st):
            rec.decode_stream(st)
        return rec.get_result(st).strip()
    rec.decode_stream(st)
    return st.result.text.strip()


def key(text: str) -> str:
    t = ''.join(c for c in unicodedata.normalize('NFD', text.lower()) if not unicodedata.combining(c))
    return re.sub(r'[\W_]', '', t.replace('ß', 'ss').replace('œ', 'oe'))


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('ed', choices=list(AUDIO))
    ap.add_argument('--takes', type=int, default=5)
    ap.add_argument('--part', default='0/1', help='частина роботи, напр. 1/3 (для паралельного запуску)')
    ap.add_argument('--redo', default='', help='імена файлів через кому')
    args = ap.parse_args()
    lang = 'en' if args.ed in ('uk', 'usa') else args.ed
    out = ROOT / 'assets' / AUDIO[args.ed]
    redo = set(filter(None, args.redo.split(',')))
    todo = []
    for ed, text in examples(lang):
        name = f't_{file_key(text, lang)}.ogg'
        if ed == args.ed and (name in redo or not redo and not (out / name).exists()):
            todo.append((name, text))
    k, n = map(int, args.part.split('/'))
    todo = todo[k::n]
    voice = Kokoro(args.ed) if lang == 'en' else Eva() if lang == 'de' else Super(args.ed)
    rec, bad = recognizer(args.ed), 0
    for name, text in todo:
        best = (-1.0, '', None)
        for take in range(args.takes):
            said = text
            for w, spelled in SAY_AS.get(lang, {}).items():
                said = said.replace(w, spelled)
            a = finish(voice.say(said, take), voice.rate)
            heard = hear(rec, a, voice.rate, 0.25 if lang == 'en' else 1)  # у довгій тиші англійська модель чує зайве
            score = SequenceMatcher(None, key(text), key(heard)).ratio()
            if score > best[0]:
                best = (score, heard, a)
            if score == 1:
                break
        sf.write(out / name, best[2], voice.rate, format='OGG', subtype='VORBIS')
        if best[0] < 1:
            bad += 1
            print(f'{best[0]:.2f}\t{name}\t{text}\t-> {best[1]}', flush=True)
    print(f'{args.ed}: записано {len(todo)}, розпізнавач почув інакше: {bad}')


if __name__ == '__main__':
    main()
