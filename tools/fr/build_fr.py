"""Збирає lib/src/fr/*.dart (слова, букви, речення й діалоги Vymova FR)
з tools/fr/content/*.txt.

Запуск (потрібен piper-tts для транскрипції):  python3 tools/fr/build_fr.py
"""
from __future__ import annotations

import re
import sys
import unicodedata
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from fr_ipa import ipa_word  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
CONTENT = Path(__file__).parent / 'content'
OUT = ROOT / 'lib' / 'src' / 'fr'
HEADER = ('// ЗГЕНЕРОВАНО tools/fr/build_fr.py з tools/fr/content/{} — не редагуй вручну.\n'
          '// ignore_for_file: lines_longer_than_80_chars\n')

TIPS = {
    'u': 'u — губи витягни трубочкою, як для «у», а кажи «і»: rue, bus. Це не «у».',
    'ou': 'ou читається як звичайне українське «у»: rouge, douze.',
    'oi': 'oi читається як «уа»: trois — «труа», noir — «нуар».',
    'ui': 'ui — дуже коротке «ü» і одразу «і»: huit, nuit. Не «уі».',
    'eu': 'eu в кінці слова — губи округли, як для «о», а кажи «е»: deux, bleu.',
    'oeu': 'eu та œu перед приголосною, яку чути, відкриті, схожі на «ьо» без «й»: sœur, neuf, heure.',
    'oeuf': 'В однині œuf читається з «ф» на кінці, а в множині œufs — лише «ø», без «ф» і без «с».',
    'oeil': 'œil звучить як відкрите eu + «й». У множині зовсім інше слово: les yeux — «лез-йø».',
    'an': 'an, am, en, em — носове «а»: випускай повітря через ніс, а «н» у кінці не вимовляй.',
    'on': 'on, om — носове «о»: губи округлені, «н» не вимовляй: bon, maison.',
    'in': 'in, ain, ein, ien, un — носове «е»: кажи «е» через ніс, без «н» у кінці: vin, pain, chien.',
    'oin': 'oin читається «уе» з носовим «е»: loin, coin.',
    'final': 'Приголосна в кінці слова мовчить: petit — «петі», chat — «ша».',
    'final_pron': 'Тут остання приголосна читається. Часто це c, r, f, l: sac, mer, neuf, sel.',
    'e_muet': 'e в кінці слова не читається, зате приголосна перед ним звучить: table, porte.',
    'e_caduc': 'e без значка в середині слова — короткий нечіткий звук із заокругленими губами: petit, cheval. У швидкій мові часто зникає.',
    'e_acute': 'é — закрите «е», губи розтягнуті, як в усмішці: café, clé.',
    'e_grave': 'è, ê, ai, ei — відкрите «е», рот ширше: mère, tête, lait, neige.',
    'er': '-er і -ier у кінці багатьох слів читаються як é, без «р»: parler — «парле».',
    'cher': 'cher — виняток: r у кінці звучить, а e відкрите: «шер».',
    'r': 'r гаркаве: задня частина язика біля м\'якого піднебіння, ніби легко полощеш горло. Не «р» кінчиком язика.',
    'ch': 'ch читається як «ш»: chat, chien.',
    'j': 'j, а також g перед e та i, читаються як «ж»: jour, rouge.',
    'gn': 'gn читається як м\'яке «нь»: montagne.',
    'ill': 'ill, а в кінці слова й il після голосної, читаються як «й»: fille, soleil, travail.',
    'mille': 'mille, ville і tranquille — винятки: ll тут читається як звичайне «л».',
    'gentil': 'l у кінці gentil мовчить, а в жіночому роді gentille чути «й».',
    'h': 'h ніколи не читається: homme — «ом».',
    'h_asp': 'h не читається, але артикль перед цим словом не скорочується: le haricot, le hamster.',
    'c_s': 'c перед e, i, y читається як «с»: merci, cinq.',
    'c_ced': 'ç завжди читається як «с»: garçon, français.',
    's_z': 'Одне s між голосними читається як «з»: maison, chaise.',
    'ss': 'ss між голосними читається як «с»: dessert — «десер». Одне s тут було б «з»: désert — пустеля.',
    'qu': 'qu читається просто як «к», u не звучить: quatre, qui.',
    'ph': 'ph читається як «ф»: photo.',
    'th': 'th читається як просте «т»: thé.',
    'tion': 't у -tion читається як «с»: addition — «адісьйон» з носовим «о».',
    'au': 'au та eau читаються як «о»: eau, beau, chaud.',
    'automne': 'au тут «о», а m мовчить: automne — «отон».',
    'noel': 'Дві крапки над ë кажуть, що o та e читаються окремо: No-ël — «ноель».',
    'oignon': 'Виняток: oi тут читається як «о»: oignon — «оньйон» з носовим «о» в кінці.',
    'cuillere': 'cuillère: ui тут коротке, ill — «й», далі відкрите «е»: «кюїєр».',
    'fils': 'У слові fils літера l мовчить, а s звучить: «фіс».',
    'femme': 'Виняток: e у femme читається як «а»: «фам».',
    'payer': 'ay і oy перед голосною читаються з «й»: payer — «пейє», nettoyer — «нетуайє».',
    'pays': 'pays має два склади: «пе-ї». Літера s мовчить.',
    'poele': 'oê тут читається як «уа»: poêle — «пуаль».',
    'aeroport': 'a та é читаються окремо, t у кінці мовчить: a-é-ro-port.',
    'examen': 'x між голосними тут «ґз», а en у кінці — носове «е»: «еґзаме».',
    'ennuyeux': 'На початку носове «а», далі «нюї-йø»: en-nui-yeux.',
    'mail': 'mail — слово з англійської, читається «мейл», а не «май».',
    'x_ss': 'x у soixante читається як «с»: «суасант» з носовим «а».',
    'x_z': 'x у deuxième, sixième, dixième читається як «з».',
    'six': 'Само по собі six і dix кінчаються на «с». Перед приголосною x мовчить (six chaises), перед голосною — «з» (dix heures).',
    'sept': 'p у sept мовчить: «сет».',
    'num70': 'У Франції 70 — це 60 і 10: soixante-dix. Далі 71 — soixante et onze.',
    'num80': 'У Франції 80 — це «чотири двадцятки», а 90 — «чотири двадцятки і десять».',
    'etage': 'Перший поверх у Франції — rez-de-chaussée, тож premier étage — це наш другий.',
}


