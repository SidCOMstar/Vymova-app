"""Збирає lib/src/it/*.dart (слова, букви, речення й діалоги Vymova IT)
з tools/it/content/*.txt.

Запуск (потрібен piper-tts для транскрипції):  python3 tools/it/build_it.py
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from it_ipa import ipa_word  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
CONTENT = Path(__file__).parent / 'content'
OUT = ROOT / 'lib' / 'src' / 'it'
HEADER = ('// ЗГЕНЕРОВАНО tools/it/build_it.py з tools/it/content/{} — не редагуй вручну.\n'
          '// ignore_for_file: lines_longer_than_80_chars\n')

TIPS = {
    'doppie': 'Подвоєна приголосна звучить довше, ніби на ній коротка зупинка: gatto — «ґат-то», nonna — «нон-на». Від цього залежить зміст: penna — ручка, pena — жаль.',
    'vocali': 'Кожну голосну вимовляй чітко, навіть без наголосу: o лишається «о», e лишається «е».',
    'ci': 'c перед e та i читається як «ч»: cena, cinque.',
    'gi': 'g перед e та i читається як «дж» одним звуком: gelato, oggi.',
    'ch': 'ch читається як «к», а gh — як «ґ»: chiave, ghiaccio. h тут лише «захищає» твердий звук.',
    'cia': 'У cia, cio, gia, gio літера i не читається, вона лише пом\'якшує c та g: ciao — «чао», giorno — «джорно».',
    'gli': 'gli читається як м\'яке довге «льї»: figlio — «фільльо». Не «ґлі».',
    'gn': 'gn читається як м\'яке довге «нь»: bagno — «баньньо».',
    'gu': 'gu перед голосною читається як «ґу» разом з нею: guidare — «ґуїдаре», guancia — «ґуанча».',
    'sc': 'sc перед e та i читається як «ш»: pesce — «пеш-ше».',
    'z': 'z тут читається як «ц»: grazie — «ґраціє», pizza — «піцца».',
    'z_dz': 'z тут читається як «дз»: zero — «дзеро», mezzo — «меддзо».',
    's_z': 'Одне s між голосними зазвичай читається як «з»: casa — «каза». На півдні Італії почуєш і «каса».',
    'r': 'r дзвінке, кінчиком язика, як українське «р». Подвоєне rr — довге: birra.',
    'h': 'h ніколи не читається: hotel — «отель», hobby — «обі».',
    'qu': 'qu читається як «ку» разом з наступною голосною: quattro — «кваттро», acqua — «аккуа».',
    'accento': 'Значок над останньою голосною показує наголос: читай її сильно й коротко — caffè, città, lunedì.',
    'accento_i': 'Наголос на i: farmacia — «фармачІя», polizia — «поліцІя».',
    'stress3': 'Наголос на третьому складі від кінця. На письмі його не видно, тож запам\'ятай на слух: tavolo — «тАволо», telefono — «телЕфоно».',
    'art_lo': 'Перед z, ps, gn та s з приголосною артикль il стає lo, а i — gli: lo zucchero, gli studenti.',
    'art_l': 'Перед голосною артикль скорочується до l\' і читається разом зі словом: l\'acqua — «лаккуа».',
    'genere': 'Закінчення обманює: la mano, la foto, la moto — жіночий рід, а il cinema — чоловічий.',
}


def cname(key: str) -> str:
    a, *rest = key.split('_')
    return '_' + a + ''.join(x.capitalize() for x in rest)


def dart_str(s: str) -> str:
    return "'" + s.replace('\\', '\\\\').replace("'", "\\'") + "'"


# Рід іменників з l' без множини або з незвичною множиною (l'uovo — le uova).
GENDER_L = {
    "l'acqua": 'f', "l'uovo": 'm', "l'orecchio": 'm', "l'olio": 'm', "l'aglio": 'm', "l'uva": 'f', "l'età": 'f',
    "l'acqua frizzante": 'f', "l'abbigliamento": 'm', "l'estero": 'm', "l'Italia": 'f', "l'oro": 'm', "l'est": 'm',
    "l'ovest": 'm', "l'eco": 'f', "l'ortografia": 'f', "l'argilla": 'f', "l'assistenza": 'f',
    "l'inquinamento": 'm', "l'intelligenza artificiale": 'f', "l'afa": 'f', "l'infanzia": 'f', "l'hosting": 'm',
    "l'affidabilità": 'f', "l'insonnia": 'f', "l'elettricità": 'f', "l'isolamento": 'm',
    "l'ufficio oggetti smarriti": 'm', "l'alimentazione": 'f', "l'universo": 'm', "l'educazione": 'f',
    "l'autenticazione": 'f', "l'identità": 'f', "l'etichettatura": 'f', "l'alta stagione": 'f', "l'ansia": 'f',
    "l'affollamento": 'm', "l'aritmetica": 'f', "l'efficienza": 'f', "l'umidità": 'f', "l'età pensionabile": 'f',
    "l'equilibrio": 'm', "l'accessibilità": 'f',
    "l'argomentazione": 'f', "l'obiezione": 'f', "l'affetto": 'm', "l'integrazione": 'f', "l'impegnativa": 'f',
    "l'impresa": 'f', "l'infrastruttura": 'f', "l'inferenza": 'f', "l'intesa": 'f', "l'opposizione": 'f',
    "l'economia": 'f', "l'imposta": 'f', "l'automazione": 'f', "l'autorizzazione": 'f', "l'etica": 'f',
    "l'esigenza": 'f', "l'ultima ora": 'f', "l'entusiasmo": 'm', "l'invidia": 'f', "l'inaugurazione": 'f',
    "l'osservazione": 'f', "l'autostima": 'f', "l'ingegno": 'm', "l'urbanistica": 'f', "l'imputato": 'm',
    "l'assoluzione": 'f', "l'inchiesta": 'f', "l'editoriale": 'm', "l'informatore": 'm',
    "l'assistenza domiciliare": 'f', "l'effetto serra": 'm', "l'adattamento": 'm', "l'ambasciata": 'f',
    "l'arte culinaria": 'f', "l'avvertimento": 'm', "l'unica cosa che": 'f', "l'immigrazione": 'f',
    "l'espulsione": 'f', "l'azione": 'f', "l'aspettativa di vita": 'f', "l'inquadratura": 'f', "l'appello": 'm',
    "l'indignazione": 'f', "l'euforia": 'f', "l'orchestrazione": 'f', "l'adattatore": 'm', "l'allevamento": 'm',
    "l'agricoltura biologica": 'f', "l'ingegneria genetica": 'f', "l'inflazione": 'f', "l'ingrandimento": 'm',
    "l'inserimento": 'm', "l'autoambulanza": 'f', "l'emarginazione": 'f', "l'ebbrezza": 'f', "l'avventura": 'f',
    "l'assemblea": 'f', "l'assistenza clienti": 'f', "l'operatore": 'm', "l'addestratore": 'm', "l'elasticità": 'f',
    "l'epidemia": 'f', "l'immunità di gregge": 'f', "l'onomastico": 'm', "l'anticipo": 'm', "l'eruzione": 'f',
    "l'uragano": 'm', "l'evacuazione": 'f', "l'esposizione": 'f', "l'accesso unico": 'm', "l'inoltro": 'm',
    "l'attivazione": 'f', "l'inclusione": 'f', "l'accompagnatore": 'm', "l'allagamento": 'm', "l'allineamento": 'm',
    "l'autenticità": 'f', "l'igrometro": 'm', "l'impronta ecologica": 'f', "l'intonazione": 'f',
    "l'italiano standard": 'm', "l'entità del danno": 'f', "l'animazione": 'f', "l'alternativa": 'f',
    "l'ecografia": 'f', "l'orbita": 'f', "l'assenza di gravità": 'f', "l'anonimizzazione": 'f', "l'asse": 'm',
    "l'autonomia": 'f', "l'investitore": 'm', "l'esportazione": 'f', "l'importazione": 'f', "l'agriturismo": 'm',
    "l'indifferenziata": 'f', "l'addio al carbone": 'm', "l'energia eolica": 'f', "l'idrogeno": 'm',
    "l'oratore": 'm', "l'aneddoto": 'm', "l'elencazione": 'f', "l'incentivo": 'm', "l'ambizione": 'f',
    "l'insicurezza": 'f', "l'affidamento": 'm', "l'anteprima": 'f', "l'immagine pubblica": 'f',
    "l'affluenza alle urne": 'f', "l'ambasciatore": 'm', "l'età della pietra": 'f', "l'acquerello": 'm',
    "l'autoritratto": 'm', "l'asta": 'f', "l'esperienza utente": 'f', "l'imbuto": 'm',
    "l'avvelenamento dei dati": 'm', "l'aggiramento": 'm', "l'inganno": 'm', "l'autofficina": 'f',
    "l'industria della moda": 'f', "l'espositore": 'm', "l'orticello": 'm', "l'appezzamento": 'm', "l'asma": 'f',
    "l'inalatore": 'm', "l'orticaria": 'f', "l'autodisciplina": 'f', "l'assistenza ai server": 'f',
    "l'analisi degli errori": 'f', "l'architettura software": 'f',
}


def rows(pattern: str):
    """(файл, № рядка, рядок) без порожніх і коментарів."""
    for f in sorted(CONTENT.glob(pattern)):
        for n, line in enumerate(f.read_text(encoding='utf-8').splitlines(), 1):
            line = line.strip()
            if line and not line.startswith('# '):
                yield f, n, line


def gender_l(it: str, plural: str) -> str | None:
    """Рід слова з l': за списком або за артиклем множини."""
    if it in GENDER_L:
        return GENDER_L[it]
    return 'm' if plural.startswith('gli ') else 'f' if plural.startswith('le ') else None


