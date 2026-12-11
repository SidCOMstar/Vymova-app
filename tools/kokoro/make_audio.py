"""Озвучує 50 слів і речень Repeat британськими голосами Kokoro.

Запуск (найпростіше): двічі клацнути run.bat.
Вручну:  python make_audio.py               -> усі слова й речення
         python make_audio.py --samples     -> приклади всіх британських голосів
         python make_audio.py --voice bm_george --speed 0.85

Результат: папка audio/ з файлами w_<id>.ogg (слово) і s_<id>.ogg (речення).
"""

import argparse
import re
import sys
from pathlib import Path

import numpy as np
import soundfile as sf

HERE = Path(__file__).resolve().parent
RATE = 24000  # Kokoro завжди видає 24 кГц
BRITISH_VOICES = [
    'bf_emma', 'bf_isabella', 'bf_alice', 'bf_lily',
    'bm_george', 'bm_lewis', 'bm_daniel', 'bm_fable',
]

# Якщо Kokoro вимовляє слово неправильно, тут можна задати вимову вручну
# (фонеми Kokoro/misaki), наприклад: 'read': '[read](/ɹˈiːd/)'.
OVERRIDES: dict[str, str] = {}

_STR = r"'((?:[^'\\]|\\.)*)'"
_WORD = re.compile(r"Word\(\s*" + r",\s*".join([_STR] * 5))


def load_words(dart_file: Path) -> list[tuple[str, str, str]]:
    """Читає (id, слово, речення) прямо з lib/src/words.dart."""
    text = dart_file.read_text(encoding='utf-8')
    unescape = lambda s: s.replace("\\'", "'")
    words = [(unescape(m[1]), unescape(m[2]), unescape(m[5]))
             for m in _WORD.finditer(text)]
    if not words:
        sys.exit(f'Не знайшов слів у {dart_file}')
    return words


def fix_espeak_path() -> None:
    """espeak-ng на Windows не відкриває свої дані зі шляху з кирилицею
    (наприклад C:\\Users\\Ігор\\...). Тоді копіюємо їх у шлях латиницею."""
    import os
    import shutil
    import espeakng_loader

    src = Path(espeakng_loader.get_data_path())
    if str(src).isascii():
        return
    base = Path(os.environ.get('PUBLIC', r'C:\Users\Public'))
    if not str(base).isascii():
        base = Path(os.environ.get('SystemDrive', 'C:') + '\\')
    dst = base / 'repeat-kokoro' / 'espeak-ng-data'
    if not (dst / 'phontab').exists():
        print(f'Копіюю дані espeak у {dst} (шлях без кирилиці)...')
        shutil.copytree(src, dst, dirs_exist_ok=True)
    espeakng_loader.get_data_path = lambda: str(dst)


def trim(audio: np.ndarray, pad: float = 0.08) -> np.ndarray:
    """Обрізає тишу на початку й в кінці, лишає маленький запас."""
    loud = np.nonzero(np.abs(audio) > 0.01)[0]
    if len(loud) == 0:
        return audio
    p = int(pad * RATE)
    return audio[max(loud[0] - p, 0):loud[-1] + p]


def speak(pipeline, text: str, voice: str, speed: float) -> np.ndarray:
    parts = [np.asarray(audio, dtype=np.float32)
             for _, _, audio in pipeline(text, voice=voice, speed=speed,
                                         split_pattern=None)
             if audio is not None]
    if not parts:
        raise RuntimeError(f'Kokoro не повернув звук для: {text}')
    return trim(np.concatenate(parts))


def save(path: Path, audio: np.ndarray) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    sf.write(path, audio, RATE, format='OGG', subtype='VORBIS')


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--words', type=Path, default=None,
                    help='шлях до words.dart (за замовчуванням шукає сам)')
    ap.add_argument('--out', type=Path, default=HERE / 'audio')
    ap.add_argument('--voice', default='bf_emma', choices=BRITISH_VOICES)
    ap.add_argument('--speed', type=float, default=0.9,
                    help='1.0 звичайна швидкість, 0.8 повільніше')
    ap.add_argument('--samples', action='store_true',
                    help='лише приклади всіх британських голосів')
    args = ap.parse_args()

    words_file = args.words
    if words_file is None:
        for cand in (HERE / 'words.dart', HERE.parent.parent / 'lib/src/words.dart'):
            if cand.exists():
                words_file = cand
                break
        else:
            sys.exit('Не знайшов words.dart. Поклади його поруч зі скриптом.')
    words = load_words(words_file)

    print('Завантажую Kokoro (перший раз качає модель ~330 МБ)...')
    fix_espeak_path()
    from kokoro import KPipeline
    pipeline = KPipeline(lang_code='b', repo_id='hexgrad/Kokoro-82M')

    if args.samples:
        out = HERE / 'samples'
        _, word, sentence = words[0]
        for voice in BRITISH_VOICES:
            save(out / f'{voice}.ogg',
                 np.concatenate([speak(pipeline, word + '.', voice, args.speed),
                                 np.zeros(RATE // 2, dtype=np.float32),
                                 speak(pipeline, sentence, voice, args.speed)]))
            print(f'  {voice}')
        print(f'Готово. Послухай файли в {out} і обери голос.')
        return

    total = len(words)
    for i, (wid, word, sentence) in enumerate(words, 1):
        save(args.out / f'w_{wid}.ogg',
             speak(pipeline, OVERRIDES.get(wid, word + '.'), args.voice, args.speed))
        save(args.out / f's_{wid}.ogg',
             speak(pipeline, sentence, args.voice, args.speed))
        print(f'[{i}/{total}] {word}')
    print(f'Готово: {total * 2} файлів у {args.out}')


if __name__ == '__main__':
    main()
