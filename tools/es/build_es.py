"""Збирає lib/src/es/*.dart (слова, букви, речення й діалоги Vymova ES)
з tools/es/content/*.txt.

Запуск:  python3 tools/es/build_es.py
"""
from __future__ import annotations

import re
import sys
import unicodedata
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from es_ipa import ipa_word  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
CONTENT = Path(__file__).parent / 'content'
OUT = ROOT / 'lib' / 'src' / 'es'
HEADER = ('// ЗГЕНЕРОВАНО tools/es/build_es.py з tools/es/content/{} — не редагуй вручну.\n'
          '// ignore_for_file: lines_longer_than_80_chars\n')

TIPS = {
    'se_pas': 'se + дієслово = «будується», «кажуть»: хто саме це робить, не важливо. Aquí se habla español.',
    'ser_pas': 'fue + дієприкметник — дія («було винайдено»), está + дієприкметник — стан («відчинено»). Закінчення як у прикметника: fue abierta.',
    'cond2': 'Про минуле, якого не сталося: si lo hubiera sabido, habría venido = якби знав, прийшов би.',
    'subj2': 'Уявне зараз: після si та como si дієслово має форму fuera, tuviera, supiera: si yo fuera rico…',
    'fut_prob': 'Майбутній час тут означає здогад про теперішнє: estará en casa = мабуть, він удома.',
    'gerundio': 'Форма на -ando, -iendo = дія, що триває: riendo = сміючись, sigo trabajando = далі працюю.',
    'ps': 'На початку слова ps- літеру p не чути: psicólogo = «сіколого».',
    'vowels': 'Голосних лише п\'ять: a, e, i, o, u. Вони завжди чіткі, навіть без наголосу: o не стає «а», e не стає «и».',
    'acc': 'Значок ´ показує, на який склад падає наголос. Сам звук не змінюється.',
    'stress_l': 'Слово кінчається на приголосну (не n і не s), тож наголос на останньому складі.',
    'inf': 'Початкова форма дієслова кінчається на -ar, -er або -ir, і наголос завжди на цьому закінченні.',
    'refl': '-se на кінці — як українське «-ся». Воно змінюється: me levanto — я встаю, te levantas — ти встаєш.',
    'b': 'b між голосними м\'яке: губи майже торкаються, але не змикаються. На початку слова — звичайне «б».',
    'v': 'v читається так само, як b: на початку слова «б». Звука «в» в іспанській нема.',
    'c_k': 'c перед a, o, u читається як «к».',
    'c_th': 'c перед e та i читається як англійське th у think: кінчик язика між зубами. Не «с» і не «ц».',
    'cc': 'cc тут — два звуки: «к» і th між зубами: di-rec-ción.',
    'sc': 'sc перед i та e: спершу «с», одразу за ним th між зубами: pis-ci-na.',
    'cion': '-ción — як «сьйон», але з th замість «с». Наголос на «о». Такі слова жіночого роду.',
    'z': 'z завжди читається як th у think: кінчик язика між зубами. Це не українське «з».',
    'ch': 'ch читається як «ч».',
    'd': 'd між голосними м\'яке, як th в англійському this. На початку слова — звичайне «д».',
    'd_fin': 'd у кінці слова дуже слабке, його ледь чути. Слова на -dad жіночого роду.',
    'g': 'g перед a, o, u і приголосними — «ґ», а між голосними м\'якше. Це не «г».',
    'ge': 'g перед e та i читається як сильне «х».',
    'gente': 'g перед e — сильне «х». Слово gente стоїть в однині: hay mucha gente.',
    'gu': 'gue і gui: u не читається, лише «ґ»: juguete — «хуґете».',
    'gua': 'gua читається «ґуа», одним складом.',
    'cua': 'cua читається «куа», одним складом.',
    'sua': 'ua — один склад: «суа-ве».',
    'h': 'h на початку слова ніколи не читається: hola — «ола».',
    'h_mid': 'h усередині слова теж мовчить: голосні просто йдуть одна за одною.',
    'j': 'j читається як сильне «х», твердіше за українське.',
    'reloj': 'j у кінці слова — слабке «х». Наголос на останньому складі: re-loj.',
    'jersey': 'Слово з англійської, але читається по-іспанськи: «херсей», наголос на останньому складі.',
    'hamster': 'Виняток: h у цьому слові читається, як «х».',
    'pizza': 'pizza читається як в італійській, з «ц»: «піца». Іспанського th тут нема.',
    'll': 'll читається майже як «й»: calle — «кайє».',
    'tortilla': 'll — як «й». В Іспанії tortilla — це омлет із картоплею, а в Мексиці — коржик.',
    'apellido': 'Не плутай: el nombre — ім\'я, el apellido — прізвище. В іспанців зазвичай два прізвища.',
    'y': 'y перед голосною — як «й», часто твердіше, ближче до «дь».',
    'enye': 'ñ — м\'яке «нь»: niño — «ніньйо».',
    'qu': 'qu читається просто як «к», u не звучить: queso — «кесо».',
    'rr': 'rr — довге розкотисте «р»: perro (собака), а pero з одним r означає «але».',
    'r_ini': 'r на початку слова розкотисте, так само як rr.',
    'r': 'Одне r усередині чи в кінці слова — один легкий удар язика.',
    'nr': 'r після n розкотисте, як rr: son-risa.',
    'caro': 'Одне r — один легкий удар. Порівняй: caro — дорогий, carro — візок.',
    's': 's завжди «с». Між голосними не стає «з»: casa — «каса».',
    'x': 'x читається як «кс».',
    'ue': 'ue — один склад: puerta — «пуер-та», перше «у» дуже коротке.',
    'ie': 'ie — один склад: tienda — «тьєн-да».',
    'ee': 'Дві сильні голосні поруч (a, e, o) — це два окремі склади: le-er, le-ón.',
    'io': 'Значок над í розділяє голосні на два склади: frí-o, tí-a.',
    'pais': 'Значок над í розділяє голосні: pa-ís, два склади, наголос на другому.',
    'dia': 'día чоловічого роду, хоч і кінчається на -a: el día, los días.',
    'dias': 'Buenos días кажуть до обіду, потім buenas tardes, а пізно ввечері buenas noches.',
    'mano': 'mano жіночого роду, хоч і кінчається на -o: la mano, las manos.',
    'foto': 'foto і moto жіночого роду, бо це скорочення від fotografía і motocicleta: la foto, la moto.',
    'idioma': 'Чоловічого роду, хоч і кінчається на -a: el idioma, los idiomas.',
    'el_agua': 'agua жіночого роду, але в однині має артикль el, бо починається з наголошеного a: el agua fría, las aguas.',
    'el_hambre': 'hambre жіночого роду, але в однині має el, бо починається з наголошеного a: mucha hambre.',
    'el_aula': 'aula жіночого роду, але в однині має el, бо починається з наголошеного a: las aulas.',
    'policia': 'el policía — поліцейський, la policía — поліція (або жінка-поліцейська).',
    'bueno': 'Перед чоловічим іменником bueno скорочується: un buen libro. Про смачну їжу кажуть está bueno.',
    'malo': 'Перед чоловічим іменником malo скорочується: un mal día.',
    'primero': 'Перед чоловічим іменником primero і tercero гублять -o: el primer día, el tercer piso.',
    'planta': 'Перший поверх в Іспанії — planta baja, тож primera planta — це наш другий.',
    'uno': 'Перед чоловічим іменником uno стає un, перед жіночим — una: un gato, una casa.',
    'dieci': 'dieci- це «десять і»: 16–19 пишуться одним словом, наголос на другій частині.',
    'veinti': '21–29 пишуться одним словом: veintiuno, veintidós.',
    'ytres': 'Від 31 числа пишуться окремо, через y: treinta y uno, cuarenta y dos.',
    'sesenta': 'Не сплутай: sesenta — 60, setenta — 70.',
    'cien': 'Рівно сто — cien, а 101 і далі — ciento uno, ciento dos.',
    'cientos': 'Сотні змінюються за родом: doscientos euros, doscientas personas.',
    'mil': 'Перед mil не ставимо un: mil euros. Дві тисячі — dos mil.',
    'euro': 'eu читається «еу», одним складом: «еу-ро».',
    'te': 'té зі значком — чай, а te без значка — «тебе, тобі».',
    'si': 'sí зі значком — «так», а si без значка — «якщо».',
    'no': 'no означає і «ні», і «не»: No, no trabajo — Ні, я не працюю.',
    'hace': 'Про погоду кажуть hace: hace sol, hace calor, hace frío.',
    'tengo': 'Іспанською «мають» голод, спрагу, холод і страх: tengo hambre, tengo sed, tengo frío, tengo miedo.',
    'ser': 'ser — хто ти і який узагалі (soy médico), estar — де ти і в якому стані зараз (estoy en casa, estoy contento).',
    'gustar': 'Дослівно «мені подобається»: me gusta el café, а в множині me gustan los gatos.',
    'conocer': 'conocer — знати людину чи місце, saber — знати факт або вміти щось робити.',
    'tomar': 'tomar un café — випити кави, tomar el autobús — сісти на автобус.',
    'acc_q': 'У питальних словах завжди є значок ´. На початку питання ставиться перевернутий знак ¿.',
    'porque': 'por qué (окремо, зі значком) — «чому», porque (разом) — «бо».',
    'days': 'Дні тижня пишуться з малої літери. el lunes — у понеділок, los lunes — щопонеділка.',
    'meses': 'Місяці пишуться з малої літери і без артикля: en enero.',
    'comida': 'Обід в Іспанії пізній, о 14–15 годині, а вечеря близько 21-ї.',
    'tarde': 'La tarde триває від обіду до темряви: las siete de la tarde — сьома вечора.',
    'la_manana': 'la mañana — ранок, а mañana без артикля — «завтра». mañana por la mañana — завтра вранці.',
    'media': 'Половину додають до години, що минула: las ocho y media — пів на дев\'яту.',
    'hora': 'Відповідь: es la una (перша), але son las dos, son las tres.',
    'largo': 'Обережно: largo означає «довгий», а не «широкий».',
    'rosa': 'rosa і naranja як кольори за родом не змінюються: el bolso rosa, la falda rosa.',
    'ordenador': 'Так кажуть в Іспанії. У Латинській Америці комп\'ютер — computadora.',
    'internet': 'internet зазвичай вживають без артикля. Наголос на останньому складі: inter-net.',
    'ito': '-ito, -ita роблять слово зменшеним: gato — gatito, casa — casita.',
    'uvas': 'Іспанська традиція: опівночі на Новий рік з\'їдають 12 виноградин, по одній на кожен удар годинника.',
    'aburrido': 'ser aburrido — бути нудним, а estar aburrido — нудьгувати.',
    'perf': 'he + дієслово = те, що сталося сьогодні чи недавно. -ar дає -ado, -er та -ir дають -ido: hablar — hablado, comer — comido.',
    'part_irr': 'Особлива форма, її треба запам\'ятати: hacer — hecho, ver — visto, decir — dicho, escribir — escrito, poner — puesto.',
    'indef': 'Так кажуть про вчора чи минулий рік. Форма «я»: -ar дає -é, -er та -ir дають -í. Наголос на останньому складі: compré, comí.',
    'indef_irr': 'Особлива форма для «вчора». Наголос не на кінці слова, і значка ´ нема: tuve, hice, dije.',
    'fui': 'fui — це і «я пішов» (ir), і «я був» (ser). Що саме, видно з речення: fui al cine, fui profesor.',
    'imperf': 'Так кажуть, як було раніше або що робили завжди. -ar дає -aba, -er та -ir дають -ía. Форми «я» і «він» однакові.',
    'imperf_irr': 'Особлива форма: ser — era, ir — iba. Так кажуть, як було раніше або що робили завжди.',
    'ir_a': 'Майбутнє: voy, vas, va, vamos, vais, van + a + дієслово. Voy a comer — я їстиму.',
    'mente': '-mente — як українське закінчення «-о»: claro — claramente. У слові два наголоси, сильніший на men.',
    'comp': 'Порівняння: más + прикметник + que: más grande que — більший, ніж.',
    'superl': 'Найбільший, найменший — це артикль + más: el más grande, la más grande. Особливі: el mejor, el peor.',
    'mayor': 'Про вік людей кажуть mayor (старший) і menor (молодший), а не más viejo.',
    'isimo': '-ísimo, -ísima означає «дуже-дуже»: bueno — buenísimo. Наголос на í.',
    'tan': 'tan ... como — «такий самий, як»: tan alto como tú.',
    'muy': 'muy — дуже — стоїть перед прикметником: muy bonito. А після дієслова — mucho: me gusta mucho.',
    'listo': 'estar listo — бути готовим, а ser listo — бути розумним.',
    'mapa': 'mapa чоловічого роду, хоч і кінчається на -a: el mapa, los mapas.',
    'quedar': 'quedar — домовитися про зустріч: quedamos a las ocho. А me queda bien — мені личить.',
    'embarazada': 'Обережно: embarazada — вагітна, а не «збентежена», хоч і схоже на англійське embarrassed.',
    'tapa': 'tapa — і кришка, і маленька закуска до напою. Ходити по барах і їсти тапас — ir de tapas.',
    'el_aguila': 'Жіночого роду, але в однині має el, бо починається з наголошеного a: el águila, las águilas; el ala, las alas.',
    'guino': 'Дві крапки над ü означають, що u читається: pin-güi-no — «ґві».',
    'guo': 'guo читається «ґуо», одним складом: an-ti-guo.',
    'h_in': 'h усередині слова теж ніколи не читається.',
    'sc_k': 'c перед a, o, u — «к», тож sca, sco — просто «ска», «ско».',
    'camping': 'Слово з англійської. Наголос на першому складі, а g у кінці майже не чути.',
    'razon': 'tener razón — мати рацію: tienes razón — ти маєш рацію. Дієслово «бути» тут не потрібне.',
    'discutir': 'Обережно: discutir найчастіше означає «сперечатися, сваритися», а не просто «обговорювати».',
    'plus': 'había + дієслово на -ado, -ido = те, що сталося ще раніше за інше минуле: cuando llegué, ya había salido.',
    'subj': 'Після espero que, para que, antes de que дієслово міняє голосну: -ar на -e, -er та -ir на -a: hablar — hable, comer — coma.',
    'ojala': '¡Ojalá! — «хоч би!» Після нього дієслово міняє голосну: hace — haga, viene — venga.',
    'cond': 'Форма «б»: до цілого дієслова додають -ía: sería, me gustaría. Особливі: tener — tendría, poder — podría.',
    'pescado': 'pez — риба, що плаває, а pescado — риба на тарілці.',
    'prestar': 'pedir prestado — позичати в когось, prestar — позичати комусь.',
    'gratis': 'gratis не змінюється ні за родом, ні за числом: las entradas son gratis.',
    'eu': 'eu читається «еу» одним складом: Eu-ro-pa, deu-da.',
    'au': 'au читається «ау» одним складом: au-tor, aun-que.',
    'coo': 'Дві однакові голосні в уважній вимові чути обидві: co-or-di-nar, co-o-pe-rar.',
    'eng': 'Слово прийшло з англійської, але іспанці читають його майже по-своєму.',
    'dejar': 'dejar de + дієслово — перестати щось робити: he dejado de fumar. А просто dejar — залишити або дозволити.',
    'volver': 'volver a + дієслово — зробити ще раз: volver a leer — перечитати.',
    'acabar': 'acabar de + дієслово — щойно щось зробити: acabo de comer — я щойно поїв.',
    'soler': 'suelo + дієслово — я зазвичай щось роблю: suelo comer en casa. Про минуле: solía.',
    'tener_que': 'tener que + дієслово — «я маю, мені треба»: tengo que irme.',
    'hay_que': 'hay que + дієслово — «треба» взагалі, без вказівки кому: hay que esperar.',
    'que_rel': 'que без значка ´ зв\'язує дві частини речення: el libro que leo. Зі значком — це питання: ¿qué lees?',
    'quien_rel': 'У питанні пишуть зі значком: ¿quién?, ¿dónde? А всередині розповіді — без нього: la casa donde vivo.',
    'compromiso': 'Обережно: compromiso — це зобов\'язання або домовленість, а не «компроміс». Компроміс — acuerdo.',
    'en_abs': 'Обережно: en absoluto означає «зовсім ні», а не «абсолютно так».',
    'exito': 'Обережно: éxito — це успіх, а не «вихід». Вихід — salida.',
    'oler': 'Перед ue на початку слова з\'являється h: oler — huele. huele bien — добре пахне.',
    'coger': 'В Іспанії coger — звичайне «брати, сідати на автобус». У Латинській Америці слово непристойне, там кажуть tomar.',
    'empadronar': 'empadronarse — зареєструвати місце проживання в міській раді (ayuntamiento). Довідка потрібна майже для всього.',
    'alguien': 'Перед людиною ставлять a: llamo a Ana, veo a alguien. Перед річчю — ні: veo la casa.',
    'hielo': 'hie- на початку слова читається майже як «йє»: hielo, hierba.',
}