def build_words():
    groups, seen, used = [], set(), set()
    for f, n, line in rows('words_*.txt'):
        if line.startswith('## '):
            gid, title, level, part = [x.strip() for x in line[3:].split('|')]
            groups.append((gid, title, level, int(part), []))
            continue
        cols = [x.strip() for x in line.split('|')]
        if len(cols) != 7:
            sys.exit(f'{f.name}:{n}: треба 7 колонок, є {len(cols)}')
        wid, it, plural, uk, sent, sent_uk, tip = cols
        if tip != '-' and tip not in TIPS:
            sys.exit(f'{f.name}:{n}: невідома підказка {tip}')
        if not re.fullmatch('[a-z0-9_]+', wid) or wid in seen:
            sys.exit(f'{f.name}:{n}: поганий id або повтор: {wid}')
        seen.add(wid)
        named = {} if plural == '-' else {'plural': plural}
        if it.startswith("l'"):
            gender = gender_l(it, plural)
            if not gender:
                sys.exit(f'{f.name}:{n}: не вказано рід {it}')
            named['gender'] = gender
        args = [wid, it, ipa_word(it), uk, sent, sent_uk]
        out = [dart_str(a) for a in args]
        if tip != '-':
            used.add(tip)
            out.append(f'tip: {cname(tip)}')
        out += [f'{k}: {dart_str(v)}' for k, v in named.items()]
        groups[-1][4].append('    Word(' + ', '.join(out) + '),')
    lines = [HEADER.format('words_*.txt') + "import '../words.dart';", '']
    lines += [f'const {cname(t)} = {dart_str(TIPS[t])};' for t in sorted(used)]
    lines += ['', 'const itGroups = <WordGroup>[']
    for gid, title, level, part, words in groups:
        extra = (f', level: {dart_str(level)}' if level != '0' else '') + (f', part: {part}' if part != 1 else '')
        lines += [f'  WordGroup({dart_str(gid)}, {dart_str(title)}{extra}, [', *words, '  ]),']
    lines.append('];')
    write('it_words.dart', lines, f'{len(groups)} груп, {len(seen)} слів')


