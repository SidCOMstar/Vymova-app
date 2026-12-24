"""Перевіряє озвучку Vymova IT: чи впізнає розпізнавач те, що сказав синтезатор.

  python3 tools/it/check_audio_it.py --asr <папка з моделлями> [--names список.txt] > bad.tsv

Друкує файли, які не збіглися: ім'я, текст, почуте. Їх дає в
make_audio_it.py --redo, а якщо не допомогло, слово додаємо в SAY_AS.
Моделі (випуск asr-models k2-fsa/sherpa-onnx): багатомовна NeMo, та сама, що в
застосунку, і Parakeet TDT v3 як друга думка.
"""
from __future__ import annotations

import argparse
import re
import sys
from multiprocessing import Pool
from pathlib import Path

import numpy as np
import soundfile as sf

sys.path.insert(0, str(Path(__file__).parent))
from make_audio_it import ROOT, jobs  # noqa: E402

MODELS = ('sherpa-onnx-nemo-fast-conformer-transducer-be-de-en-es-fr-hr-it-pl-ru-uk-20k-int8',
          'sherpa-onnx-nemo-parakeet-tdt-0.6b-v3-int8')
CYR = dict(zip('абвгґдеєжзиіїйклмнопрстуфхцчшщью', ['a', 'b', 'v', 'g', 'g', 'd', 'e', 'e', 'J', 's', 'i', 'i', 'i',
                                                    'i', 'k', 'l', 'm', 'n', 'o', 'p', 'r', 's', 't', 'u', 'f', 'k',
                                                    'z', 'C', 'S', 'S', '', 'iu']), я='ia', э='e', ы='i')
RULES = [('[àá]', 'a'), ('[èé]', 'e'), ('[ìí]', 'i'), ('[òó]', 'o'), ('[ùú]', 'u'),
         ('sci(?=[aou])|sc(?=[ei])|sh', 'S'), ('c?ci(?=[aou])|c?c(?=[ei])', 'C'),
         ('g?gi(?=[aou])|g?g(?=[ei])', 'J'), ('gli', 'li'), ('gn(?=i)', 'n'), ('gn', 'ni'), ('ch|ck|[cq]', 'k'),
         ('x', 'ks'), ('[jy]', 'i'), ('w', 'u'), ('h', '')]


def key(text: str) -> str:
    """Спрощений itSound з lib/src/it/it_sound.dart для всього тексту."""
    out = []
    for w in re.sub('[^a-zàáèéìíòóùúа-яєіїґ ]', ' ', re.sub("['’]", '', text.lower())).split():
        w = ''.join(CYR.get(c, c) for c in w.replace('дз', 'z').replace('дж', 'J'))
        for a, b in RULES:
            w = re.sub(a, b, w)
        out.append(w)
    return re.sub(r'(.)\1+', r'\1', ''.join(out))


def pair_key(text: str) -> str:
    """Для слів тренажера важать і подвоєння, і наголос, як itPairSound."""
    w = re.sub('[^a-zàáèéìíòóùúа-яєіїґ]', '', text.lower())
    end = "'" if re.search('[àèéìòù]$', w) else ''
    w = ''.join(CYR.get(c, c) for c in w.replace('дз', 'z').replace('дж', 'J'))
    w = re.sub('gg(?=[ei])', 'Jgi', re.sub('cc(?=[ei])', 'Cci', w)).replace('cii', 'ci').replace('gii', 'gi')
    for a, b in RULES:
        w = re.sub(a, b, w)
    return w + end


def recognizer(folder: Path):
    import sherpa_onnx as so
    f = {k: str(folder / f'{k}.int8.onnx') for k in ('encoder', 'decoder', 'joiner')}
    return so.OfflineRecognizer.from_transducer(tokens=str(folder / 'tokens.txt'), model_type='nemo_transducer',
                                                num_threads=1, **f)


def work(a):
    folder, audio, part = a
    first, second = (recognizer(folder / m) for m in MODELS)
    bad = []
    for name, text, _ in part:
        k = pair_key if name[0] == 'm' else key
        y, rate = sf.read(audio / name, dtype='float32')
        y = np.concatenate([np.zeros(rate, 'f'), y, np.zeros(rate, 'f')])
        heard = []
        # Пари звуків мусить розрізняти саме модель застосунку.
        for r in (first,) if name[0] == 'm' else (first, second):
            s = r.create_stream()
            s.accept_waveform(rate, y)
            r.decode_stream(s)
            heard.append(s.result.text)
            if k(heard[-1]) == k(text):
                break
        else:
            bad.append((name, text, *heard))
    return bad


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--asr', type=Path, required=True)
    ap.add_argument('--audio', type=Path, default=ROOT / 'assets' / 'audio_it')
    ap.add_argument('--names', type=Path)
    args = ap.parse_args()
    only = set(args.names.read_text(encoding='utf-8').split()) if args.names else None
    todo = [j for j in jobs() if (args.audio / j[0]).exists() and (only is None or j[0] in only)]
    with Pool(3) as p:
        for bad in p.map(work, [(args.asr, args.audio, todo[k::3]) for k in range(3)]):
            for row in bad:
                print('\t'.join(row))
