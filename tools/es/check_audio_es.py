"""Перевіряє звуки Vymova ES розпізнавачем і переписує невдалі.

Кожен файл слухає та сама модель, що й на телефоні (assets/asr_es, її
кладе tools/get_asr_model.sh). Якщо почуто не те слово, пробує ще кілька
дублів. У словах із z / ce / ci (без s, ch, x, j, t поруч) додатково міряє
шипіння: звук має бути слабший за «с», інакше обирає інший дубль.

  python3 tools/es/check_audio_es.py --part 0/4               -> лише список
  python3 tools/es/check_audio_es.py --part 0/4 --takes 8     -> і переписати
  python3 tools/es/check_audio_es.py --only w_gato.ogg,w_pez.ogg --takes 20
"""
from __future__ import annotations

import argparse
import re
from difflib import SequenceMatcher
from math import gcd

import numpy as np
import sherpa_onnx as so
import soundfile as sf
from scipy.signal import resample_poly

from make_audio_es import MAIN_SID, PARTNER_SID, ROOT, Supertonic, finish, jobs

AUDIO = ROOT / 'assets' / 'audio_es'
ASR = ROOT / 'assets' / 'asr_es'
MAX_HISS = -22.0  # дБ відносно голосної; «с» цього голосу — близько -20

_RULES = [('^s(?=[ckpt])', 'es'), ('ck', 'k'), ('ch', 'C'), ('h', ''), ('ll', 'y'), ('qu(?=[ei])', 'k'), ('gu(?=[ei])', 'G'), ('g(?=[ei])', 'j'),
          ('c(?=[ei])', 's'), ('ü', 'u'), ('[cq]', 'k'), ('z', 's'), ('x', 'ks'), ('v', 'b'), ('y$', 'i'),
          ('ss', 's'), ('nn', 'n'), ('G', 'g')]
_SHORT = {'prof': 'profesor', 'profra': 'profesora', 'dr': 'doctor', 'dra': 'doctora', 'sr': 'señor',
          'sra': 'señora', 'ud': 'usted', 'uds': 'ustedes', 'km': 'kilometro',
          'arq': 'arquitecto', 'router': 'ruter', 'ticket': 'tique', 'confidential': 'confidencial'}
_SMALL = ('cero uno dos tres cuatro cinco seis siete ocho nueve diez once doce trece catorce quince dieciséis '
          'diecisiete dieciocho diecinueve veinte').split()
_ROUND = {30: 'treinta', 40: 'cuarenta', 50: 'cincuenta', 60: 'sesenta', 70: 'setenta', 80: 'ochenta',
          90: 'noventa', 100: 'cien', 200: 'doscientos', 1000: 'mil'}


def _number(m: re.Match) -> str:
    n = int(m[0])
    if n <= 20:
        return f' {_SMALL[n]} '
    return f" {_ROUND.get(n) or _ROUND.get(n // 10 * 10, '?') + ' y ' + _SMALL[n % 10]} "


def key(text: str) -> str:
    """Як esSound у lib/src/es/es_sound.dart."""
    t = re.sub(r'\bel no\.', 'el número ', text.lower()).replace('doctor guer', 'droguer')
    t = re.sub(r'\d+', _number, t).translate(str.maketrans('áéíóú', 'aeiou'))
    out = ''
    for w in re.findall('[a-zñü]+', t):
        w = _SHORT.get(w, w)
        for a, b in _RULES:
            w = re.sub(a, b, w)
        out += w
    return out


def pair_key(text: str) -> str:
    """Для слів тренажера важливий і наголос (papa ≠ papá), як esPairSound."""
    return ' '.join(key(w) + ("'" if re.search('[áéíóú][ns]?$', w) else '')
                    for w in re.findall('[a-záéíóúüñ]+', text.lower()))


def to16k(a: np.ndarray, rate: int) -> np.ndarray:
    g = gcd(rate, 16000)
    return resample_poly(a, 16000 // g, rate // g).astype(np.float32)


def recognizer() -> so.OfflineRecognizer:
    return so.OfflineRecognizer.from_transducer(
        *(str(ASR / f'{p}.int8.onnx') for p in ('encoder', 'decoder', 'joiner')), str(ASR / 'tokens.txt'),
        model_type='nemo_transducer', num_threads=1)


def hear(rec: so.OfflineRecognizer, a: np.ndarray) -> str:
    a = a * (0.5 / max(0.01, float(np.abs(a).max())))
    st = rec.create_stream()
    st.accept_waveform(16000, np.concatenate([np.zeros(4000, np.float32), a, np.zeros(8000, np.float32)]))
    rec.decode_stream(st)
    return st.result.text.strip()


def hiss(a: np.ndarray) -> float:
    """Найгучніше шипіння (>3,5 кГц) відносно найгучнішої голосної, дБ."""
    n = 400
    f = np.array([np.abs(np.fft.rfft(a[i:i + n] * np.hanning(n))) ** 2 for i in range(0, len(a) - n, 160)])
    hz = np.fft.rfftfreq(n, 1 / 16000)
    return 10 * np.log10(f[:, hz > 3500].sum(1).max() / f[:, (hz > 100) & (hz < 1500)].sum(1).max())


def only_theta(name: str, text: str) -> bool:
    t = text.lower()
    return (name[0] in 'wxmg' and bool(re.search('z|c[eiéí]', t))
            and not re.search('s|ch|x|j|t|g[eiéí]', t))


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--part', default='0/1')
    ap.add_argument('--takes', type=int, default=0, help='скільки дублів пробувати')
    ap.add_argument('--only', default='', help='імена файлів через кому')
    args = ap.parse_args()
    k, n = map(int, args.part.split('/'))
    only = set(filter(None, args.only.split(',')))
    rec, voices = recognizer(), {}
    for name, text, partner in [j for j in jobs() if not only or j[0] in only][k::n]:
        if not (AUDIO / name).exists():
            continue

        def judge(audio: np.ndarray, rate: int) -> tuple[float, str, float]:
            a = to16k(audio, rate)
            heard, h = hear(rec, a), hiss(a) if only_theta(name, text) else -99.0
            k_ = pair_key if name[0] == 'm' else key
            want, got = k_(text), k_(heard)
            miss = 0.0 if want == got else 1.2 - SequenceMatcher(None, want, got).ratio()
            return miss + max(0.0, h - MAX_HISS) / 100, heard, h

        audio, rate = sf.read(AUDIO / name, dtype='float32')
        best = first = judge(audio, rate)
        if best[0] == 0:
            continue
        keep = None
        for _ in range(args.takes):
            if partner not in voices:
                voices[partner] = Supertonic(ROOT / 'build' / 'voices', PARTNER_SID if partner else MAIN_SID)
            v = voices[partner]
            take = finish(v.say(text, name[0] in 'wxmg'), v.rate)
            j = judge(take, v.rate)
            if j[0] < best[0]:
                best, keep, rate = j, take, v.rate
            if j[0] == 0:
                break
        if keep is not None:
            sf.write(AUDIO / name, keep, rate, format='OGG', subtype='VORBIS')
        print(f'{name}\t{text}\t{first[1]} ({first[2]:.0f})\t-> {best[1]} ({best[2]:.0f})'
              f"\t{'ok' if best[0] == 0 else 'НЕ ТЕ' if best[0] > 0.2 else 'шипіння'}", flush=True)


if __name__ == '__main__':
    main()