def cname(key: str) -> str:
    a, *rest = key.split('_')
    return '_' + a + ''.join(x.capitalize() for x in rest)


def dart_str(s: str) -> str:
    return "'" + s.replace('\\', '\\\\').replace("'", "\\'") + "'"


def file_key(word: str) -> str:
    """Як fileKey у lib/src/edition.dart."""
    w = word.lower().replace('ñ', 'ny').replace('ü', 'ue')
    w = ''.join(c for c in unicodedata.normalize('NFD', w) if not unicodedata.combining(c))
    return re.sub('[^a-z0-9]', '_', w)


def bare(es: str) -> str:
    return re.sub('^(el |la |los |las )', '', es)


def rows(pattern: str):
    """(файл, № рядка, рядок) без порожніх і коментарів."""
    for f in sorted(CONTENT.glob(pattern)):
        for n, line in enumerate(f.read_text(encoding='utf-8').splitlines(), 1):
            line = line.strip()
            if line and not line.startswith('# '):
                yield f, n, line


def word_args(form: str) -> tuple[str | None, dict[str, str]]:
    """Розбирає колонку «форма»: (id, іменовані параметри Word)."""
    wid, named = None, {}
    if form == '-':
        return wid, named
    for part in (x.strip() for x in form.split(';')):
        if part.startswith('id='):
            wid = part[3:]
        elif part.startswith('+'):
            named['feminine'] = part[1:]
        elif part in ('m', 'f'):
            named['gender'] = part
        else:
            raise ValueError(f'незрозуміла форма «{part}»')
    return wid, named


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
        es, form, uk, sent, sent_uk, tip = cols
        if tip != '-' and not tip.startswith('~') and tip not in TIPS:
            sys.exit(f'{f.name}:{n}: невідома підказка {tip}')
        wid, named = word_args(form)
        wid = wid or file_key(bare(es))
        if wid in seen:
            sys.exit(f'{f.name}:{n}: повтор id {wid}')
        seen.add(wid)
        args = [wid, es, ipa_word(es), uk, sent, sent_uk]
        out = [dart_str(a) for a in args]
        if tip.startswith('~'):
            # Підказка лише для одного слова, напр. дослівний зміст ідіоми.
            out.append(f'tip: {dart_str(tip[1:].strip())}')
        elif tip != '-':
            used.add(tip)
            out.append(f'tip: {cname(tip)}')
        out += [f'{k}: {dart_str(v)}' for k, v in named.items()]
        groups[-1][4].append('    Word(' + ', '.join(out) + '),')
    lines = [HEADER.format('words_*.txt') + "import '../words.dart';", '']
    lines += [f'const {cname(t)} = {dart_str(TIPS[t])};' for t in sorted(used)]
    lines += ['', 'const esGroups = <WordGroup>[']
    for gid, title, level, part, words in groups:
        extra = (f', level: {dart_str(level)}' if level != '0' else '') + (f', part: {part}' if part != 1 else '')
        lines += [f'  WordGroup({dart_str(gid)}, {dart_str(title)}{extra}, [', *words, '  ]),']
    lines.append('];')
    write('es_words.dart', lines, f'{len(groups)} груп, {len(seen)} слів')