def build_letters():
    lines = [HEADER.format('letters.txt') + "import '../letters.dart';", '', 'const itLetters = <Letter>[']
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
    write('it_letters.dart', lines, f'{count} букв')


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
        it, uk = [x.strip() for x in line[1:].split('|')]
        partner = line[0] == 'P'
        if line[0] not in 'P-' or (partner and not talks[-1]['dialogue']):
            sys.exit(f'{f.name}:{n}: поганий рядок')
        talks[-1]['lines'].append((it, uk, partner))
    if len({t['id'] for t in talks}) != len(talks):
        sys.exit('Повтор id у фразах')
    lines = [HEADER.format('phrases_*.txt') + "import '../phrases.dart';", '']
    for name, dialogue in (('itSentenceSets', False), ('itDialogues', True)):
        lines.append(f'const {name} = <Talk>[')
        for t in talks:
            if t['dialogue'] != dialogue:
                continue
            gs = ', '.join(dart_str(g) for g in t['groups'])
            lines.append(f"  Talk({dart_str(t['id'])}, {dart_str(t['title'])}, {dart_str(t['about'])},"
                         f" level: '{t['level']}', part: {t['part']}, groups: [{gs}],"
                         + (' isDialogue: true,' if dialogue else '') + ' [')
            for i, (it, uk, partner) in enumerate(t['lines'], 1):
                lines.append(f"    Say({dart_str(t['id'] + str(i))}, {dart_str(it)}, {dart_str(uk)}"
                             + (', partner: true' if partner else '') + '),')
            lines.append('  ]),')
        lines += ['];', '']
    write('it_phrases.dart', lines, f"{len(talks)} наборів і діалогів, {sum(len(t['lines']) for t in talks)} реплік")


