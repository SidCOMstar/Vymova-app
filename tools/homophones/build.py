"""Групи англійських слів, що звучать однаково: sea і see, right і write.

Розпізнавач пише одне з них, а людина могла казати інше. Застосунок
(lib/src/pron_score.dart) вважає такі слова тим самим словом.

    curl -o /tmp/cmudict.dict https://raw.githubusercontent.com/cmusphinx/cmudict/master/cmudict.dict
    python3 tools/homophones/build.py /tmp/cmudict.dict

Звучання беремо зі словника CMU (ліцензія BSD): лише перша вимова слова,
разом із наголосом. Лишаємо групи, де є хоч одне слово із застосунку.
Для Vymova (британська) є ще слова, що збігаються без звука r: caught і court.
"""

import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent
SOURCES = ['words', 'phrases', 'reading_texts', 'sounds', 'us_english', 'letters']


# У словнику збігаються, але в більшості носіїв звучать по-різному.
WRONG = {'been bin', 'caught cot'}
# Слова з двома вимовами: словник дає першою лише одну.
EXTRA = ['read reed reid']
EXTRA_UK = ['caught court']


def vocabulary():
    v = set()
    for f in SOURCES:
        text = (ROOT / 'lib/src' / f'{f}.dart').read_text().replace("\\'", "'").lower()
        v |= set(re.findall(r"[a-z]+(?:'[a-z]+)?", text))
    return v


def main():
    british = defaultdict(set)
    american = defaultdict(set)
    for line in open(sys.argv[1], encoding='utf-8'):
        word, *ph = line.split('#')[0].split()
        if not re.fullmatch(r"[a-z]+(?:'[a-z]+)?", word) or len(word) < 2:
            continue
        ph = [p.replace('2', '0') for p in ph]
        american[' '.join(ph)].add(word)
        # Британська вимова: після довгого o звук r не чути.
        out = []
        for i, p in enumerate(ph):
            vowel_next = i + 1 < len(ph) and ph[i + 1][-1].isdigit()
            if p == 'R' and out and out[-1][:2] == 'AO' and not vowel_next:
                continue
            out.append(p)
        british[' '.join(out)].add(word)
    vocab = vocabulary()

    def pick(groups):
        return sorted(' '.join(sorted(g)) for g in groups.values() if len(g) > 1 and g & vocab)

    def clean(gs):
        # Зі списку прибираємо друге слово помилкової пари.
        res = []
        for g in gs:
            ws = g.split()
            for w in WRONG:
                a, b = w.split()
                if a in ws and b in ws:
                    ws.remove(b)
            if len(ws) > 1:
                res.append(' '.join(ws))
        return sorted(res)
    us = clean(pick(american) + EXTRA)
    uk = [g for g in clean(pick(british) + EXTRA_UK) if g not in us]
    out = [
        '/// Слова, що звучать однаково. Файл створює tools/homophones/build.py',
        '/// зі словника CMU (cmudict, ліцензія BSD). Руками не правити.',
        'library;',
        '',
        'const homophones = <String>[',
        *(f'  "{g}",' for g in us),
        '];',
        '',
        '/// Збігаються лише в британській вимові, де r після голосного не чути.',
        'const britishHomophones = <String>[',
        *(f'  "{g}",' for g in uk),
        '];',
        '',
    ]
    (ROOT / 'lib/src/homophones.dart').write_text('\n'.join(out))
    both = [' '.join(w for w in g.split() if w in vocab) for g in us + uk if len(set(g.split()) & vocab) > 1]
    print(len(us), len(uk), 'обидва слова в застосунку:', len(both))
    print('; '.join(both))
    print('UK:', '; '.join(uk))


if __name__ == '__main__':
    main()