def cname(key: str) -> str:
    a, *rest = key.split('_')
    return '_' + a + ''.join(x.capitalize() for x in rest)


def dart_str(s: str) -> str:
    return "'" + s.replace('\\', '\\\\').replace("'", "\\'") + "'"


def file_key(word: str) -> str:
    """Як fileKey у lib/src/edition.dart."""
    w = word.lower().replace('œ', 'oe').replace('’', "'")
    w = ''.join(c for c in unicodedata.normalize('NFD', w) if not unicodedata.combining(c))
    return re.sub('[^a-z0-9]', '_', w)


def bare(fr: str) -> str:
    return re.sub(r"^(le |la |les |l'|se |s')", '', fr)


def rows(pattern: str):
    """(файл, № рядка, рядок) без порожніх і коментарів."""
    for f in sorted(CONTENT.glob(pattern)):
        for n, line in enumerate(f.read_text(encoding='utf-8').splitlines(), 1):
            line = line.strip()
            if line and not line.startswith('# '):
                yield f, n, line


def word_args(form: str, fr: str) -> tuple[str | None, dict[str, str]]:
    """Розбирає колонку «форма»: (id, іменовані параметри Word)."""
    if form == '-':
        return None, {}
    if form.startswith('id='):
        wid, _, rest = form[3:].partition(' ')
        return wid, word_args(rest.strip() or '-', fr)[1]
    if form.startswith('+'):
        return None, {'feminine': form[1:]}
    if form == 'm/f':
        return None, {}
    m = re.fullmatch(r"(?:([mf]))?\s*(les .+)?", form)
    if not m or not (m[1] or m[2]):
        raise ValueError(f'незрозуміла форма «{form}»')
    out = {}
    if m[1]:
        out['gender'] = m[1]
    if m[2]:
        out['plural'] = m[2]
    return None, out