def build_sounds():
    """content/sounds.txt → it_sounds.dart (тренажер звуків: мінімальні пари)."""
    cs = []
    for n, raw in enumerate((CONTENT / 'sounds.txt').read_text(encoding='utf-8').splitlines(), 1):
        line = raw.strip()
        if not line or (line.startswith('#') and not line.startswith('##')):
            continue
        if line.startswith('## '):
            cid, title = [x.strip() for x in line[3:].split('|')]
            cs.append(dict(id=cid, title=title, pairs=[]))
            continue
        cols = [x.strip() for x in line.split('|')]
        c = cs[-1]
        if cols[0] in ('A', 'B') and len(cols) == 4:
            c[cols[0]] = cols[1:]
        elif cols[0] == 'T' and len(cols) == 2:
            c['tip'] = cols[1]
        elif len(cols) == 4:
            c['pairs'].append(cols)
        else:
            sys.exit(f'sounds.txt:{n}: поганий рядок')
    out = ['// ЗГЕНЕРОВАНО tools/it/build_es.py з tools/it/content/sounds.txt — не редагуй вручну.',
           '/// Тренажер звуків Vymova IT: мінімальні пари.', 'library;', '',
           "import '../sounds.dart';", '', 'const itSoundContrasts = <SoundContrast>[']
    ipa = {}
    for c in cs:
        side = lambda k: f"SoundSide({dart_str(c[k][0])}, {dart_str(c[k][1])}, {dart_str(c[k][2])})"
        out.append(f"  SoundContrast(id: {dart_str(c['id'])}, title: {dart_str(c['title'])},"
                   f" a: {side('A')}, b: {side('B')}, tip: {dart_str(c['tip'])}, pairs: [")
        for a, au, b, bu in c['pairs']:
            out.append(f"    MinPair({dart_str(a)}, {dart_str(au)}, {dart_str(b)}, {dart_str(bu)}),")
            for w in (a, b):
                ipa[w.lower()] = ipa_word(w)
        out.append('  ]),')
    out += ['];', '', '/// Транскрипція слів тренажера (без косих рисок).', 'const itMinPairIpa = <String, String>{']
    out += [f"  {dart_str(w)}: {dart_str(i.strip('/'))}," for w, i in sorted(ipa.items())]
    out += ['};', '']
    write('it_sounds.dart', out, f'{len(cs)} звуків, {sum(len(c["pairs"]) for c in cs)} пар')



