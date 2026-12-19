"""Озвучує всі слова й речення Repeat британськими голосами Kokoro.

Запуск (найпростіше): двічі клацнути run.bat.
Вручну:  python make_audio.py               -> усі слова й речення
         python make_audio.py --samples     -> приклади всіх британських голосів
         python make_audio.py --voice bm_george --speed 0.85
         python make_audio.py --usa             -> американські голоси (Vymova USA),
                                                   файли в audio_us/
         python make_audio.py --usa --samples   -> приклади американських голосів

Результат: папка audio/ з файлами w_<id>.ogg (слово), s_<id>.ogg (речення)
p_<id>.ogg (фрази з розділу «Речення та діалоги», файл phrases.dart)
m_<слово>.ogg (тренажер звуків, файл sounds.dart),
r_<id>.ogg (речення текстів) і g_<слово>.ogg (словничок читання,
файли reading_texts.dart і reading.dart).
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
# Американські голоси Kokoro (lang_code 'a') для Vymova USA.
AMERICAN_VOICES = [
    'af_heart', 'af_bella', 'af_nicole', 'af_aoede', 'af_kore', 'af_sarah',
    'am_michael', 'am_fenrir', 'am_puck', 'am_echo',
]
ALL_VOICES = BRITISH_VOICES + AMERICAN_VOICES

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


_LETTER_WORD = re.compile(r"LetterWord\(\s*" + _STR)


def load_letter_words(dart_file: Path) -> list[str]:
    """Унікальні слова з розділу «Букви» (lib/src/letters.dart)."""
    text = dart_file.read_text(encoding='utf-8')
    seen: dict[str, None] = {}
    for m in _LETTER_WORD.finditer(text):
        seen.setdefault(m[1].replace("\\'", "'"), None)
    return list(seen)


_SAY = re.compile(r"Say\(\s*" + r",\s*".join([_STR] * 3) + r"(\s*,\s*partner:\s*true)?")


def load_phrases(dart_file: Path) -> list[tuple[str, str, bool]]:
    """(id, фраза, чи це репліка співрозмовника) з lib/src/phrases.dart."""
    text = dart_file.read_text(encoding='utf-8')
    unescape = lambda s: s.replace("\\'", "'")
    return [(m[1], unescape(m[2]), bool(m[4])) for m in _SAY.finditer(text)]


_MIN_PAIR = re.compile(r"MinPair\(\s*" + r",\s*".join([_STR] * 4))


def load_min_pairs(dart_file: Path) -> list[str]:
    """Унікальні слова мінімальних пар (lib/src/sounds.dart)."""
    text = dart_file.read_text(encoding='utf-8')
    seen: dict[str, None] = {}
    for m in _MIN_PAIR.finditer(text):
        seen.setdefault(m[1].lower(), None)
        seen.setdefault(m[3].lower(), None)
    return list(seen)


_READ_LINE = re.compile(r"ReadLine\(\s*" + r",\s*".join([_STR] * 2))
_GLOSS = re.compile(r"Gloss\(\s*" + _STR)


def load_read_lines(dart_file: Path) -> list[tuple[str, str]]:
    """(id, речення) текстів для читання (lib/src/reading_texts.dart)."""
    text = dart_file.read_text(encoding='utf-8')
    return [(m[1], m[2].replace("\\'", "'")) for m in _READ_LINE.finditer(text)]


def load_glossary(dart_file: Path) -> list[str]:
    """Слова словничка читання (lib/src/reading.dart)."""
    text = dart_file.read_text(encoding='utf-8')
    return [m[1].replace("\\'", "'") for m in _GLOSS.finditer(text)]


_US_STR = r"(null|'(?:[^'\\]|\\.)*')"


def load_us(dart_file: Path) -> dict[str, dict[str, str]]:
    """Американські варіанти з lib/src/us_english.dart (для --usa):
    {'w': {id: слово}, 's': {id: речення слова}, 'p': {id: репліка},
     'r': {id: речення тексту}, 'g': {британське слово: американське}}."""
    text = dart_file.read_text(encoding='utf-8')
    val = lambda v: None if v == 'null' else v[1:-1].replace("\\'", "'").replace('\\$', '$')
    out = {k: {} for k in 'wsprg'}
    sections = re.split(r'^const (\w+) = ', text, flags=re.M)
    for name, body in zip(sections[1::2], sections[2::2]):
        for m in re.finditer(r"^  '((?:[^'\\]|\\.)*)': \((.*)\),$", body, re.M):
            key = m[1].replace("\\'", "'")
            vals = [val(v) for v in re.findall(_US_STR, m[2])]
            if name == 'usWords':
                if vals[0]:
                    out['w'][key] = vals[0]
                if vals[3]:
                    out['s'][key] = vals[3]
            elif name == 'usSays':
                out['p'][key] = vals[0]
            elif name == 'usReadLines':
                out['r'][key] = vals[0]
            elif name == 'usGloss' and vals[0]:
                out['g'][key] = vals[0]
    return out


def gloss_file(word: str) -> str:
    """Як glossAsset у reading.dart: g_wi-fi.ogg."""
    return 'g_' + re.sub('[^a-z0-9-]', '_', word.lower()) + '.ogg'


def find_file(name: str, given: Path | None) -> Path | None:
    if given is not None:
        return given
    for cand in (HERE / name, HERE.parent.parent / 'lib' / 'src' / name):
        if cand.exists():
            return cand
    return None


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


def trim_end(audio: np.ndarray, pad: float = 0.08) -> np.ndarray:
    """Обрізає тишу в кінці, лишає маленький запас."""
    loud = np.nonzero(np.abs(audio) > 0.01)[0]
    if len(loud) == 0:
        return audio
    return audio[:loud[-1] + int(pad * RATE)]


# Kokoro на самому початку запису додає коротке дзижчання (~70 мс, чути як
# «в» перед словом). Тому кажемо «Say: <текст>» і вирізаємо все до першого
# слова тексту за таймінгами, які повертає модель.
CARRIER = 'Say: '


def cut_point(audio: np.ndarray, start_ts: float) -> int:
    """Найтихіше місце біля початку слова (вікно 5 мс)."""
    win = int(0.005 * RATE)
    lo = max(int((start_ts - 0.05) * RATE), 0)
    hi = min(int((start_ts + 0.02) * RATE), len(audio) - win)
    if hi <= lo:
        return max(int(start_ts * RATE), 0)
    energy = [float(np.square(audio[i:i + win]).sum())
              for i in range(lo, hi, win // 2)]
    return lo + int(np.argmin(energy)) * (win // 2)


def speak(pipeline, text: str, voice: str, speed: float) -> np.ndarray:
    results = list(pipeline(CARRIER + text, voice=voice, speed=speed,
                            split_pattern=None))
    if len(results) != 1 or results[0].audio is None:
        raise RuntimeError(f'Kokoro не повернув звук для: {text}')
    r = results[0]
    audio = np.asarray(r.audio, dtype=np.float32)
    tokens = list(r.tokens or [])
    colon = next((i for i, t in enumerate(tokens) if t.text == ':'), None)
    first = tokens[colon + 1] if colon is not None and colon + 1 < len(tokens) else None
    if first is None or first.start_ts is None:
        raise RuntimeError(f'Немає таймінгів для: {text}')
    audio = audio[cut_point(audio, first.start_ts):].copy()
    fade = int(0.005 * RATE)
    audio[:fade] *= np.linspace(0, 1, fade, dtype=np.float32)
    lead = np.zeros(int(0.05 * RATE), dtype=np.float32)
    return np.concatenate([lead, trim_end(audio)])


def save(path: Path, audio: np.ndarray) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    sf.write(path, audio, RATE, format='OGG', subtype='VORBIS')


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--words', type=Path, default=None,
                    help='шлях до words.dart (за замовчуванням шукає сам)')
    ap.add_argument('--usa', action='store_true',
                    help='американська вимова для Vymova USA (папка audio_us)')
    ap.add_argument('--out', type=Path, default=None)
    ap.add_argument('--voice', default=None, choices=ALL_VOICES)
    ap.add_argument('--speed', type=float, default=0.9,
                    help='1.0 звичайна швидкість, 0.8 повільніше')
    ap.add_argument('--letters', type=Path, default=None,
                    help='шлях до letters.dart (за замовчуванням шукає сам)')
    ap.add_argument('--phrases', type=Path, default=None,
                    help='шлях до phrases.dart (за замовчуванням шукає сам)')
    ap.add_argument('--partner-voice', default=None,
                    choices=ALL_VOICES,
                    help='голос співрозмовника в діалогах')
    ap.add_argument('--force', action='store_true',
                    help='перезаписати файли, які вже є (інакше пропускає їх)')
    ap.add_argument('--redo', type=Path, default=None,
                    help='файл зі списком звуків, які треба переозвучити, '
                         'якщо вони старші за us_english.dart')
    ap.add_argument('--samples', action='store_true',
                    help='лише приклади всіх британських голосів')
    args = ap.parse_args()
    voices = AMERICAN_VOICES if args.usa else BRITISH_VOICES
    if args.out is None:
        args.out = HERE / ('audio_us' if args.usa else 'audio')
    if args.voice is None:
        args.voice = 'af_heart' if args.usa else 'bf_emma'
    if args.partner_voice is None:
        args.partner_voice = 'am_michael' if args.usa else 'bm_george'

    words_file = find_file('words.dart', args.words)
    if words_file is None:
        sys.exit('Не знайшов words.dart. Поклади його поруч зі скриптом.')
    words = load_words(words_file)
    letters_file = find_file('letters.dart', args.letters)
    letter_words = load_letter_words(letters_file) if letters_file else []
    phrases_file = find_file('phrases.dart', args.phrases)
    phrases = load_phrases(phrases_file) if phrases_file else []
    if phrases_file is None:
        print('Увага: не знайшов phrases.dart, фрази й діалоги пропускаю.')
    sounds_file = find_file('sounds.dart', None)
    pair_words = load_min_pairs(sounds_file) if sounds_file else []
    if sounds_file is None:
        print('Увага: не знайшов sounds.dart, тренажер звуків пропускаю.')

    read_file = find_file('reading_texts.dart', None)
    read_lines = load_read_lines(read_file) if read_file else []
    gloss_src = find_file('reading.dart', None)
    gloss_words = load_glossary(gloss_src) if gloss_src else []
    if read_file is None or gloss_src is None:
        print('Увага: не знайшов reading_texts.dart / reading.dart, читання пропускаю.')

    if args.usa:
        us_file = find_file('us_english.dart', None)
        if us_file is None:
            sys.exit('Не знайшов us_english.dart. Поклади його поруч зі скриптом.')
        us = load_us(us_file)
        words = [(wid, us['w'].get(wid, w), us['s'].get(wid, s))
                 for wid, w, s in words]
        phrases = [(pid, us['p'].get(pid, t), partner)
                   for pid, t, partner in phrases]
        read_lines = [(lid, us['r'].get(lid, t)) for lid, t in read_lines]
        gloss_text = us['g']
        redo = args.redo if args.redo is None or args.redo.is_absolute() else HERE / args.redo
        if redo is not None and redo.exists():
            fresh = us_file.stat().st_mtime
            n = 0
            for name in redo.read_text(encoding='utf-8').split():
                f = args.out / name
                if f.exists() and f.stat().st_mtime < fresh:
                    f.unlink()
                    n += 1
            if n:
                print(f'Переозвучу {n} файлів з американськими словами.')
        print(f"Американські заміни: {sum(len(v) for v in us.values())}")
    else:
        gloss_text = {}

    print('Завантажую Kokoro (перший раз качає модель ~330 МБ)...')
    fix_espeak_path()
    from kokoro import KPipeline
    import torch
    device = 'cuda' if torch.cuda.is_available() else 'cpu'
    print('Рахую на:', torch.cuda.get_device_name(0) if device == 'cuda'
          else 'процесорі (для відеокарти запусти gpu.bat)')
    pipeline = KPipeline(lang_code='a' if args.usa else 'b', device=device, repo_id='hexgrad/Kokoro-82M')

    if args.samples:
        out = HERE / ('samples_us' if args.usa else 'samples')
        _, word, sentence = words[0]
        for voice in voices:
            save(out / f'{voice}.ogg',
                 np.concatenate([speak(pipeline, word + '.', voice, args.speed),
                                 np.zeros(RATE // 2, dtype=np.float32),
                                 speak(pipeline, sentence, voice, args.speed)]))
            print(f'  {voice}')
        print(f'Готово. Послухай файли в {out} і обери голос.')
        return

    jobs = []
    for wid, word, sentence in words:
        jobs.append((args.out / f'w_{wid}.ogg', OVERRIDES.get(wid, word + '.'),
                     args.voice))
        jobs.append((args.out / f's_{wid}.ogg', sentence, args.voice))
    for word in letter_words:
        jobs.append((args.out / f'x_{word.lower()}.ogg',
                     OVERRIDES.get(word.lower(), word + '.'), args.voice))
    for pid, text, partner in phrases:
        jobs.append((args.out / f'p_{pid}.ogg', text,
                     args.partner_voice if partner else args.voice))
    for word in pair_words:
        jobs.append((args.out / f'm_{word}.ogg',
                     OVERRIDES.get(word, word + '.'), args.voice))
    for lid, text in read_lines:
        jobs.append((args.out / f'r_{lid}.ogg', text, args.voice))
    for word in gloss_words:
        said = gloss_text.get(word, word)
        jobs.append((args.out / gloss_file(word),
                     OVERRIDES.get(said.lower(), said + '.'), args.voice))
    todo = [job for job in jobs if args.force or not job[0].exists()]
    print(f'Файлів усього {len(jobs)}, треба озвучити {len(todo)}.')
    for i, (path, text, voice) in enumerate(todo, 1):
        save(path, speak(pipeline, text, voice, args.speed))
        print(f'[{i}/{len(todo)}] {path.name}')
    print(f'Готово: {len(todo)} нових файлів у {args.out}')


if __name__ == '__main__':
    main()
