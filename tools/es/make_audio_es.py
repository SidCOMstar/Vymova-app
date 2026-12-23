"""Озвучка Vymova ES (офлайн, у хмарі або на ПК; GPU не потрібен).

Голоси (вибір Ігоря 23.12.2026), обидва Supertonic 3 (OpenRAIL):
  слова, букви, речення і твої репліки — жіночий голос 1;
  співрозмовник у діалогах — чоловічий голос 5.

Читає lib/src/es/*.dart і пише assets/audio_es/*.ogg. Наявні файли
пропускає, тож після нових слів досить запустити ще раз.

  pip install sherpa-onnx soundfile
  python3 tools/es/make_audio_es.py                -> озвучити все нове
  python3 tools/es/make_audio_es.py --redo ids.txt -> ще один дубль файлів зі списку
Моделі (сторінка k2-fsa/sherpa-onnx, випуск tts-models) завантажуються самі.
"""
from __future__ import annotations

import argparse
import re
import subprocess
import unicodedata
from pathlib import Path

import numpy as np
import soundfile as sf

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / 'lib' / 'src' / 'es'
BASE = 'https://github.com/k2-fsa/sherpa-onnx/releases/download/tts-models/'
SUPER = 'sherpa-onnx-supertonic-3-tts-int8-2026-05-11'
MAIN_SID, PARTNER_SID = 1, 5

# Слова, які синтезатор читає неточно: як їх записати
# іспанськими буквами. На екрані лишається звичайне написання.
SAY_AS = {'Kyiv': 'Kíiv', 'koala': 'koála', 'Olena': 'Oléna', 'jersey': 'jerséi',
          'kétchup': 'quéchup'}

_STR = r"'((?:[^'\\]|\\.)*)'"
_WORD = re.compile(r"Word\(" + r",\s*".join([_STR] * 5))
_SAY = re.compile(r"Say\(" + r",\s*".join([_STR] * 3) + r"(, partner: true)?")
_LETTER_WORD = re.compile(r"LetterWord\(" + _STR)
_MIN_PAIR = re.compile(r"MinPair\(" + r",\s*".join([_STR] * 4))
_READ_LINE = re.compile(r"ReadLine\(" + r",\s*".join([_STR] * 2))
_GLOSS = re.compile(r"Gloss\(" + _STR)


def unescape(s: str) -> str:
    return s.replace("\\'", "'")


def file_key(word: str) -> str:
    """Як fileKey у lib/src/edition.dart."""
    w = word.lower().replace('ñ', 'ny').replace('ü', 'ue')
    w = ''.join(c for c in unicodedata.normalize('NFD', w) if not unicodedata.combining(c))
    return re.sub('[^a-z0-9]', '_', w)


def accent_key(word: str) -> str:
    """Як accentKey у lib/src/edition.dart: papá → papa1."""
    return file_key(re.sub('[áéíóú]', lambda m: file_key(m[0]) + '1', word.lower()))


def jobs() -> list[tuple[str, str, bool]]:
    """(файл, текст, чи це співрозмовник)."""
    out = {}
    for m in _WORD.finditer((SRC / 'es_words.dart').read_text(encoding='utf-8')):
        out[f'w_{m[1]}.ogg'] = (unescape(m[2]) + '.', False)
        out[f's_{m[1]}.ogg'] = (unescape(m[5]), False)
    for m in _SAY.finditer((SRC / 'es_phrases.dart').read_text(encoding='utf-8')):
        out[f'p_{m[1]}.ogg'] = (unescape(m[2]), bool(m[4]))
    for m in _LETTER_WORD.finditer((SRC / 'es_letters.dart').read_text(encoding='utf-8')):
        out[f'x_{file_key(unescape(m[1]))}.ogg'] = (unescape(m[1]) + '.', False)
    sounds = (SRC / 'es_sounds.dart').read_text(encoding='utf-8')
    for m in _MIN_PAIR.finditer(sounds):
        for w in (m[1], m[3]):
            out[f'm_{accent_key(w)}.ogg'] = (w + '.', False)
    reading = (SRC / 'es_reading.dart').read_text(encoding='utf-8')
    for m in _READ_LINE.finditer(reading):
        out[f'r_{m[1]}.ogg'] = (unescape(m[2]), False)
    for m in _GLOSS.finditer(reading):
        out[f'g_{accent_key(m[1])}.ogg'] = (m[1] + '.', False)
    return [(k, *v) for k, v in out.items()]


