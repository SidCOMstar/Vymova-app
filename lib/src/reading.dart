/// Логіка розділу «Читання»: розбиття речення на слова і переклад слова
/// дотиком. Слово шукаємо спершу в словничку читання ([readingGlossary]),
/// потім у словах застосунку (words.dart), також у простих формах:
/// files → file, added → add, using → use.
library;

import 'de/de_reading.dart';
import 'edition.dart';
import 'es/es_reading.dart';
import 'it/it_reading.dart';
import 'us_english.dart';
import 'words.dart';

export 'reading_texts.dart';

/// Слово словничка читання. Озвучка: assets/audio/g_СЛОВО.ogg.
class Gloss {
  const Gloss(this.key, this._ipa, this.uk);

  /// Британське написання: за ним названо файл озвучки g_….ogg.
  final String key;
  final String _ipa;
  final String uk;

  /// У Vymova USA — американське написання й транскрипція.
  (String?, String)? get _us => isUsa ? usGloss[key] : null;
  String get en => _us?.$1 ?? key;
  String get ipa => _us?.$2 ?? _ipa;
}

/// Що показати, коли торкнулися слова.
class ReadEntry {
  const ReadEntry({
    required this.word,
    required this.ipa,
    required this.uk,
    required this.asset,
    this.form,
    this.wordId,
  });

  /// Основна форма слова (file).
  final String word;
  final String ipa;
  final String uk;
  final String asset;

  /// Як слово стоїть у тексті, якщо форма інша (files).
  final String? form;

  /// Id слова з words.dart, якщо воно звідти.
  final String? wordId;
}

/// Ім’я файлу озвучки для слова словничка.
String glossAsset(String en) => isDe || isEs || isIt
    ? 'assets/audio/g_${accentKey(en)}.ogg'
    : 'assets/audio/g_${en.toLowerCase().replaceAll(RegExp('[^a-z0-9-]'), '_')}.ogg';

/// Шматок речення: слово (можна торкнутися) або розділові знаки.
class ReadToken {
  const ReadToken(this.text, {this.isWord = false});

  final String text;
  final bool isWord;

  /// Слово без розділових знаків, малими літерами.
  String get key => normalizeWord(text);
}

/// Літери слова: у Vymova DE також умлаути й ß, у Vymova ES — á, ñ,
/// у Vymova IT — à, è, ò тощо.
const _letters = 'A-Za-zÄÖÜäöüßÁÉÍÓÚÑáéíóúñÀÈÌÒÙàèìòù';

String normalizeWord(String raw) => raw
    .replaceAll('’', "'")
    .replaceAll(RegExp('^[^$_letters]+|[^$_letters]+\$'), '')
    .toLowerCase();

/// Розбиває речення на слова з розділовими знаками поруч:
/// «Oops!» → «Oops» + «!».
List<ReadToken> tokenize(String sentence) {
  final out = <ReadToken>[];
  for (final part in sentence.split(' ')) {
    if (part.isEmpty) continue;
    final m = RegExp('^([^$_letters]*)(.*?)([^$_letters]*)\$')
        .firstMatch(part)!;
    final lead = m[1]!, core = m[2]!, tail = m[3]!;
    if (lead.isNotEmpty) out.add(ReadToken(lead));
    if (core.isNotEmpty) out.add(ReadToken(core, isWord: true));
    if (tail.isNotEmpty) out.add(ReadToken(tail));
  }
  return out;
}