def build_reading():
    """content/reading.txt + glossary.txt → it_reading.dart (тексти й словничок)."""
    texts = []
    for n, raw in enumerate((CONTENT / 'reading.txt').read_text(encoding='utf-8').splitlines(), 1):
        line = raw.strip()
        if not line or (line.startswith('#') and not line.startswith('##')):
            continue
        cols = [x.strip() for x in line[2:].split('|')]
        if line.startswith('## '):
            tid, level, title, title_uk, kind = cols
            texts.append(dict(id=tid, level=level, title=title, title_uk=title_uk, kind=kind, lines=[], quiz=[]))
        elif line.startswith('- ') and len(cols) == 2:
            texts[-1]['lines'].append(cols)
        elif line.startswith('? ') and len(cols) == 3:
            opts = [o.strip() for o in cols[1].split(';')]
            texts[-1]['quiz'].append((cols[0], opts, int(cols[2])))
        else:
            sys.exit(f'reading.txt:{n}: поганий рядок')
    out = ['// ЗГЕНЕРОВАНО tools/it/build_es.py з tools/it/content/reading.txt і glossary.txt — не редагуй вручну.',
           '/// Тексти для читання й словничок Vymova IT.', 'library;', '',
           "import '../reading.dart';", '', 'const itReadTexts = <ReadText>[']
    for ti, t in enumerate(texts):
        out.append(f"  ReadText(id: {dart_str(t['id'])}, level: '{t['level']}', title: {dart_str(t['title'])},"
                   f" titleUk: {dart_str(t['title_uk'])}, kind: {dart_str(t['kind'])}, lines: [")
        for i, (it, uk) in enumerate(t['lines'], 1):
            out.append(f"    ReadLine({dart_str(t['id'] + '_' + str(i))}, {dart_str(it)}, {dart_str(uk)}),")
        out.append('  ], quiz: [')
        for qi, (q, opts, ans) in enumerate(t['quiz']):
            # Правильну відповідь у файлі пишемо будь-де, а тут ставимо на різні місця.
            right = opts[ans]
            rest = [o for i, o in enumerate(opts) if i != ans]
            pos = (ti + qi * 2) % len(opts)
            opts = rest[:pos] + [right] + rest[pos:]
            os_ = ', '.join(dart_str(o) for o in opts)
            out.append(f"    ReadQuiz({dart_str(q)}, [{os_}], {pos}),")
        out.append('  ]),')
    out += ['];', '', '/// Словничок читання: форми слів, яких нема серед слів застосунку.',
            'const itReadingGlossary = <Gloss>[']
    gl = CONTENT / 'glossary.txt'
    seen = set()
    for n, raw in enumerate(gl.read_text(encoding='utf-8').splitlines() if gl.exists() else [], 1):
        line = raw.strip()
        if not line or line.startswith('#'):
            continue
        cols = [x.strip() for x in line.split('|')]
        if len(cols) != 2 or cols[0].lower() in seen:
            sys.exit(f'glossary.txt:{n}: поганий рядок або повтор')
        seen.add(cols[0].lower())
        out.append(f"  Gloss({dart_str(cols[0])}, {dart_str(ipa_word(cols[0]).strip('/'))}, {dart_str(cols[1])}),")
    out += ['];', '']
    write('it_reading.dart', out, f'{len(texts)} текстів, {sum(len(t["lines"]) for t in texts)} речень, '
          f'{len(seen)} слів словничка')


def write(name: str, lines: list[str], what: str):
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / name).write_text('\n'.join(lines).rstrip('\n') + '\n', encoding='utf-8')
    print(f'lib/src/it/{name}: {what}')


if __name__ == '__main__':
    build_words()
    build_letters()
    build_phrases()
    build_sounds()
    build_reading()
