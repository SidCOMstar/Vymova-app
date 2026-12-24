"""Створює lib/src/**/*_grammar.dart з tools/grammar/content/*.txt.

Формат теми:
  # id | частина | рівень | назва мовою | назва українською
  Звичайний рядок — абзац пояснення, **жирний** виділяє.
  | клітинка | клітинка   — рядок таблиці, перший рядок — заголовки
  = приклад ~ переклад    — приклад, його озвучено
  ! увага, типова помилка
Рядок, що починається з «@uk » чи «@usa », є лише в цьому англійському виданні
(також «@uk # …» — ціла тема; вона триває до наступного #).

  python3 tools/grammar/build_grammar.py
  python3 tools/grammar/build_grammar.py --list en   -> озвучені приклади (видання, текст)
"""
from __future__ import annotations

import re
import sys
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CONTENT = Path(__file__).resolve().parent / 'content'
PARTS = ['sound', 'spell', 'gram', 'verb', 'nuance']
OUT = {'en': 'lib/src/en_grammar.dart',
       **{x: f'lib/src/{x}/{x}_grammar.dart' for x in ('de', 'fr', 'es', 'it')}}


def file_key(text: str, lang: str) -> str:
    """Як accentKey у lib/src/edition.dart."""
    w = text.lower()
    if lang in ('es', 'it'):
        w = re.sub('[áéíóúàèìòù]', lambda m: 'aeiouaeiou'['áéíóúàèìòù'.index(m[0])] + '1', w)
    for a, b in (('ä', 'ae'), ('ö', 'oe'), ('ü', 'ue'), ('ß', 'ss')):
        w = w.replace(a, b)
    if lang == 'es':
        w = w.replace('ñ', 'ny')
    if lang in ('fr', 'es', 'it'):
        w = w.replace('œ', 'oe')
        w = ''.join(c for c in unicodedata.normalize('NFD', w) if not unicodedata.combining(c))
    return re.sub('[^a-z0-9]', '_', w)


def parse(lang: str) -> list[dict]:
    topics = []
    for n, raw in enumerate((CONTENT / f'{lang}.txt').read_text(encoding='utf-8').splitlines(), 1):
        line = raw.strip()
        if not line:
            continue
        ed = None
        m = re.match(r'@(uk|usa) (.*)', line)
        if m:
            ed, line = m[1], m[2]
        where = f'{lang}.txt:{n}'
        if line.startswith('# '):
            f = [x.strip() for x in line[2:].split('|')]
            assert len(f) == 5 and f[1] in PARTS and f[2] in ('A1', 'A2', 'B1', 'B2'), where
            topics.append(dict(zip(('id', 'part', 'level', 'title', 'uk'), f), ed=ed, blocks=[]))
            continue
        blocks = topics[-1]['blocks']
        if ed == topics[-1]['ed']:
            ed = None  # видання вже задає тема
        assert line.count('**') % 2 == 0, f'{where}: зірочки'
        if line[0] == '|':
            row = [c.strip() for c in line[1:].split('|')]
            if blocks and blocks[-1][0] == 'table':
                assert len(row) == len(blocks[-1][1][0][0]), f'{where}: колонки'
                blocks[-1][1].append((row, ed))
            else:
                assert ed is None, f'{where}: заголовки спільні'
                blocks.append(('table', [(row, None)], None))
        elif line[0] == '=':
            text, uk = (x.strip() for x in line[1:].split('~'))
            assert '*' not in line and '/' not in text, f'{where}: приклад'
            blocks.append(('ex', (text, uk), ed))
        elif line[0] == '!':
            blocks.append(('tip', line[1:].strip(), ed))
        else:
            blocks.append(('text', line, ed))
    ids = [(t['id'], t['ed']) for t in topics]
    assert len(set(ids)) == len(ids), 'повтор id'
    return topics


def examples(lang: str) -> list[tuple[str, str]]:
    """(видання, текст) без повторів: 'uk'/'usa' для англійської, інакше мова."""
    out: dict[tuple[str, str], None] = {}
    for t in parse(lang):
        for kind, v, ed in t['blocks']:
            if kind != 'ex':
                continue
            eds = [lang] if lang != 'en' else [e for e in ('uk', 'usa') if t['ed'] in (None, e) and ed in (None, e)]
            for e in eds:
                out[(e, v[0])] = None
    keys: dict[tuple[str, str], str] = {}
    for e, text in out:
        k = (e, file_key(text, lang))
        assert k not in keys, f'однаковий файл: {text} / {keys[k]}'
        keys[k] = text
    return list(out)


def q(s: str) -> str:
    return "'" + s.replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$') + "'"


def cond(ed: str | None) -> str:
    return {None: '', 'uk': 'if (!isUsa) ', 'usa': 'if (isUsa) '}[ed]


def build(lang: str) -> None:
    topics = parse(lang)
    imports = [] if lang != 'en' else ["import 'edition.dart';"]
    imports.append(f"import '{'' if lang == 'en' else '../'}grammar.dart';")
    out = ['// Створено tools/grammar/build_grammar.py, не редагувати вручну.',
           f'// Зміст: tools/grammar/content/{lang}.txt', '', *imports, '',
           f'const {lang}Grammar = <GrammarTopic>[']
    for t in topics:
        out += [f"  {cond(t['ed'])}GrammarTopic(", f"    id: {q(t['id'])},", f"    part: GrammarPart.{t['part']},",
                f"    level: {q(t['level'])},", f"    title: {q(t['title'])},",
                f"    titleUk: {q(t['uk'])},", '    blocks: [']
        for kind, v, ed in t['blocks']:
            c = '      ' + cond(ed)
            if kind == 'table':
                out.append(f'{c}GTable([')
                out += [f'        {cond(e)}[' + ', '.join(q(x) for x in r) + '],' for r, e in v]
                out.append('      ]),')
            elif kind == 'ex':
                out.append(f'{c}GEx({q(v[0])}, {q(v[1])}),')
            else:
                out.append(f"{c}{'GTip' if kind == 'tip' else 'GText'}({q(v)}),")
        out += ['    ],', '  ),']
    out.append('];')
    (ROOT / OUT[lang]).write_text('\n'.join(out) + '\n', encoding='utf-8')
    print(f'{lang}: {len(topics)} тем, {len(examples(lang))} прикладів')


if __name__ == '__main__':
    if sys.argv[1:2] == ['--list']:
        for e, text in examples(sys.argv[2]):
            print(f'{e}\t{text}')
    else:
        for lang in OUT:
            build(lang)
