"""Озвучка Vymova DE голосами Piper (офлайн, на ПК).

Голоси (вибір Ігоря 2026-12-20):
  окремі слова (w_, x_) і співрозмовник у діалогах — de_DE-thorsten-high;
  речення до слів (s_) і твої репліки (p_) — de_DE-eva_k-x_low.
Тренажер звуків (m_) і словничок читання (g_) — Thorsten, речення текстів (r_) — Eva.

Читає de_words.dart, de_phrases.dart, de_phrases_more.dart, de_letters.dart,
de_sounds.dart і de_reading.dart з цієї ж папки
(або з lib/src/de у репозиторії) і пише audio_de/*.ogg. Наявні файли
пропускає, тож після нових слів досить запустити ще раз.

  python make_audio_de.py            -> озвучити все нове
  python make_audio_de.py --redo ids.txt  -> переписати файли зі списку
"""
from __future__ import annotations

import argparse
import re
import sys
import time
from pathlib import Path

import numpy as np
import soundfile as sf
from piper_tts import PiperVoice, SynthesisConfig
from piper_tts.download_voices import download_voice

HERE = Path(__file__).resolve().parent
VOICES_DIR = HERE / 'voices'
WORD_VOICE = 'de_DE-thorsten-high'
SENT_VOICE = 'de_DE-eva_k-x_low'
PARTNER_VOICE = 'de_DE-thorsten-high'

_STR = r"'((?:[^'\\]|\\.)*)'"
_WORD = re.compile(r"Word\(\s*" + r",\s*".join([_STR] * 5))
_SAY = re.compile(r"Say\(\s*" + r",\s*".join([_STR] * 3) + r"(\s*,\s*partner:\s*true)?")
_LETTER_WORD = re.compile(r"LetterWord\(\s*" + _STR)
_MIN_PAIR = re.compile(r"MinPair\(\s*" + r",\s*".join([_STR] * 4))
_READ_LINE = re.compile(r"ReadLine\(\s*" + r",\s*".join([_STR] * 2))
_GLOSS = re.compile(r"Gloss\(\s*" + _STR)


def unescape(s: str) -> str:
    return s.replace("\\'", "'")


def file_key(word: str) -> str:
    """Як fileKey у lib/src/edition.dart."""
    w = word.lower().replace('ä', 'ae').replace('ö', 'oe').replace('ü', 'ue').replace('ß', 'ss')
    return re.sub('[^a-z0-9]', '_', w)


def find(name: str) -> Path:
    for p in (HERE / name, HERE.parents[1] / 'lib' / 'src' / 'de' / name):
        if p.exists():
            return p
    sys.exit(f'Не знайшов {name} поруч зі скриптом')


def jobs() -> list[tuple[str, str, str]]:
    """(файл, текст, голос)."""
    out = []
    words = find('de_words.dart').read_text(encoding='utf-8')
    for m in _WORD.finditer(words):
        wid, de, sent = m[1], unescape(m[2]), unescape(m[5])
        out.append((f'w_{wid}.ogg', de, WORD_VOICE))
        out.append((f's_{wid}.ogg', sent, SENT_VOICE))
    phrases = ''.join(find(n).read_text(encoding='utf-8')
                      for n in ('de_phrases.dart', 'de_phrases_more.dart'))
    for m in _SAY.finditer(phrases):
        out.append((f'p_{m[1]}.ogg', unescape(m[2]), PARTNER_VOICE if m[4] else SENT_VOICE))
    letters = find('de_letters.dart').read_text(encoding='utf-8')
    seen = set()
    for m in _LETTER_WORD.finditer(letters):
        w = unescape(m[1])
        if w not in seen:
            seen.add(w)
            out.append((f'x_{file_key(w)}.ogg', w, WORD_VOICE))
    sounds = find('de_sounds.dart').read_text(encoding='utf-8')
    seen = set()
    for m in _MIN_PAIR.finditer(sounds):
        for w in (unescape(m[1]), unescape(m[3])):
            if file_key(w) not in seen:
                seen.add(file_key(w))
                out.append((f'm_{file_key(w)}.ogg', w, WORD_VOICE))
    reading = find('de_reading.dart').read_text(encoding='utf-8')
    for m in _READ_LINE.finditer(reading):
        out.append((f'r_{m[1]}.ogg', unescape(m[2]), SENT_VOICE))
    for m in _GLOSS.finditer(reading):
        w = unescape(m[1])
        out.append((f'g_{file_key(w)}.ogg', w, WORD_VOICE))
    return out


def trim(audio: np.ndarray, rate: int) -> np.ndarray:
    # Поріг низький, а запас у кінці великий: тихе -e в кінці слова
    # (Woche, Jacke) не можна обрізати.
    loud = np.nonzero(np.abs(audio) > 0.002)[0]
    if len(loud) == 0:
        return audio
    a = audio[max(loud[0] - int(0.05 * rate), 0):loud[-1] + int(0.2 * rate)]
    return np.concatenate([np.zeros(int(0.05 * rate), np.float32), a])


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', type=Path, default=HERE / 'audio_de')
    ap.add_argument('--redo', type=Path, default=None,
                    help='файл зі списком імен (w_katze.ogg…), які переписати')
    ap.add_argument('--slow', type=float, default=None,
                    help='повільніше (>1) чи швидше (<1); за замовчуванням '
                         'Thorsten 1.1 (чіткіше для окремих слів), Eva 1.0')
    args = ap.parse_args()
    redo = set()
    if args.redo:
        redo = {l.strip() for l in args.redo.read_text(encoding='utf-8').splitlines() if l.strip()}
    args.out.mkdir(parents=True, exist_ok=True)
    todo = [j for j in jobs() if j[0] in redo or not (args.out / j[0]).exists()]
    print(f'Нових файлів: {len(todo)}')
    if not todo:
        return
    VOICES_DIR.mkdir(exist_ok=True)
    voices = {}
    for name in {v for _, _, v in todo}:
        if not (VOICES_DIR / f'{name}.onnx').exists():
            print(f'Завантажую голос {name}...')
            download_voice(name, VOICES_DIR)
        voices[name] = PiperVoice.load(VOICES_DIR / f'{name}.onnx')
    speed = {WORD_VOICE: 1.1, SENT_VOICE: 1.0}
    t0 = time.time()
    for i, (fname, text, vname) in enumerate(todo, 1):
        v = voices[vname]
        cfg = SynthesisConfig(length_scale=args.slow or speed.get(vname, 1.0))
        audio = np.concatenate([c.audio_float_array for c in v.synthesize(text, syn_config=cfg)])
        audio = trim(audio.astype(np.float32), v.config.sample_rate)
        sf.write(args.out / fname, audio, v.config.sample_rate, format='OGG', subtype='VORBIS')
        if i % 50 == 0 or i == len(todo):
            print(f'  {i}/{len(todo)}  ({time.time() - t0:.0f} с)')
    print(f'Готово: {args.out}')


if __name__ == '__main__':
    main()
