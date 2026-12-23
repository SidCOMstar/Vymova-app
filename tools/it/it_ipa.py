"""Італійська транскрипція (IPA) для Vymova IT.

Основа — espeak-ng (з пакета piper-tts): він знає наголос і відкриті та
закриті e, o. Далі правила, що наближають запис до словникового: подвоєні
приголосні (tt, ddʒ), j та w перед голосною, наголос перед складом. Де espeak
помиляється, виправляє tools/it/content/ipa_fix.tsv.
"""
from __future__ import annotations

import re
import unicodedata
import warnings
from pathlib import Path

warnings.filterwarnings('ignore')
from piper_tts import espeakbridge as _e  # noqa: E402
import piper_tts.voice as _v  # noqa: E402

_e.initialize(str(_v.ESPEAK_DATA_DIR))
_e.set_voice('it')

FIX_FILE = Path(__file__).parent / 'content' / 'ipa_fix.tsv'
V = 'aeiouɛɔ'
# Одна приголосна (африкати — теж одна).
C = r'(?:tʃ|dʒ|ts|dz|[bdfɡklmnŋɲprsʃtvzʎ])'
# Початок складу: приголосна + r/l/j/w.
ONSET = re.compile(rf'(?:[bdfɡkptv][rl][jw]?|{C}[jw]?|[jw])$')


def _fixes() -> dict[str, str]:
    out = {}
    if FIX_FILE.exists():
        for line in FIX_FILE.read_text(encoding='utf-8').splitlines():
            if line.strip() and not line.startswith('#'):
                k, v = line.split('\t')
                out[k.strip()] = v.strip()
    return out


FIXES = _fixes()


def _rules(w: str) -> str:
    w = re.sub(r'\([a-z-]+\)', '', w).replace('ˌ', '').replace('ɾ', 'r').replace('ʊ', 'u').replace('ɪ', 'i')
    w = re.sub(r'(ˈ?[iaeou])ːʲ?', r'\1', w)  # довга голосна espeak
    w = re.sub(rf'(?<!ˈ)iʲ(?=ˈ?[{V}])', 'j', w).replace('ʲ', '')
    # i, u перед наголошеною голосною: scuola — ˈskwɔla.
    w = re.sub(rf'(?<=[kɡnbvstlprm])u(?=ˈɔ)', 'w', w)
    # Подвоєні приголосні: tː → tt, tʃː → ttʃ.
    w = re.sub(r'(t|d)(ʃ|ʒ|s|z)ː', r'\1\1\2', w)
    w = re.sub(r'(.)ː', r'\1\1', w)
    # Між голосними ʎ, ɲ, ʃ, ts завжди довгі.
    w = re.sub(rf'(?<=[{V}])(ˈ?)(ʎ|ɲ|ʃ)(?=ˈ?[{V}jw])(?!\2)', r'\1\2\2', w)
    w = re.sub(rf'(?<=[{V}])ts(?=ˈ?[{V}j])', 'tts', w)
    w = re.sub(r'n(?=[kɡ])', 'ŋ', w)
    return w


def _stress(w: str) -> str:
    """ˈ стоїть перед голосною: переносимо на початок складу."""
    i = w.find('ˈ')
    if i < 0:
        return w
    head, tail = w[:i], w[i + 1:]
    if not re.search(f'[{V}]', head):
        return 'ˈ' + head + tail if re.search(f'[{V}].*[{V}]', tail) else head + tail
    m = ONSET.search(head)
    k = m.start() if m else len(head)
    return head[:k] + 'ˈ' + head[k:] + tail


def _fix_words(text: str) -> str | None:
    """Виправлення для всього запису або для слова після артикля."""
    if text in FIXES:
        return FIXES[text]
    m = re.fullmatch(r"(il|lo|la|i|gli|le|un) (.+)|(l')(.+)", text)
    if m:
        art, word = (m[1], m[2]) if m[1] else (m[3], m[4])
        if word in FIXES:
            f = FIXES[word]
            if art == "l'":
                return ('ˈl' + f[1:]) if f.startswith('ˈ') else 'l' + f
            return {'gli': 'ʎi'}.get(art, art) + ' ' + f
    return None


def ipa_word(text: str) -> str:
    """'/…/' для слова чи короткої фрази."""
    fixed = _fix_words(text)
    if fixed:
        return f'/{fixed}/'
    raw = ' '.join(p[0] for p in _e.get_phonemes(text))
    parts, words = [_stress(_rules(w)) for w in raw.split()], text.split()
    if len(words) > 1 and len(words) == len(parts):  # виправлені слова всередині фрази
        parts = [FIXES.get(w, p) for w, p in zip(words, parts)]
    out = ' '.join(parts)
    return '/' + unicodedata.normalize('NFC', out) + '/'


if __name__ == '__main__':
    import sys
    for t in sys.argv[1:]:
        print(t, ipa_word(t))
