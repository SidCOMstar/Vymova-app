"""Німецька транскрипція (IPA) для Vymova DE.

Основа — espeak-ng (з пакета piper-tts), далі правила, що наближають запис
до словникового (Duden): довге a — aː, -er — ɐ, r після голосної — ɐ̯,
наголос перед складом, а не перед голосною. Слова, де правил мало,
виправляє tools/de/content/ipa_fix.tsv.
"""
from __future__ import annotations

import re
import warnings
from pathlib import Path

warnings.filterwarnings('ignore')
from piper_tts import espeakbridge as _e  # noqa: E402
import piper_tts.voice as _v  # noqa: E402

_e.initialize(str(_v.ESPEAK_DATA_DIR))
_e.set_voice('de')

VOWELS = 'aeiouyøœɛɪɔʊʏɐəɑɜ'
ONSETS = sorted({
    'ʃtʁ', 'ʃpʁ', 'ʃpl', 'pfl', 'pfʁ', 'tsv', 'ʃt', 'ʃp', 'ʃv', 'ʃl', 'ʃm',
    'ʃn', 'ʃʁ', 'ts', 'tʃ', 'pf', 'bʁ', 'bl', 'dʁ', 'fʁ', 'fl', 'ɡʁ', 'ɡl',
    'ɡn', 'kʁ', 'kl', 'kn', 'kv', 'pʁ', 'pl', 'tʁ', 'ks',
}, key=len, reverse=True)

FIX_FILE = Path(__file__).parent / 'content' / 'ipa_fix.tsv'


def _fixes() -> dict[str, str]:
    out = {}
    if FIX_FILE.exists():
        for line in FIX_FILE.read_text(encoding='utf-8').splitlines():
            if line.strip() and not line.startswith('#'):
                k, v = line.split('\t')
                out[k.strip()] = v.strip()
    return out


FIXES = _fixes()


def _is_vowel(ch: str) -> bool:
    return ch in VOWELS


def _move_stress(word: str) -> str:
    """Переносить ˈ/ˌ з позиції перед голосною на початок складу."""
    chars = list(word)
    i = 0
    while i < len(chars):
        if chars[i] in 'ˈˌ':
            mark = chars.pop(i)
            # приголосні перед позначкою до попередньої голосної
            j = i
            while j > 0 and not _is_vowel(chars[j - 1]) and chars[j - 1] not in 'ːˈˌ̯':
                j -= 1
            cluster = ''.join(chars[j:i])
            if j == 0:
                start = 0
            else:
                start = i - 1 if cluster else i
                for on in ONSETS:
                    if cluster.endswith(on):
                        start = i - len(on)
                        break
            chars.insert(max(start, 0), mark)
            i += 1
        i += 1
    return ''.join(chars)


def _rules(ipa: str) -> str:
    ipa = re.sub(r'\([a-z]+\)', '', ipa)  # (en)/(de) — перемикання мови
    ipa = ipa.replace('ɑː', 'aː').replace('ɑ', 'a')
    ipa = ipa.replace('ɔø', 'ɔʏ̯').replace('aɪ', 'aɪ̯').replace('aʊ', 'aʊ̯')
    ipa = ipa.replace('ɜ', 'ɐ').replace('r', 'ʁ').replace('ɾ', 'ʁ')
    # r після голосної перед приголосною чи в кінці слова — ɐ̯
    ipa = re.sub(r'(?<=[aeiouyøɛɪɔʊʏː])ʁ(?=$|[^aeiouyøœɛɪɔʊʏɐəː])', 'ɐ̯', ipa)
    ipa = ipa.replace('nk', 'ŋk').replace('nɡ', 'ŋɡ')
    return ipa


def ipa_word(text: str) -> str:
    """'/…/' для слова чи короткої фрази."""
    if text in FIXES:
        return f'/{FIXES[text]}/'
    parts = []
    for clause, _, _ in _e.get_phonemes(text):
        for w in clause.split(' '):
            if w:
                w = _move_stress(_rules(w))
                # ненаголошене -a/-o в кінці слова коротке: Oma, Auto, hallo
                if len(re.findall(r'[aeiouyøœɛɪɔʊʏɐə]+', w)) > 1:
                    w = re.sub(r'([ao])ː$', r'\1', w)
                    # багатоскладове слово без головного наголосу
                    if 'ˈ' not in w:
                        w = w.replace('ˌ', 'ˈ', 1) if 'ˌ' in w else 'ˈ' + w
                # -tion: espeak дає «tsˈjoːn», правильно «ˈtsi̯oːn»
                w = re.sub(r'ts([ˈˌ])j', r'\1tsi̯', w).replace('tsj', 'tsi̯')
                parts.append(w)
    out = ' '.join(parts)
    # односкладові слова без наголосу: позначка не потрібна, лишаємо як є
    return f'/{out}/'


if __name__ == '__main__':
    import sys
    for t in sys.argv[1:]:
        print(t, ipa_word(t))