def build_letters():
    lines = [HEADER.format('letters.txt') + "import '../letters.dart';", '', 'const esLetters = <Letter>[']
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
    write('es_letters.dart', lines, f'{count} букв')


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
        es, uk = [x.strip() for x in line[1:].split('|')]
        partner = line[0] == 'P'
        if line[0] not in 'P-' or (partner and not talks[-1]['dialogue']):
            sys.exit(f'{f.name}:{n}: поганий рядок')
        talks[-1]['lines'].append((es, uk, partner))
    if len({t['id'] for t in talks}) != len(talks):
        sys.exit('Повтор id у фразах')
    lines = [HEADER.format('phrases_*.txt') + "import '../phrases.dart';", '']
    for name, dialogue in (('esSentenceSets', False), ('esDialogues', True)):
        lines.append(f'const {name} = <Talk>[')
        for t in talks:
            if t['dialogue'] != dialogue:
                continue
            gs = ', '.join(dart_str(g) for g in t['groups'])
            lines.append(f"  Talk({dart_str(t['id'])}, {dart_str(t['title'])}, {dart_str(t['about'])},"
                         f" level: '{t['level']}', part: {t['part']}, groups: [{gs}],"
                         + (' isDialogue: true,' if dialogue else '') + ' [')
            for i, (es, uk, partner) in enumerate(t['lines'], 1):
                lines.append(f"    Say({dart_str(t['id'] + str(i))}, {dart_str(es)}, {dart_str(uk)}"
                             + (', partner: true' if partner else '') + '),')
            lines.append('  ]),')
        lines += ['];', '']
    write('es_phrases.dart', lines, f"{len(talks)} наборів і діалогів, {sum(len(t['lines']) for t in talks)} реплік")