def model(name: str, folder: Path) -> Path:
    if not (folder / name).exists():
        folder.mkdir(parents=True, exist_ok=True)
        print(f'Завантажую {name}...')
        curl = subprocess.Popen(['curl', '-fsSL', f'{BASE}{name}.tar.bz2'], stdout=subprocess.PIPE)
        subprocess.run(['tar', 'xj', '-C', str(folder)], stdin=curl.stdout, check=True)
    return folder / name


class Supertonic:
    def __init__(self, folder: Path, sid: int, threads: int = 1):
        import sherpa_onnx as so
        d = model(SUPER, folder)
        f = {k: str(d / f'{k}.int8.onnx')
             for k in ('duration_predictor', 'text_encoder', 'vector_estimator', 'vocoder')}
        cfg = so.OfflineTtsSupertonicModelConfig(tts_json=str(d / 'tts.json'),
                                                 unicode_indexer=str(d / 'unicode_indexer.bin'),
                                                 voice_style=str(d / 'voice.bin'), **f)
        self.tts = so.OfflineTts(so.OfflineTtsConfig(model=so.OfflineTtsModelConfig(supertonic=cfg, num_threads=threads)))
        self.gen = so.GenerationConfig()
        self.gen.sid, self.gen.num_steps, self.gen.extra = sid, 8, {'lang': 'es'}
        self.rate = self.tts.sample_rate

    def say(self, text: str, word: bool) -> np.ndarray:
        for w, spelled in SAY_AS.items():
            text = re.sub(rf'(?i)(?<![\w-]){w}(?![\w-])', spelled, text)
        # Окремі слова трохи повільніше: так чіткіше чути кожен звук.
        self.gen.speed = 0.88 if word else 0.95
        return np.array(self.tts.generate(text, self.gen).samples, dtype=np.float32)


def finish(audio: np.ndarray, rate: int) -> np.ndarray:
    """Обрізає тишу з запасом і вирівнює гучність двох голосів."""
    a = audio.astype(np.float32)
    loud = np.nonzero(np.abs(a) > 0.004)[0]
    if len(loud):
        a = a[max(loud[0] - int(0.05 * rate), 0):loud[-1] + int(0.15 * rate)]
    peak = float(np.abs(a).max()) or 1.0
    pad = np.zeros(int(0.05 * rate), np.float32)
    return np.concatenate([pad, a * (0.85 / peak), pad])


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', type=Path, default=ROOT / 'assets' / 'audio_es')
    ap.add_argument('--voices', type=Path, default=ROOT / 'build' / 'voices')
    ap.add_argument('--redo', type=Path, help='список імен (w_gato.ogg…), які переписати')
    ap.add_argument('--part', default='0/1', help='частина роботи, напр. 1/4 (для паралельного запуску)')
    args = ap.parse_args()
    redo = set(args.redo.read_text(encoding='utf-8').split()) if args.redo else set()
    k, n = map(int, args.part.split('/'))
    args.out.mkdir(parents=True, exist_ok=True)
    todo = [j for j in jobs() if (j[0] in redo if redo else not (args.out / j[0]).exists())][k::n]
    print(f'Файлів: {len(todo)}')
    voices = {}
    for name, text, partner in todo:
        if partner not in voices:
            voices[partner] = Supertonic(args.voices, PARTNER_SID if partner else MAIN_SID)
        v = voices[partner]
        audio = finish(v.say(text, name[0] in 'wxmg'), v.rate)
        sf.write(args.out / name, audio, v.rate, format='OGG', subtype='VORBIS')


if __name__ == '__main__':
    main()
