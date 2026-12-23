"""Французька транскрипція (IPA) для Vymova FR.

Основа — espeak-ng (з пакета piper-tts). Наголосу не пишемо: у французькій
він завжди на останньому складі. Де espeak помиляється, виправляє
tools/fr/content/ipa_fix.tsv.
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
_e.set_voice('fr')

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


def ipa_word(text: str) -> str:
    """'/…/' для слова чи короткої фрази."""
    if text in FIXES:
        return f'/{FIXES[text]}/'
    raw = ' '.join(p[0] for p in _e.get_phonemes(text))
    ipa = re.sub(r'\([a-z-]+\)', '', raw)
    ipa = re.sub('[ˈˌ-]', '', ipa).replace('r', 'ʁ')
    # espeak пише ui як «yi», gn — як «nj»: словники пишуть ɥi та ɲ.
    ipa = re.sub('y(?=[iɛ])', 'ɥ', ipa).replace('ː', '')
    if 'gn' in text:
        ipa = ipa.replace('nj', 'ɲ')
    # Артикль l' і зворотне s' пишемо разом зі словом: l'eau → /lo/.
    if re.match(r"^(l|s|j)'", text):
        ipa = re.sub(r'^(\w) ', r'\1', ipa)
    return '/' + unicodedata.normalize('NFC', re.sub(r'\s+', ' ', ipa).strip()) + '/'