def build_sounds():
    """content/sounds.txt → es_sounds.dart (тренажер звуків: мінімальні пари)."""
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
    out = ['// ЗГЕНЕРОВАНО tools/es/build_es.py з tools/es/content/sounds.txt — не редагуй вручну.',
           '/// Тренажер звуків Vymova ES: мінімальні пари.', 'library;', '',
           "import '../sounds.dart';", '', 'const esSoundContrasts = <SoundContrast>[']
    ipa = {}
    for c in cs:
        side = lambda k: f"SoundSide({dart_str(c[k][0])}, {dart_str(c[k][1])}, {dart_str(c[k][2])})"
        out.append(f"  SoundContrast(id: {dart_str(c['id'])}, title: {dart_str(c['title'])},"
                   f" a: {side('A')}, b: {side('B')}, tip: {dart_str(c['tip'])}, pairs: [")
        for a, au, b, bu in c['pairs']:
            out.append(f"    MinPair({dart_str(a)}, {dart_str(au)}, {dart_str(b)}, {dart_str(bu)}),")
            for w in (a, b):
                ipa[w.lower()] = '/ˈpaɾa/' if w == 'para' else ipa_word(w)  # тут para наголошене
        out.append('  ]),')
    out += ['];', '', '/// Транскрипція слів тренажера (без косих рисок).', 'const esMinPairIpa = <String, String>{']
    out += [f"  {dart_str(w)}: {dart_str(i.strip('/'))}," for w, i in sorted(ipa.items())]
    out += ['};', '']
    write('es_sounds.dart', out, f'{len(cs)} звуків, {sum(len(c["pairs"]) for c in cs)} пар')