/// Можливі основні форми: спершу саме слово, потім довші основи.
List<String> wordVariants(String w) {
  if (isDe) return _deVariants(w);
  if (isEs) return _esVariants(w);
  if (isIt) return _itVariants(w);
  final v = <String>[];
  void add(String s) {
    if (s.length >= 2 && !v.contains(s)) v.add(s);
  }

  if (w.endsWith("'s")) add(w.substring(0, w.length - 2));
  const rules = [
    ('ies', 'y'),
    ('ied', 'y'),
    ('ily', 'y'),
    ('es', ''),
    ('s', ''),
    ('ed', ''),
    ('ed', 'e'),
    ('ing', ''),
    ('ing', 'e'),
    ('er', ''),
    ('er', 'e'),
    ('est', ''),
    ('ly', ''),
  ];
  for (final (suf, rep) in rules) {
    if (!w.endsWith(suf) || w.length - suf.length < 2) continue;
    final base = w.substring(0, w.length - suf.length) + rep;
    add(base);
    // stopped → stop, running → run
    if (rep.isEmpty &&
        suf != 's' &&
        suf != 'es' &&
        base.length > 2 &&
        base[base.length - 1] == base[base.length - 2]) {
      add(base.substring(0, base.length - 1));
    }
  }
  v.sort((a, b) => b.length.compareTo(a.length));
  return [w, ...v.where((s) => s != w)];
}

/// Німецькі закінчення: Dateien → Datei, öffnest → öffne(n), kleine → klein.
List<String> _deVariants(String w) {
  final v = <String>[];
  const rules = [
    ('ern', ''),
    ('en', ''),
    ('en', 'e'),
    ('em', ''),
    ('er', ''),
    ('es', ''),
    ('st', 'en'),
    ('st', 'n'),
    ('t', 'en'),
    ('t', 'n'),
    ('te', 'en'),
    ('ten', 'en'),
    ('e', ''),
    ('e', 'en'),
    ('n', ''),
    ('s', ''),
  ];
  for (final (suf, rep) in rules) {
    if (!w.endsWith(suf) || w.length - suf.length < 3) continue;
    final base = w.substring(0, w.length - suf.length) + rep;
    if (base != w && !v.contains(base)) v.add(base);
  }
  return [w, ...v];
}

/// Іспанські закінчення: archivos → archivo, veces → vez, nueva → nuevo,
/// condiciones → condición. Форми дієслів записано у словничку читання.
List<String> _esVariants(String w) {
  final v = <String>[];
  const rules = [
    ('ciones', 'ción'),
    ('siones', 'sión'),
    ('ces', 'z'),
    ('s', ''),
    ('es', ''),
    ('as', 'o'),
    ('a', 'o'),
  ];
  for (final (suf, rep) in rules) {
    if (!w.endsWith(suf) || w.length - suf.length < 2) continue;
    final base = w.substring(0, w.length - suf.length) + rep;
    if (!v.contains(base)) v.add(base);
  }
  return [w, ...v];
}

/// Італійські форми: l'acqua → acqua, giorni → giorno, chiavi → chiave,
/// amiche → amica, nuova → nuovo. Форми дієслів записано у словничку читання.
List<String> _itVariants(String w) {
  final bare = w.replaceFirst(RegExp("^[a-z]+'(?=.)"), '');
  final v = <String>[w, if (bare != w) bare];
  const rules = [
    ('chi', 'co'),
    ('ghi', 'go'),
    ('che', 'ca'),
    ('ghe', 'ga'),
    ('i', 'o'),
    ('i', 'e'),
    ('i', 'io'),
    ('i', 'a'),
    ('e', 'a'),
    ('e', 'o'),
    ('a', 'o'),
  ];
  for (final (suf, rep) in rules) {
    if (!bare.endsWith(suf) || bare.length - suf.length < 2) continue;
    final base = bare.substring(0, bare.length - suf.length) + rep;
    if (!v.contains(base)) v.add(base);
  }
  return v;
}

/// Слово з words.dart без артикля: «il gatto», «l'acqua» → «gatto», «acqua».
String _bareIt(String s) =>
    s.toLowerCase().replaceFirst(RegExp("^(il|lo|la|i|gli|le) |^l'"), '');

/// Слово з words.dart без артикля: «el gato» → «gato».
String _bareEs(String s) =>
    s.toLowerCase().replaceFirst(RegExp(r'^(el|la|los|las) '), '');

/// Слово з words.dart без артикля: «der Hund» → «hund».
String _bareDe(String s) =>
    s.toLowerCase().replaceFirst(RegExp(r'^(der|die|das|sich) '), '');

