#!/usr/bin/env python3
"""Готує американські варіанти слів і речень для Vymova USA.

Читає lib/src/words.dart, phrases.dart, reading_texts.dart, reading.dart
і пише lib/src/us_english.dart: лише те, що в США інакше
(написання, слова, гроші, транскрипція). Британська версія не змінюється.

Запуск:  python3 tools/usa/build_us.py            -> пише us_english.dart
         python3 tools/usa/build_us.py --diff     -> показує всі зміни
Потрібен пакет cmudict (pip install cmudict) для американської IPA.
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent
SRC = ROOT / 'lib' / 'src'
HERE = Path(__file__).resolve().parent

_S = r"'((?:[^'\\]|\\.)*)'"
_J = r",\s*"


def _u(s):
    return s.replace("\\'", "'")


def load():
    t = (SRC / 'words.dart').read_text(encoding='utf-8')
    words = [dict(id=_u(m[1]), en=_u(m[2]), ipa=_u(m[3]), uk=_u(m[4]),
                  s=_u(m[5]), suk=_u(m[6]), tip=m[7])
             for m in re.finditer(r"Word\(\s*" + _J.join([_S] * 6)
                                  + r"(?:,\s*tip:\s*(\w+))?", t)]
    t = (SRC / 'phrases.dart').read_text(encoding='utf-8')
    says = [dict(id=_u(m[1]), en=_u(m[2]), uk=_u(m[3]))
            for m in re.finditer(r"Say\(\s*" + _J.join([_S] * 3), t)]
    t = (SRC / 'reading_texts.dart').read_text(encoding='utf-8')
    lines = [dict(id=_u(m[1]), en=_u(m[2]), uk=_u(m[3]))
             for m in re.finditer(r"ReadLine\(\s*" + _J.join([_S] * 3), t)]
    t = (SRC / 'reading.dart').read_text(encoding='utf-8')
    gloss = [dict(en=_u(m[1]), ipa=_u(m[2]), uk=_u(m[3]))
             for m in re.finditer(r"Gloss\(\s*" + _J.join([_S] * 3), t)]
    return words, says, lines, gloss


# ---------------------------------------------------------------- написання
def _spelling():
    pairs = {}
    for line in (HERE / 'spelling.txt').read_text(encoding='utf-8').splitlines():
        line = line.split('#')[0].strip()
        if line:
            uk, us = line.split()
            pairs[uk] = us
    return pairs


SPELLING = _spelling()


def _case(src, rep):
    if src[:1].isupper() and not src.isupper() and rep[:1].islower():
        return rep[:1].upper() + rep[1:]
    return rep


def fix_spelling(text):
    def sub(m):
        w = m.group(0)
        us = SPELLING.get(w.lower())
        return _case(w, us) if us else w
    return re.sub(r"[A-Za-z]+", sub, text)


# ------------------------------------------------------------------ слова
# (шаблон, заміна). Порядок важливий: довші вирази спершу.
# У шаблонах (?i) не ставимо: регістр першої букви зберігає _case.
RULES = [
    # житло
    (r"\bblock of flats\b", "apartment building"),
    (r"\bflat battery\b", "dead battery"),
    (r"\bflatmates\b", "roommates"),
    (r"\bflatmate\b", "roommate"),
    (r"\bflats\b", "apartments"),
    (r"(?<!is )(?<!bit )\bflat\b(?!-)(?! (?:tire|tyre|battery|screen))",
     "apartment"),
    (r"\b(?:the|The) lift\b", "the elevator"),
    (r"^lift$", "elevator"),
    (r"\bestate agent\b", "real estate agent"),
    (r"\bground floor\b", "first floor"),
    (r"\bairing cupboard\b", "linen closet"),
    (r"\bcupboard\b", "cabinet"),
    (r"\bwardrobe\b(?<!capsule wardrobe)", "closet"),
    (r"\bsofa\b", "couch"),
    (r"\bduvet\b", "comforter"),
    (r"\btorch\b", "flashlight"),
    (r"\bthe tap\b", "the faucet"),
    (r"^tap$", "faucet"),
    (r"\bin the garden\b(?! shed)", "in the backyard"),
    (r"\b(my|our|small) garden\b", r"\1 yard"),
    (r"\bcleaning rota\b", "chore chart"),
    (r"\brota\b", "schedule"),
    (r"\bbin collection\b", "trash pickup"),
    (r"\btake out the rubbish\b", "take out the trash"),
    (r"\brubbish\b", "trash"),
    (r"\bempty the bin\b", "empty the trash can"),
    (r"\bin the bin\b", "in the trash"),
    (r"^bin$", "trash can"),
    (r"\bnappy\b", "diaper"),
    (r"\bplaster\b", "Band-Aid"),
    # покупки, їжа
    (r"\bcharity shop\b", "thrift store"),
    (r"\bshop(s)?\b(?! online)(?<!china shop)(?<!duty-free shop)"
     r"(?<!swap shop)(?<!just shop)(?<!you shop)", r"store\1"),
    (r"^shop$", "store"),
    (r"\bchemist's\b", "drugstore"),
    (r"\bchemist\b", "pharmacy"),
    (r"\bcrisps\b", "chips"),
    (r"\bburger and chips\b", "burger and fries"),
    (r"\bburger with chips\b", "burger with fries"),
    (r"\bThe chips were\b", "The fries were"),
    (r"^chips$", "fries"),
    (r"\bbiscuits\b", "cookies"),
    (r"\bbiscuit\b", "cookie"),
    (r"\bcough sweets\b", "cough drops"),
    (r"\bsweets\b", "candy"),
    (r"\bget a takeaway\b", "get takeout"),
    (r"\btakeaway\b(?<!key takeaway)", "takeout"),
    (r"\bpacket of crisps\b", "bag of chips"),
    (r"\bpub\b", "bar"),
    (r"\bAnd the bill\b", "And the check"),
    (r"\bpaid the bill and left\b", "paid the check and left"),
    # одяг
    (r"\btrousers\b", "pants"),
    (r"\bjumper\b", "sweater"),
    (r"\btrainers\b", "sneakers"),
    # транспорт
    (r"\bpetrol station\b", "gas station"),
    (r"\bpetrol pump\b", "gas pump"),
    (r"\bstop for petrol\b", "stop for gas"),
    (r"\bpetrol\b", "gasoline"),
    (r"\bmotorway services\b", "rest stop"),
    (r"\bmotorway\b", "highway"),
    (r"\bcar park\b", "parking lot"),
    (r"\blorry\b", "truck"),
    (r"\bpavement\b", "sidewalk"),
    (r"\b(?:the|The) underground\b", "the subway"),
    (r"\bby underground\b", "by subway"),
    (r"^underground$", "subway"),
    (r"\bthe Tube\b", "the subway"),
    (r"\bzebra crossing\b", "crosswalk"),
    (r"\broundabout\b", "traffic circle"),
    (r"\bsat nav\b", "GPS"),
    (r"\bwindscreen\b", "windshield"),
    (r"\bbonnet\b", "hood"),
    (r"\bcar boot sale\b", "yard sale"),
    (r"\bin the boot\b", "in the trunk"),
    (r"\bboot floor\b", "trunk floor"),
    (r"^boot$", "trunk"),
    (r"\breturn ticket\b", "round-trip ticket"),
    (r"\btimetable\b", "schedule"),
    (r"\brailway\b", "railroad"),
    (r"\bcity centre\b", "downtown"),
    (r"\bin the downtown\b", "downtown"),
    (r"\bthe downtown\b", "downtown"),
    # люди, школа, робота
    (r"\bmum\b", "mom"),
    (r"\bMum\b", "Mom"),
    (r"\bmaths\b", "math"),
    (r"\bMaths\b", "Math"),
    (r"\bCV\b", "résumé"),
    (r"\bGP\b", "doctor"),
    (r"\bcouncil tax\b", "property tax"),
    (r"\bfortnight\b", "two weeks"),
    (r"\ba two weeks\b", "two weeks"),
    (r"\blearnt\b", "learned"),
    (r"\bfootball\b", "soccer"),
    (r"\bcinema\b", "movie theater"),
    (r"\bfilms\b", "movies"),
    (r"\bfilm\b(?!-)", "movie"),
    (r"\btoilet\b", "restroom"),
    (r"\bby post\b", "by mail"),
    # черга
    (r"\bqueue overnight\b", "line up overnight"),
    (r"\bqueued\b", "lined up"),
    (r"\bqueues\b", "lines"),
    (r"\bqueue\b", "line"),
    # відпочинок
    (r"\bpackage holiday\b", "vacation package"),
    (r"\bcycling holiday\b", "cycling trip"),
    (r"(?<!national )(?<!public )(?<!mortgage )(?<!working )"
     r"(?<!love )(?<!the )(?<!important )\bholiday\b(?!s)", "vacation"),
    (r"\bthe holiday\b(?! policy)", "the vacation"),
]

# Британські міста → американські (англійською і в перекладі).
PLACES = [
    (r"\bLondon\b", "New York", [("Лондонський", "Нью-Йоркський"),
        ("Лондоні", "Нью-Йорку"), ("Лондона", "Нью-Йорка"), ("Лондон", "Нью-Йорк")]),
    (r"\bEdinburgh\b", "Austin", [("Единбурзі", "Остіні"), ("Единбург", "Остін")]),
    (r"\bOxford\b", "Boston", [("Оксфорда", "Бостона"), ("Оксфорд", "Бостон")]),
    (r"\bLiverpool\b", "Nashville", [("Ліверпуля", "Нешвілла")]),
    (r"\bManchester\b", "Chicago", [("Манчестер", "Чикаго")]),
    (r"\bBrighton\b", "San Diego", [("Брайтоні", "Сан-Дієго")]),
    (r"\bBoxing Day sales\b", "Black Friday sales",
     [("розпродажах 26 грудня", "розпродажах Чорної п'ятниці"),
      ("розпродажів 26 грудня", "розпродажів Чорної п'ятниці"),
      ("Розпродажі 26 грудня", "Розпродажі Чорної п'ятниці")]),
    (r"\bonly the UK\b", "only the US", [("лише Велика Британія", "лише США")]),
    (r"\btwo-nil\b", "two to nothing", []),
    (r"\bwith a pinch of salt\b", "with a grain of salt", []),
]


def _places(en, uk):
    for pat, rep, uks in PLACES:
        if re.search(pat, en):
            en = re.sub(pat, rep, en)
            for a, b in uks:
                uk = uk.replace(a, b)
    return en, uk


ILL = [(r"\bis ill\b", "is sick"), (r"\bfeel ill\b", "feel sick"),
]

# Гроші: фунти → долари, пенси → центи.
MONEY = [
    (r"\bpounds\b", "dollars"), (r"\bpound\b", "dollar"),
    (r"\bpence\b", "cents"), (r"£", "$"),
]
MONEY_UK = [
    (r"фунтів стерлінгів", "доларів"), (r"фунтів", "доларів"),
    (r"фунти", "долари"), (r"фунта", "долара"), (r"фунт", "долар"),
    (r"пенсів", "центів"), (r"пенси", "центи"), (r"пенс", "цент"),
]


def _apply(rules, text):
    for pat, rep in rules:
        if rep is None:
            continue
        text = re.sub(pat, lambda m, rep=rep: _case(m.group(0), m.expand(rep)),
                      text)
    return text


def _articles(text):
    # a apartment → an apartment
    return re.sub(r"\b([Aa]) (apartment|elevator)\b", r"\1n \2", text)


def to_us(text, money_ok=True):
    out = fix_spelling(text)
    out = _apply(RULES, out)
    out = _apply(ILL, out)
    if money_ok and not re.search(r"\b(?:weigh|kilo|lose|lost|gain)", out):
        out = _apply(MONEY, out)
    return _articles(out)


def uk_to_us(uk, en_old, en_new):
    if en_old != en_new and re.search(r"pounds?|pence|£", en_old):
        return _apply(MONEY_UK, uk)
    return uk


def manual():
    """tools/usa/manual.tsv: id<TAB>поле<TAB>новий текст (перемагає все)."""
    out = {}
    path = HERE / 'manual.tsv'
    if path.exists():
        for line in path.read_text(encoding='utf-8').splitlines():
            if line.strip() and not line.startswith('#'):
                key, field, text = line.split('\t', 2)
                out[(key, field)] = text
    return out


def load_tips():
    """Підказки з words.dart: назва константи → текст."""
    t = (SRC / 'words.dart').read_text(encoding='utf-8')
    out = {}
    for m in re.finditer(r"^const (_\w+) =\s*((?:'(?:[^'\\]|\\.)*'\s*)+);", t, re.M):
        out[m[1]] = _u(''.join(re.findall(r"'((?:[^'\\]|\\.)*)'", m[2])))
    return out


def _ipa_generic(seg):
    seg = seg.replace('əʊ', 'oʊ').replace('ɒ', 'ɑː').replace('ɑːː', 'ɑː')
    seg = seg.replace('eə', 'er').replace('ʊə', 'ʊr').replace('ɜː', 'ɝː')
    return re.sub('(?<!a)ɪə', 'ɪr', seg)


def us_tip(name, text, manual_tips, us_ipa):
    if name in manual_tips:
        return manual_tips[name]
    text = fix_spelling(text)
    head = re.match(r"[A-Za-z']+", text)
    first = [True]

    def sub(m):
        seg = m.group(1)
        between = text[head.end():m.start()] if head else 'x'
        if first[0] and head and not re.search('[A-Za-z]', between):
            first[0] = False
            us = us_ipa._word(head.group(0))
            if us and len(seg.split()) == 1:
                return '/' + us + '/'
        first[0] = False
        return '/' + _ipa_generic(seg) + '/'
    out = re.sub(r"(?<![A-Za-z])/([^/\s][^/]*)/", sub, text)
    out = out.replace('у британській вимові', 'в американській вимові')
    if re.search('британ|Британ', out):
        print(f'УВАГА підказка {name}: {out}')
    return out


def dart(s):
    return "'" + s.replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$') + "'"


def main():
    import us_ipa
    words, says, lines, gloss = load()
    man = manual()
    diff = '--diff' in sys.argv
    w_out, s_out, l_out, g_out = [], [], [], []
    changed_audio = []
    for w in words:
        en = man.get((w['id'], 'en'), to_us(w['en']))
        s0, suk0 = _places(to_us(w['s']), w['suk'])
        en = _places(en, '')[0] if (w['id'], 'en') not in man else en
        s = man.get((w['id'], 's'), s0)
        uk = man.get((w['id'], 'uk'), w['uk'])
        suk = man.get((w['id'], 'suk'), uk_to_us(suk0, w['s'], s))
        ipa = man.get((w['id'], 'ipa')) or us_ipa.ipa(en, w['ipa'])
        w_out.append((w['id'], en if en != w['en'] else None, ipa,
                      uk if uk != w['uk'] else None,
                      s if s != w['s'] else None,
                      suk if suk != w['suk'] else None))
        stem = en.lower()[:3]
        if stem not in s.lower():
            print(f"УВАГА {w['id']}: «{en}» нема в реченні: {s}")
        if en != w['en']:
            changed_audio.append(f"w_{w['id']}.ogg")
            if diff:
                print(f"W {w['id']}: {w['en']} -> {en}")
        if s != w['s']:
            changed_audio.append(f"s_{w['id']}.ogg")
            if diff:
                print(f"S {w['id']}: {w['s']}\n   -> {s}")
    for p in says:
        en0, uk0 = _places(to_us(p['en']), p['uk'])
        en = man.get((p['id'], 'en'), en0)
        uk = man.get((p['id'], 'uk'), uk_to_us(uk0, p['en'], en))
        if en != p['en'] or uk != p['uk']:
            s_out.append((p['id'], en, uk))
            changed_audio.append(f"p_{p['id']}.ogg")
            if diff:
                print(f"P {p['id']}: {p['en']}\n   -> {en}")
    for l in lines:
        en0, uk0 = _places(to_us(l['en']), l['uk'])
        en = man.get((l['id'], 'en'), en0)
        uk = man.get((l['id'], 'uk'), uk_to_us(uk0, l['en'], en))
        if en != l['en'] or uk != l['uk']:
            l_out.append((l['id'], en, uk))
            changed_audio.append(f"r_{l['id']}.ogg")
            if diff:
                print(f"R {l['id']}: {l['en']}\n   -> {en}")
    for g in gloss:
        en = fix_spelling(g['en'])  # лише написання: значення слів у текстах інше
        g_out.append((g['en'], en if en != g['en'] else None,
                      us_ipa.ipa(en, g['ipa'])))
    if diff:
        print(len(changed_audio), 'audio files change')
        return

    manual_tips = {}
    for line in (HERE / 'tips.tsv').read_text(encoding='utf-8').splitlines():
        if line and not line.startswith('#'):
            k, _, v = line.partition('\t')
            manual_tips[k] = v
    tips = load_tips()
    t_out = []
    for name, text in tips.items():
        us = us_tip(name, text, manual_tips, us_ipa)
        if us != text:
            t_out.append((text, us))

    o = ['// Згенеровано tools/usa/build_us.py — вручну не редагувати.',
         '// Американські варіанти для Vymova USA (лише те, що відрізняється,',
         '// і американська транскрипція всіх слів).', '',
         '/// id слова → (слово, IPA, переклад, речення, переклад речення);',
         '/// null — як у британській версії.',
         'const usWords = <String, (String?, String, String?, String?, String?)>{']
    for wid, en, ipa, uk, s, suk in w_out:
        f = lambda v: 'null' if v is None else dart(v)
        o.append(f'  {dart(wid)}: ({f(en)}, {dart(ipa)}, {f(uk)}, {f(s)}, {f(suk)}),')
    o += ['};', '', '/// id репліки → (англійською, українською).',
          'const usSays = <String, (String, String)>{']
    o += [f'  {dart(i)}: ({dart(e)}, {dart(u)}),' for i, e, u in s_out]
    o += ['};', '', '/// id речення тексту → (англійською, українською).',
          'const usReadLines = <String, (String, String)>{']
    o += [f'  {dart(i)}: ({dart(e)}, {dart(u)}),' for i, e, u in l_out]
    o += ['};', '', '/// слово словничка → (американське написання або null, IPA).',
          'const usGloss = <String, (String?, String)>{']
    o += [f"  {dart(k)}: ({'null' if e is None else dart(e)}, {dart(i)}),"
          for k, e, i in g_out]
    o += ['};', '', '/// британська підказка вимови → американська ("" — не показувати).',
          'const usTips = <String, String>{']
    o += [f'  {dart(k)}: {dart(v)},' for k, v in t_out]
    o += ['};', '']
    (SRC / 'us_english.dart').write_text('\n'.join(o), encoding='utf-8')
    (HERE / 'changed_audio.txt').write_text('\n'.join(changed_audio) + '\n',
                                            encoding='utf-8')
    print(f'us_english.dart: {len(w_out)} слів, {len(s_out)} реплік, '
          f'{len(l_out)} речень текстів; звуків переозвучити: {len(changed_audio)}')


if __name__ == '__main__':
    sys.path.insert(0, str(HERE))
    main()