def build_reading():
    """content/reading.txt + glossary.txt → es_reading.dart (тексти й словничок)."""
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
    out = ['// ЗГЕНЕРОВАНО tools/es/build_es.py з tools/es/content/reading.txt і glossary.txt — не редагуй вручну.',
           '/// Тексти для читання й словничок Vymova ES.', 'library;', '',
           "import '../reading.dart';", '', 'const esReadTexts = <ReadText>[']
    for ti, t in enumerate(texts):
        out.append(f"  ReadText(id: {dart_str(t['id'])}, level: '{t['level']}', title: {dart_str(t['title'])},"
                   f" titleUk: {dart_str(t['title_uk'])}, kind: {dart_str(t['kind'])}, lines: [")
        for i, (es, uk) in enumerate(t['lines'], 1):
            out.append(f"    ReadLine({dart_str(t['id'] + '_' + str(i))}, {dart_str(es)}, {dart_str(uk)}),")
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
            'const esReadingGlossary = <Gloss>[']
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
    write('es_reading.dart', out, f'{len(texts)} текстів, {sum(len(t["lines"]) for t in texts)} речень, '
          f'{len(seen)} слів словничка')


def write(name: str, lines: list[str], what: str):
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / name).write_text('\n'.join(lines).rstrip('\n') + '\n', encoding='utf-8')
    print(f'lib/src/es/{name}: {what}')


if __name__ == '__main__':
    build_words()
    build_letters()
    build_phrases()
    build_sounds()
    build_reading()