/// Словничок читання поточного видання.
List<Gloss> get readingGlossary => isDe
    ? deReadingGlossary
    : isEs
    ? esReadingGlossary
    : isIt
    ? itReadingGlossary
    : isFr
    ? const []
    : _enReadingGlossary;

final Map<String, Gloss> _glossByWord = {
  for (final g in readingGlossary) g.en.toLowerCase(): g,
};

final Map<String, Word> _wordByEn = () {
  final map = <String, Word>{};
  for (final g in groups) {
    for (final w in g.words) {
      if (isDe) {
        map.putIfAbsent(_bareDe(w.en), () => w);
        final pl = w.plural;
        if (pl != null && pl != '-') map.putIfAbsent(_bareDe(pl), () => w);
      } else if (isIt) {
        map.putIfAbsent(_bareIt(w.en), () => w);
      } else if (isEs) {
        map.putIfAbsent(_bareEs(w.en), () => w);
      } else {
        map.putIfAbsent(w.en.toLowerCase(), () => w);
      }
    }
  }
  return map;
}();

/// Переклад слова з тексту або null, якщо його ніде нема.
ReadEntry? lookupWord(String raw) {
  final key = normalizeWord(raw);
  if (key.isEmpty) return null;
  for (final v in wordVariants(key)) {
    final form = v == key ? null : key;
    final g = _glossByWord[v];
    if (g != null) {
      return ReadEntry(
        word: g.en,
        ipa: g.ipa,
        uk: g.uk,
        asset: glossAsset(g.key),
        form: form,
      );
    }
    final w = _wordByEn[v];
    if (w != null) {
      return ReadEntry(
        word: w.en,
        ipa: w.ipa,
        uk: w.uk,
        asset: 'assets/audio/w_${w.id}.ogg',
        form: form,
        wordId: w.id,
      );
    }
  }
  return null;
}

/// Звідки грати речення тексту.
String readLineAsset(String lineId) => 'assets/audio/r_$lineId.ogg';

