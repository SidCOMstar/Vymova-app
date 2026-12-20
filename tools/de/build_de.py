"""Збирає lib/src/de/de_words.dart з tools/de/content/words_*.txt.

Запуск (потрібен piper-tts для транскрипції):  python3 tools/de/build_de.py
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from de_ipa import ipa_word  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
CONTENT = Path(__file__).parent / 'content'
OUT = ROOT / 'lib' / 'src' / 'de' / 'de_words.dart'

TIPS = {
    'ue': 'ü: губи витягни трубочкою, як для «у», а кажи «і».',
    'oe': 'ö: губи округли, як для «о», а кажи «е».',
    'ae': 'ä читається як відкрите «е»: Käse — «кезе».',
    'ich': 'ch після e, i, ä, ö, ü, ei, eu і приголосних — м\'яке «хь», ніби шипить кіт: ich, Milch. Закінчення -ig читається так само: billig.',
    'ach': 'ch після a, o, u, au — тверде «х» глибоко в горлі: acht, Buch.',
    'r': 'r гаркаве: задня частина язика біля м\'якого піднебіння, ніби легко полощеш горло. Не «р» кінчиком язика.',
    'er': '-er у кінці слова читається як коротке «а»: Vater — «фата».',
    'final': 'У кінці слова дзвінкий звук оглушується: Hund — «хунт», Tag — «так», gelb — «гельп».',
    'z': 'z читається як «ц»: zwei — «цвай».',
    'ei': 'ei читається як «ай»: drei, mein.',
    'ie': 'ie — довге «і»: vier, wie.',
    'au_eu': 'au читається як «ау» (Haus), а äu та eu — як «ой» (Häuser, neu).',
    'eu': 'eu і äu читаються як «ой»: neu, heute, Häuser.',
    'sp': 'sp і st на початку слова чи кореня читаються «шп», «шт»: Straße — «штрасе», verstehen — «фер-штеен».',
    'sch': 'sch читається як «ш»; tsch — як «ч».',
    'v': 'v у німецьких словах читається як «ф»: Vater — «фатер».',
    'w': 'w читається як «в»: Wasser — «васер».',
    'h': 'h після голосної не читається, лише робить її довгою: gehen, Uhr, Bahn.',
    'h_start': 'h на початку слова чи складу — легкий видих, як на скло. Не «г» і не «х».',
    's': 's перед голосною — дзвінке «з»: Sonne — «зоне», lesen — «лезен».',
    'long': 'Подвоєна голосна — довгий звук: Tee, Schnee, Kaffee. Голосна у відкритому складі теж довга: Brot.',
    'short': 'Перед подвоєною приголосною голосна коротка і чітка: Bett, essen, bitte.',
    'ss': 'ß читається як «с». Голосна перед ним зазвичай довга: groß, Fuß, Straße.',
    'j': 'j читається як «й»: ja, Jacke.',
    'ng': 'ng — один носовий звук без «г» у кінці: Rechnung, langsam.',
    'pf': 'pf — обидва звуки разом, «пф»: Apfel, Kopf, Pferd.',
    'e_end': 'e в кінці слова читається коротко й нечітко, але читається: Katze — «каце».',
}


def cname(key: str) -> str:
    a, *rest = key.split('_')
    return '_' + a + ''.join(x.capitalize() for x in rest)


def dart_str(s: str) -> str:
    return "'" + s.replace('\\', '\\\\').replace("'", "\\'") + "'"


def parse():
    groups = []
    for f in sorted(CONTENT.glob('words_*.txt')):
        for n, line in enumerate(f.read_text(encoding='utf-8').splitlines(), 1):
            line = line.strip()
            if not line or line.startswith('# '):
                continue
            if line.startswith('## '):
                gid, title, level, part = [x.strip() for x in line[3:].split('|')]
                groups.append(dict(id=gid, title=title, level=level, part=int(part), words=[]))
                continue
            cols = [x.strip() for x in line.split('|')]
            if len(cols) != 7:
                raise SystemExit(f'{f.name}:{n}: треба 7 колонок, є {len(cols)}')
            wid, de, plural, uk, sent, sent_uk, tip = cols
            if tip != '-' and tip not in TIPS:
                raise SystemExit(f'{f.name}:{n}: невідома підказка {tip}')
            if not re.fullmatch(r'[a-z0-9_]+', wid):
                raise SystemExit(f'{f.name}:{n}: id лише a-z, 0-9, _')
            groups[-1]['words'].append(dict(id=wid, de=de, plural=None if plural == '-' else plural,
                                            uk=uk, s=sent, suk=sent_uk, tip=None if tip == '-' else tip))
    return groups


def main():
    groups = parse()
    ids = [w['id'] for g in groups for w in g['words']]
    dup = {i for i in ids if ids.count(i) > 1}
    if dup:
        raise SystemExit(f'Повтор id: {dup}')
    lines = [
        '// ЗГЕНЕРОВАНО tools/de/build_de.py з tools/de/content/words_*.txt.',
        '// Не редагуй вручну: зміни текст там і запусти скрипт знову.',
        '// ignore_for_file: lines_longer_than_80_chars',
        "import '../words.dart';",
        '',
    ]
    used = sorted({w['tip'] for g in groups for w in g['words'] if w['tip']})
    for t in used:
        lines.append(f'const {cname(t)} = {dart_str(TIPS[t])};')
    lines += ['', 'const deGroups = <WordGroup>[']
    for g in groups:
        lvl = f", level: {dart_str(g['level'])}" if g['level'] != '0' else ''
        part = f", part: {g['part']}" if g['part'] != 1 else ''
        lines.append(f"  WordGroup({dart_str(g['id'])}, {dart_str(g['title'])}{lvl}{part}, [")
        for w in g['words']:
            args = [dart_str(w['id']), dart_str(w['de']), dart_str(ipa_word(w['de'])), dart_str(w['uk']),
                    dart_str(w['s']), dart_str(w['suk'])]
            if w['tip']:
                args.append(f"tip: {cname(w['tip'])}")
            if w['plural']:
                args.append(f"plural: {dart_str(w['plural'])}")
            lines.append('    Word(' + ', '.join(args) + '),')
        lines.append('  ]),')
    lines.append('];')
    OUT.write_text('\n'.join(lines) + '\n', encoding='utf-8')
    print(f'{OUT.relative_to(ROOT)}: {len(groups)} груп, {len(ids)} слів')



LETTERS_OUT = ROOT / 'lib' / 'src' / 'de' / 'de_letters.dart'


def build_letters():
    blocks: dict[str, dict] = {}
    cur = None
    for n, line in enumerate((CONTENT / 'letters.txt').read_text(encoding='utf-8').splitlines(), 1):
        line = line.strip()
        if not line or line.startswith('# '):
            continue
        if line.startswith('## '):
            ch, name = [x.strip() for x in line[3:].split('|')]
            cur = blocks.setdefault(ch, dict(name=name, sounds=[]))
            continue
        cols = [x.strip() for x in line.split('|')]
        if len(cols) != 3:
            raise SystemExit(f'letters.txt:{n}: треба 3 колонки')
        sound, rule, words = cols
        cur['sounds'].append((sound, rule, [w.strip() for w in words.split(',')]))
    lines = [
        '// ЗГЕНЕРОВАНО tools/de/build_de.py з tools/de/content/letters.txt.',
        '// ignore_for_file: lines_longer_than_80_chars',
        "import '../letters.dart';",
        '',
        'const deLetters = <Letter>[',
    ]
    for ch, b in blocks.items():
        lines.append(f"  Letter({dart_str(ch)}, {dart_str('/' + b['name'] + '/')}, [")
        for sound, rule, words in b['sounds']:
            ws = ', '.join(f"LetterWord({dart_str(w)}, {dart_str(ipa_word(w))})" for w in words)
            lines.append(f"    LetterSound({dart_str(sound)}, {dart_str(rule)}, [{ws}]),")
        lines.append('  ]),')
    lines.append('];')
    LETTERS_OUT.write_text('\n'.join(lines) + '\n', encoding='utf-8')
    print(f'{LETTERS_OUT.relative_to(ROOT)}: {len(blocks)} букв')


PHRASES_IN = sorted((ROOT / 'tools' / 'de' / 'content').glob('phrases_*.txt'))
PHRASES_OUT = ROOT / 'lib' / 'src' / 'de' / 'de_phrases_more.dart'


def build_phrases():
    """content/phrases_*.txt → de_phrases_more.dart (речення й діалоги частин 2+)."""
    talks = []
    rows = []
    for f in PHRASES_IN:
        level = f.stem.split('_')[1].upper()
        rows += [(level, r) for r in f.read_text(encoding='utf-8').splitlines()]
    for level, raw in rows:
        line = raw.strip()
        if not line or (line.startswith('#') and not line.startswith('##')):
            continue
        if line.startswith('##'):
            f = [x.strip() for x in line[2:].split('|')]
            if len(f) != 6 or f[4] not in ('S', 'D'):
                sys.exit(f'Поганий заголовок: {line}')
            talks.append({'id': f[0], 'title': f[1], 'about': f[2], 'part': int(f[3]),
                          'dialogue': f[4] == 'D', 'level': level, 'groups': [g.strip() for g in f[5].split(',')],
                          'lines': []})
            continue
        kind, rest = line[0], line[1:].strip()
        de, uk = [x.strip() for x in rest.split('|')]
        t = talks[-1]
        if kind == 'P' and not t['dialogue']:
            sys.exit(f'Співрозмовник у реченнях: {line}')
        t['lines'].append((de, uk, kind == 'P'))
    ids = set()
    out = ['// ЗГЕНЕРОВАНО tools/de/build_de.py з tools/de/content/phrases_*.txt — не редагуй вручну.',
           '/// Речення й діалоги Vymova DE з tools/de/content/phrases_*.txt.', 'library;', '',
           "import '../phrases.dart';", '']
    for name, dia in (('deSentenceSetsMore', False), ('deDialoguesMore', True)):
        out.append(f'const {name} = <Talk>[')
        for t in talks:
            if t['dialogue'] != dia:
                continue
            if t['id'] in ids:
                sys.exit(f"Повтор id {t['id']}")
            ids.add(t['id'])
            gs = ', '.join(dart_str(g) for g in t['groups'])
            out.append(f"  Talk({dart_str(t['id'])}, {dart_str(t['title'])}, {dart_str(t['about'])},"
                       f" level: '{t['level']}', part: {t['part']}, groups: [{gs}],"
                       + (' isDialogue: true,' if dia else '') + ' [')
            for i, (de, uk, partner) in enumerate(t['lines'], 1):
                out.append(f"    Say({dart_str(t['id'] + str(i))}, {dart_str(de)}, {dart_str(uk)}"
                           + (', partner: true' if partner else '') + '),')
            out.append('  ]),')
        out.append('];')
        out.append('')
    PHRASES_OUT.write_text('\n'.join(out), encoding='utf-8')
    print(f'{PHRASES_OUT.relative_to(ROOT)}: {len(talks)} наборів/діалогів, '
          f"{sum(len(t['lines']) for t in talks)} реплік")


if __name__ == '__main__':
    main()
    build_letters()
    build_phrases()