def build_words():
    groups, seen, used = [], set(), set()
    for f, n, line in rows('words_*.txt'):
        if line.startswith('## '):
            gid, title, level, part = [x.strip() for x in line[3:].split('|')]
            groups.append((gid, title, level, int(part), []))
            continue
        cols = [x.strip() for x in line.split('|')]
        if len(cols) != 6:
            sys.exit(f'{f.name}:{n}: треба 6 колонок, є {len(cols)}')
        fr, form, uk, sent, sent_uk, tip = cols
        if tip != '-' and tip not in TIPS:
            sys.exit(f'{f.name}:{n}: невідома підказка {tip}')
        wid, named = word_args(form, fr)
        wid = wid or file_key(bare(fr))
        if wid in seen:
            sys.exit(f'{f.name}:{n}: повтор id {wid}')
        seen.add(wid)
        if fr.startswith("l'") and 'gender' not in named and form != 'm/f':
            sys.exit(f'{f.name}:{n}: не вказано рід {fr}')
        args = [wid, fr, ipa_word(fr), uk, sent, sent_uk]
        out = [dart_str(a) for a in args]
        if tip != '-':
            used.add(tip)
            out.append(f'tip: {cname(tip)}')
        out += [f'{k}: {dart_str(v)}' for k, v in named.items()]
        groups[-1][4].append('    Word(' + ', '.join(out) + '),')
    lines = [HEADER.format('words_*.txt') + "import '../words.dart';", '']
    lines += [f'const {cname(t)} = {dart_str(TIPS[t])};' for t in sorted(used)]
    lines += ['', 'const frGroups = <WordGroup>[']
    for gid, title, level, part, words in groups:
        extra = (f', level: {dart_str(level)}' if level != '0' else '') + (f', part: {part}' if part != 1 else '')
        lines += [f'  WordGroup({dart_str(gid)}, {dart_str(title)}{extra}, [', *words, '  ]),']
    lines.append('];')
    write('fr_words.dart', lines, f'{len(groups)} груп, {len(seen)} слів')


def build_letters():
    lines = [HEADER.format('letters.txt') + "import '../letters.dart';", '', 'const frLetters = <Letter>[']
    count = 0
    for f, n, line in rows('letters.txt'):
        if line.startswith('## '):
            ch, name = [x.strip() for x in line[3:].split('|')]
            if count:
                lines.append('  ]),')
            count += 1
            lines.append(f"  Letter({dart_str(ch)}, {dart_str('/' + name + '/')}, [")
            continue
        cols = [x.strip() for x in line.split('|')]
        if len(cols) != 3:
            sys.exit(f'{f.name}:{n}: треба 3 колонки')
        sound, rule, words = cols
        ws = ', '.join(f'LetterWord({dart_str(w)}, {dart_str(ipa_word(w))})'
                       for w in (x.strip() for x in words.split(',')))
        lines.append(f'    LetterSound({dart_str(sound)}, {dart_str(rule)}, [{ws}]),')
    lines += ['  ]),', '];']
    write('fr_letters.dart', lines, f'{count} букв')


def build_phrases():
    talks = []
    for f, n, line in rows('phrases_*.txt'):
        if line.startswith('##'):
            cols = [x.strip() for x in line[2:].split('|')]
            if len(cols) != 6 or cols[4] not in ('S', 'D'):
                sys.exit(f'{f.name}:{n}: поганий заголовок')
            talks.append(dict(id=cols[0], title=cols[1], about=cols[2], part=int(cols[3]), dialogue=cols[4] == 'D',
                              groups=[g.strip() for g in cols[5].split(',')],
                              level=f.stem.split('_')[1].upper(), lines=[]))
            continue
        fr, uk = [x.strip() for x in line[1:].split('|')]
        partner = line[0] == 'P'
        if line[0] not in 'P-' or (partner and not talks[-1]['dialogue']):
            sys.exit(f'{f.name}:{n}: поганий рядок')
        talks[-1]['lines'].append((fr, uk, partner))
    if len({t['id'] for t in talks}) != len(talks):
        sys.exit('Повтор id у фразах')
    lines = [HEADER.format('phrases_*.txt') + "import '../phrases.dart';", '']
    for name, dialogue in (('frSentenceSets', False), ('frDialogues', True)):
        lines.append(f'const {name} = <Talk>[')
        for t in talks:
            if t['dialogue'] != dialogue:
                continue
            gs = ', '.join(dart_str(g) for g in t['groups'])
            lines.append(f"  Talk({dart_str(t['id'])}, {dart_str(t['title'])}, {dart_str(t['about'])},"
                         f" level: '{t['level']}', part: {t['part']}, groups: [{gs}],"
                         + (' isDialogue: true,' if dialogue else '') + ' [')
            for i, (fr, uk, partner) in enumerate(t['lines'], 1):
                lines.append(f"    Say({dart_str(t['id'] + str(i))}, {dart_str(fr)}, {dart_str(uk)}"
                             + (', partner: true' if partner else '') + '),')
            lines.append('  ]),')
        lines += ['];', '']
    write('fr_phrases.dart', lines, f"{len(talks)} наборів і діалогів, {sum(len(t['lines']) for t in talks)} реплік")


def write(name: str, lines: list[str], what: str):
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / name).write_text('\n'.join(lines).rstrip('\n') + '\n', encoding='utf-8')
    print(f'lib/src/fr/{name}: {what}')


if __name__ == '__main__':
    build_words()
    build_letters()
    build_phrases()