/// Словничок читання: службові й часті слова, яких нема серед слів
/// застосунку, з британською транскрипцією. Переклад дано так, як слово
/// вжито в текстах.
const _enReadingGlossary = <Gloss>[
  Gloss('a', '/ə/', 'неозначений артикль: один, якийсь (не перекладається)'),
  Gloss('about', '/əˈbaʊt/', 'про'),
  Gloss('actually', '/ˈæktʃuəli/', 'насправді'),
  Gloss('add', '/æd/', 'додавати'),
  Gloss('advance', '/ədˈvɑːns/', 'in advance = заздалегідь'),
  Gloss('advice', '/ədˈvaɪs/', 'порада, поради'),
  Gloss('after', '/ˈɑːftə/', 'після'),
  Gloss('again', '/əˈɡen/', 'знову; try again = спробувати ще раз'),
  Gloss('AI', '/ˌeɪ ˈaɪ/', 'ШІ, штучний інтелект'),
  Gloss('am', '/æm/', 'є (I am = я є, я)'),
  Gloss('amount', '/əˈmaʊnt/', 'кількість, обсяг'),
  Gloss('an', '/ən/', 'неозначений артикль перед голосним звуком'),
  Gloss('and', '/ænd/', 'і, та'),
  Gloss('Android', '/ˈændrɔɪd/', 'Android, система для телефонів'),
  Gloss('Anna', '/ˈænə/', 'Анна (ім’я)'),
  Gloss('any', '/ˈeni/', 'будь-який; under any = за жодних'),
  Gloss(
    'API',
    '/ˌeɪ piː ˈaɪ/',
    'API, інтерфейс, через який програми спілкуються',
  ),
  Gloss('application', '/ˌæplɪˈkeɪʃn/', 'застосунок, програма'),
  Gloss('approach', '/əˈprəʊtʃ/', 'підхід'),
  Gloss('are', '/ɑː/', 'є (ми, ви, вони); you are = ти є, ти'),
  Gloss('as', '/æz/', 'як; twice as fast = удвічі швидше'),
  Gloss('ask', '/ɑːsk/', 'питати; просити'),
  Gloss('assist', '/əˈsɪst/', 'допомагати'),
  Gloss('at', '/æt/', 'в, на, о; at least = щонайменше; at a time = за раз'),
  Gloss('attempt', '/əˈtempt/', 'спроба'),
  Gloss('author', '/ˈɔːθə/', 'автор'),
  Gloss('automated', '/ˈɔːtəmeɪtɪd/', 'автоматичний'),
  Gloss('backoff', '/ˈbækɒf/', 'відступ: пауза перед новою спробою'),
  Gloss('batch', '/bætʃ/', 'пакет, партія'),
  Gloss('be', '/biː/', 'бути'),
  Gloss('before', '/bɪˈfɔː/', 'перед, перш ніж'),
  Gloss('beginner', '/bɪˈɡɪnə/', 'початківець'),
  Gloss('below', '/bɪˈləʊ/', 'нижче'),
  Gloss('button', '/ˈbʌtn/', 'кнопка'),
  Gloss(
    'by',
    '/baɪ/',
    'ким (by a developer = розробником); line by line = рядок за рядком',
  ),
  Gloss(
    'call',
    '/kɔːl/',
    'називати (called = який називають); звернення до API',
  ),
  Gloss('can', '/kæn/', 'могти, вміти'),
  Gloss('cannot', '/ˈkænɒt/', 'не може, не можемо'),
  Gloss('change', '/tʃeɪndʒ/', 'зміна; змінювати(ся)'),
  Gloss('chat', '/tʃæt/', 'чат, переписка'),
  Gloss('choose', '/tʃuːz/', 'вибирати'),
  Gloss('circumstance', '/ˈsɜːkəmstəns/', 'обставина'),
  Gloss('city', '/ˈsɪti/', 'місто'),
  Gloss('clear', '/klɪə/', 'зрозумілий, чіткий'),
  Gloss('closed', '/kləʊzd/', 'закрив(ся); закритий'),
  Gloss('collect', '/kəˈlekt/', 'збирати'),
  Gloss('connect', '/kəˈnekt/', 'підключати(ся)'),
  Gloss('connection', '/kəˈnekʃn/', 'підключення, з’єднання'),
  Gloss('contain', '/kənˈteɪn/', 'містити'),
  Gloss('continue', '/kənˈtɪnjuː/', 'продовжувати'),
  Gloss('copy', '/ˈkɒpi/', 'копія; копіювати'),
  Gloss('correctness', '/kəˈrektnəs/', 'правильність'),
  Gloss('create', '/kriˈeɪt/', 'створювати'),
  Gloss('criticise', '/ˈkrɪtɪsaɪz/', 'критикувати'),
  Gloss('decision', '/dɪˈsɪʒn/', 'рішення'),
  Gloss('depend', '/dɪˈpend/', 'залежати'),
  Gloss('description', '/dɪˈskrɪpʃn/', 'опис'),
  Gloss('design', '/dɪˈzaɪn/', 'проєктувати; designed for = створений для'),
  Gloss('detail', '/ˈdiːteɪl/', 'деталь'),
  Gloss('developer', '/dɪˈveləpə/', 'розробник'),
  Gloss('device', '/dɪˈvaɪs/', 'пристрій'),
  Gloss('did', '/dɪd/', 'зробив; допоміжне слово минулого часу (did not = не)'),
  Gloss('differ', '/ˈdɪfə/', 'відрізнятися'),
  Gloss('disagree', '/ˌdɪsəˈɡriː/', 'не погоджуватися'),
  Gloss('do', '/duː/', 'робити; допоміжне слово в питаннях і запереченнях'),
  Gloss('document', '/ˈdɒkjumənt/', 'документ'),
  Gloss('does', '/dʌz/', 'робить; допоміжне слово (does not = не)'),
  Gloss('drafting', '/ˈdrɑːftɪŋ/', 'складання чернетки'),
  Gloss('each', '/iːtʃ/', 'кожен'),
  Gloss('encourage', '/ɪnˈkʌrɪdʒ/', 'заохочувати'),
  Gloss('end', '/end/', 'кінець'),
  Gloss('English', '/ˈɪŋɡlɪʃ/', 'англійська мова; in English = англійською'),
  Gloss('enough', '/ɪˈnʌf/', 'достатньо, досить'),
  Gloss('enter', '/ˈentə/', 'вводити'),
  Gloss(
    'environment',
    '/ɪnˈvaɪrənmənt/',
    'середовище; environment variable = змінна середовища',
  ),
  Gloss('erase', '/ɪˈreɪz/', 'стирати'),
  Gloss('event', '/ɪˈvent/', 'подія'),
  Gloss('every', '/ˈevri/', 'кожен'),
  Gloss('everyone', '/ˈevriwʌn/', 'усі, кожен'),
  Gloss('exceed', '/ɪkˈsiːd/', 'перевищувати'),
  Gloss('existing', '/ɪɡˈzɪstɪŋ/', 'наявний, той, що вже є'),
  Gloss('expert', '/ˈekspɜːt/', 'фахівець, експерт'),
  Gloss(
    'exponential',
    '/ˌekspəˈnenʃl/',
    'експоненційний: що росте щоразу швидше',
  ),
  Gloss('fail', '/feɪl/', 'не вдатися; failed = невдалий'),
  Gloss('few', '/fjuː/', 'мало; a few = кілька'),
  Gloss('financial', '/faɪˈnænʃl/', 'фінансовий'),
  Gloss('find', '/faɪnd/', 'знаходити; found = знайдений'),
  Gloss('focus', '/ˈfəʊkəs/', 'зосереджуватися'),
  Gloss('follow', '/ˈfɒləʊ/', 'слідувати, виконувати (кроки)'),
  Gloss('for', '/fɔː/', 'для; протягом (for one hour = одну годину)'),
  Gloss('free', '/friː/', 'безкоштовний; вільний'),
  Gloss('from', '/frɒm/', 'з, від'),
  Gloss('genuinely', '/ˈdʒenjuɪnli/', 'справді, по-справжньому'),
  Gloss('GitHub', '/ˈɡɪthʌb/', 'GitHub, сайт для коду і проєктів'),
  Gloss('got', '/ɡɒt/', 'отримав, отримали (від get)'),
  Gloss('greeting', '/ˈɡriːtɪŋ/', 'привітання'),
  Gloss('happen', '/ˈhæpən/', 'ставатися'),
  Gloss('hard', '/hɑːd/', 'важкий; harder = важчий'),
  Gloss('harmful', '/ˈhɑːmfl/', 'шкідливий'),
  Gloss('has', '/hæz/', 'має; has stolen = вкрав (доконаний час)'),
  Gloss('have', '/hæv/', 'мати'),
  Gloss('header', '/ˈhedə/', 'заголовок (службові дані у відповіді)'),
  Gloss('helper', '/ˈhelpə/', 'помічник'),
  Gloss('here', '/hɪə/', 'тут'),
  Gloss('hi', '/haɪ/', 'привіт'),
  Gloss('high', '/haɪ/', 'високий; higher = вищий'),
  Gloss('hope', '/həʊp/', 'сподіватися'),
  Gloss('huge', '/hjuːdʒ/', 'величезний'),
  Gloss('I', '/aɪ/', 'я'),
  Gloss('idea', '/aɪˈdɪə/', 'ідея'),
  Gloss('ignore', '/ɪɡˈnɔː/', 'ігнорувати, не зважати'),
  Gloss('immediately', '/ɪˈmiːdiətli/', 'одразу, негайно'),
  Gloss('in', '/ɪn/', 'в, у'),
  Gloss('inaccurate', '/ɪnˈækjərət/', 'неточний'),
  Gloss('include', '/ɪnˈkluːd/', 'містити, включати, вказувати'),
  Gloss('increase', '/ˈɪŋkriːs/', 'збільшення'),
  Gloss('information', '/ˌɪnfəˈmeɪʃn/', 'інформація'),
  Gloss('installation', '/ˌɪnstəˈleɪʃn/', 'встановлення'),
  Gloss('installer', '/ɪnˈstɔːlə/', 'інсталятор, файл для встановлення'),
  Gloss('intended', '/ɪnˈtendɪd/', 'призначений'),
  Gloss('invent', '/ɪnˈvent/', 'вигадувати; винаходити'),
  Gloss('is', '/ɪz/', 'є (він, вона, воно)'),
  Gloss('it', '/ɪt/', 'воно, він, вона (про річ); його'),
  Gloss('its', '/ɪts/', 'його, її, свій (про річ)'),
  Gloss('just', '/dʒʌst/', 'лише, просто'),
  Gloss('keep', '/kiːp/', 'тримати, зберігати; keep small = роби невеликими'),
  Gloss('know', '/nəʊ/', 'знати; known = відомий'),
  Gloss('large', '/lɑːdʒ/', 'великий'),
  Gloss('last', '/lɑːst/', 'останній'),
  Gloss('least', '/liːst/', 'at least = щонайменше'),
  Gloss('legal', '/ˈliːɡl/', 'юридичний'),
  Gloss('letter', '/ˈletə/', 'літера; лист'),
  Gloss('like', '/laɪk/', 'як (like a password = як пароль); подобатися'),
  Gloss('limitation', '/ˌlɪmɪˈteɪʃn/', 'обмеження'),
  Gloss('line', '/laɪn/', 'рядок'),
  Gloss('list', '/lɪst/', 'список; listed = перелічений'),
  Gloss('little', '/ˈlɪtl/', 'маленький; a little = трохи'),
  Gloss('load', '/ləʊd/', 'завантажувати'),
  Gloss('lot', '/lɒt/', 'a lot of = багато'),
  Gloss('main', '/meɪn/', 'головний'),
  Gloss('make', '/meɪk/', 'робити, створювати; make sure = переконатися'),
  Gloss('many', '/ˈmeni/', 'багато; how many = скільки'),
  Gloss('may', '/meɪ/', 'може (можливо)'),
  Gloss('me', '/miː/', 'мене, мені'),
  Gloss('medical', '/ˈmedɪkl/', 'медичний'),
  Gloss('minute', '/ˈmɪnɪt/', 'хвилина'),
  Gloss('much', '/mʌtʃ/', 'багато; much faster = набагато швидше'),
  Gloss('necessary', '/ˈnesəsəri/', 'необхідний'),
  Gloss('not', '/nɒt/', 'не'),
  Gloss('nothing', '/ˈnʌθɪŋ/', 'ніщо, нічого'),
  Gloss('notify', '/ˈnəʊtɪfaɪ/', 'повідомляти'),
  Gloss(
    'of',
    '/ɒv/',
    'родовий відмінок: name of your city = назва твого міста',
  ),
  Gloss('official', '/əˈfɪʃl/', 'офіційний'),
  Gloss('on', '/ɒn/', 'на; turn on = увімкнути'),
  Gloss('once', '/wʌns/', 'щойно, після того як; один раз'),
  Gloss('only', '/ˈəʊnli/', 'лише, тільки'),
  Gloss('oops', '/uːps/', 'ой'),
  Gloss('or', '/ɔː/', 'або'),
  Gloss('other', '/ˈʌðə/', 'інший'),
  Gloss('our', '/ˈaʊə/', 'наш'),
  Gloss('overload', '/ˌəʊvəˈləʊd/', 'перевантажувати'),
  Gloss('own', '/əʊn/', 'власний'),
  Gloss('page', '/peɪdʒ/', 'сторінка'),
  Gloss('party', '/ˈpɑːti/', 'сторона, особа (third parties = треті особи)'),
  Gloss('pass', '/pɑːs/', 'пройти (тест)'),
  Gloss('people', '/ˈpiːpl/', 'люди'),
  Gloss('per', '/pɜː/', 'за, на (per minute = за хвилину)'),
  Gloss('permanently', '/ˈpɜːmənəntli/', 'назавжди, остаточно'),
  Gloss('personal', '/ˈpɜːsənl/', 'особистий, персональний'),
  Gloss('plan', '/plæn/', 'тариф, план'),
  Gloss('popular', '/ˈpɒpjələ/', 'популярний'),
  Gloss('possible', '/ˈpɒsəbl/', 'можливий'),
  Gloss('predict', '/prɪˈdɪkt/', 'передбачати'),
  Gloss('prevent', '/prɪˈvent/', 'запобігати, не давати'),
  Gloss('print', '/prɪnt/', 'друкувати; виводити на екран'),
  Gloss('problem', '/ˈprɒbləm/', 'проблема'),
  Gloss('process', '/ˈprəʊses/', 'обробляти'),
  Gloss('programming', '/ˈprəʊɡræmɪŋ/', 'програмування'),
  Gloss('project', '/ˈprɒdʒekt/', 'проєкт'),
  Gloss('provide', '/prəˈvaɪd/', 'надавати'),
  Gloss('publicly', '/ˈpʌblɪkli/', 'публічно, відкрито'),
  Gloss('pull', '/pʊl/', 'тягнути; pull request = запит на злиття змін у коді'),
  Gloss('put', '/pʊt/', 'класти, вставляти'),
  Gloss('Python', '/ˈpaɪθən/', 'Python, мова програмування'),
  Gloss('range', '/reɪndʒ/', 'діапазон; a wide range = широкий набір'),
  Gloss('rather', '/ˈrɑːðə/', 'rather than = замість того щоб'),
  Gloss('readability', '/ˌriːdəˈbɪləti/', 'читабельність'),
  Gloss('real', '/rɪəl/', 'справжній, реальний'),
  Gloss('really', '/ˈrɪəli/', 'справді, насправді'),
  Gloss('recording', '/rɪˈkɔːdɪŋ/', 'запис'),
  Gloss('reduce', '/rɪˈdjuːs/', 'зменшувати'),
  Gloss('reflect', '/rɪˈflekt/', 'відбивати, відображати'),
  Gloss('reject', '/rɪˈdʒekt/', 'відхиляти'),
  Gloss('rely', '/rɪˈlaɪ/', 'rely on = покладатися на'),
  Gloss('remove', '/rɪˈmuːv/', 'прибирати, видаляти'),
  Gloss('reset', '/ˌriːˈset/', 'скидати (пароль, налаштування)'),
  Gloss('respectful', '/rɪˈspektfl/', 'шанобливий, ввічливий'),
  Gloss('responsible', '/rɪˈspɒnsəbl/', 'відповідальний'),
  Gloss('rest', '/rest/', 'відпочивати'),
  Gloss('retry', '/ˌriːˈtraɪ/', 'пробувати знову'),
  Gloss('return', '/rɪˈtɜːn/', 'повертати'),
  Gloss(
    'right',
    '/raɪt/',
    'right now = прямо зараз; право (the right to = право на)',
  ),
  Gloss('run', '/rʌn/', 'запускати (програму)'),
  Gloss('safe', '/seɪf/', 'безпечний, у безпеці; safer = безпечніший'),
  Gloss('sent', '/sent/', 'надісланий (від send)'),
  Gloss('service', '/ˈsɜːvɪs/', 'сервіс, служба'),
  Gloss('shown', '/ʃəʊn/', 'показаний (від show)'),
  Gloss('sign', '/saɪn/', 'sign in = увійти в акаунт'),
  Gloss('simple', '/ˈsɪmpl/', 'простий'),
  Gloss('slow', '/sləʊ/', 'повільний'),
  Gloss('so', '/səʊ/', 'тож, тому; so that = щоб'),
  Gloss('someone', '/ˈsʌmwʌn/', 'хтось'),
  Gloss('something', '/ˈsʌmθɪŋ/', 'щось'),
  Gloss('space', '/speɪs/', 'місце; простір'),
  Gloss('stable', '/ˈsteɪbl/', 'стабільний'),
  Gloss('stolen', '/ˈstəʊlən/', 'вкрадений (від steal)'),
  Gloss('store', '/stɔː/', 'зберігати'),
  Gloss('suggestion', '/səˈdʒestʃən/', 'пропозиція'),
  Gloss('suited', '/ˈsuːtɪd/', 'який підходить'),
  Gloss('sure', '/ʃɔː/', 'впевнений; make sure = переконатися'),
  Gloss('system', '/ˈsɪstəm/', 'система'),
  Gloss('tap', '/tæp/', 'торкнутися (екрана)'),
  Gloss('tell', '/tel/', 'казати, розповідати'),
  Gloss('text', '/tekst/', 'текст'),
  Gloss('thank', '/θæŋk/', 'дякувати; thank you = дякую'),
  Gloss('that', '/ðæt/', 'що, який; той'),
  Gloss('the', '/ðə/', 'означений артикль: той самий (не перекладається)'),
  Gloss('their', '/ðeə/', 'їхній'),
  Gloss('theme', '/θiːm/', 'тема (оформлення)'),
  Gloss('then', '/ðen/', 'потім, тоді'),
  Gloss('they', '/ðeɪ/', 'вони'),
  Gloss('third', '/θɜːd/', 'третій; third parties = треті особи'),
  Gloss('this', '/ðɪs/', 'цей, ця, це'),
  Gloss('thoroughly', '/ˈθʌrəli/', 'ретельно'),
  Gloss('tick', '/tɪk/', 'галочка'),
  Gloss('time', '/taɪm/', 'час; at a time = за раз'),
  Gloss('to', '/tuː/', 'до, в; частка перед дієсловом (to read = читати)'),
  Gloss('too', '/tuː/', 'занадто; теж'),
  Gloss('total', '/ˈtəʊtl/', 'загальний'),
  Gloss('train', '/treɪn/', 'навчати (trained = навчений)'),
  Gloss('treat', '/triːt/', 'ставитися, поводитися'),
  Gloss('try', '/traɪ/', 'пробувати; try again = спробувати ще раз'),
  Gloss('turn', '/tɜːn/', 'turn on = увімкнути'),
  Gloss(
    'under',
    '/ˈʌndə/',
    'під; under any circumstances = за жодних обставин',
  ),
  Gloss('us', '/ʌs/', 'нас, нам'),
  Gloss('use', '/juːz/', 'користуватися, використовувати'),
  Gloss('useful', '/ˈjuːsfl/', 'корисний'),
  Gloss('very', '/ˈveri/', 'дуже'),
  Gloss('volunteer', '/ˌvɒlənˈtɪə/', 'волонтер'),
  Gloss('way', '/weɪ/', 'спосіб; the way = так, як'),
  Gloss('we', '/wiː/', 'ми'),
  Gloss('weather', '/ˈweðə/', 'погода'),
  Gloss('Wi-Fi', '/ˈwaɪ faɪ/', 'Wi-Fi, бездротовий інтернет'),
  Gloss('wide', '/waɪd/', 'широкий'),
  Gloss(
    'will',
    '/wɪl/',
    'допоміжне слово майбутнього часу (will reject = відхилить)',
  ),
  Gloss('with', '/wɪð/', 'з'),
  Gloss('within', '/wɪˈðɪn/', 'протягом, у межах'),
  Gloss('without', '/wɪˈðaʊt/', 'без'),
  Gloss('wrong', '/rɒŋ/', 'неправильний; went wrong = пішло не так'),
  Gloss('you', '/juː/', 'ти, ви; тебе, тобі'),
  Gloss('your', '/jɔː/', 'твій, ваш, свій'),
];
