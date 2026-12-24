/// Тренажер звуків: мінімальні пари, слова, що різняться одним звуком
/// (ship — sheep). Спершу вчимося чути різницю, потім вимовляти її так,
/// щоб розпізнавач почув саме те слово, а не його пару.
///
/// Озвучка: assets/audio/m_<слово>.ogg (make_audio.py читає MinPair звідси).
library;

import 'de/de_sounds.dart';
import 'edition.dart';
import 'es/es_sounds.dart';
import 'it/it_sounds.dart';

/// Пара слів: [a] має перший звук контрасту, [b] другий.
class MinPair {
  const MinPair(this.a, this.aUk, this.b, this.bUk);

  final String a;
  final String aUk;
  final String b;
  final String bUk;
}

/// Один звук контрасту і як його вимовити.
class SoundSide {
  const SoundSide(this.ipa, this.name, this.how);

  /// Транскрипція, наприклад «iː».
  final String ipa;

  /// Коротка назва: «довге і».
  final String name;

  /// Як вимовити, простими словами.
  final String how;
}

class SoundContrast {
  const SoundContrast({
    required this.id,
    required this.title,
    required this.a,
    required this.b,
    required this.tip,
    required this.pairs,
  });

  final String id;
  final String title;
  final SoundSide a;
  final SoundSide b;

  /// Чому українцям це важко і на що звернути увагу.
  final String tip;
  final List<MinPair> pairs;
}

/// Звідки грати слово пари.
String minPairAsset(String word) =>
    'assets/audio/m_${isEnglish ? word.toLowerCase() : accentKey(word)}.ogg';

/// Звуки тренажера поточного видання (у Vymova FR тренажера ще нема).
List<SoundContrast> get soundContrasts => isDe
    ? deSoundContrasts
    : isEs
    ? esSoundContrasts
    : isIt
    ? itSoundContrasts
    : isFr
    ? const []
    : _enSoundContrasts;

const _enSoundContrasts = <SoundContrast>[
  SoundContrast(
    id: 'i_long',
    title: 'Довге [iː] і коротке [ɪ]',
    a: SoundSide(
      'ɪ',
      'коротке і',
      'Коротко і розслаблено, губи майже не розтягуються. '
          'Звук між українськими «і» та «и».',
    ),
    b: SoundSide(
      'iː',
      'довге і',
      'Довго й напружено, губи розтягнуті, як в усмішці: «ііі».',
    ),
    tip:
        'В українській «і» завжди однакове, а в англійській від довжини '
        'залежить слово: ship (корабель) і sheep (вівця).',
    pairs: [
      MinPair('ship', 'корабель', 'sheep', 'вівця'),
      MinPair('bit', 'шматочок', 'beat', 'бити'),
      MinPair('fill', 'наповнити', 'feel', 'відчувати'),
      MinPair('hit', 'вдарити', 'heat', 'спека'),
      MinPair('sit', 'сидіти', 'seat', 'місце'),
      MinPair('chip', 'чіп', 'cheap', 'дешевий'),
      MinPair('fit', 'підходити', 'feet', 'ступні'),
      MinPair('it', 'воно', 'eat', 'їсти'),
    ],
  ),
  SoundContrast(
    id: 'ae_e',
    title: 'Широке [æ] і [e]',
    a: SoundSide(
      'æ',
      'широке а-е',
      'Рот відкритий широко, щелепа опущена: щось середнє між «а» та «е».',
    ),
    b: SoundSide('e', 'е', 'Як українське «е», рот відкритий небагато.'),
    tip:
        'Якщо [æ] вимовити як «е», bad (поганий) стає bed (ліжко). '
        'Опусти щелепу нижче.',
    pairs: [
      MinPair('bad', 'поганий', 'bed', 'ліжко'),
      MinPair('man', 'чоловік', 'men', 'чоловіки'),
      MinPair('pan', 'сковорідка', 'pen', 'ручка'),
      MinPair('sad', 'сумний', 'said', 'сказав'),
      MinPair('had', 'мав', 'head', 'голова'),
      MinPair('bag', 'сумка', 'beg', 'благати'),
      MinPair('sat', 'сидів', 'set', 'набір'),
      MinPair('land', 'земля', 'lend', 'позичити'),
    ],
  ),
  SoundContrast(
    id: 'ae_uh',
    title: 'Широке [æ] і коротке [ʌ]',
    a: SoundSide(
      'æ',
      'широке а-е',
      'Рот широко, щелепа опущена: між «а» та «е».',
    ),
    b: SoundSide(
      'ʌ',
      'коротке а',
      'Коротке «а», рот відкритий небагато, губи розслаблені.',
    ),
    tip:
        'Обидва звуки схожі на наше «а», але cat (кіт) і cut (різати) '
        'різні слова. [æ] ширше і ближче до «е».',
    pairs: [
      MinPair('cat', 'кіт', 'cut', 'різати'),
      MinPair('hat', 'капелюх', 'hut', 'хатина'),
      MinPair('cap', 'кепка', 'cup', 'чашка'),
      MinPair('bag', 'сумка', 'bug', 'жук, баг'),
      MinPair('ran', 'біг', 'run', 'бігти'),
      MinPair('match', 'матч, сірник', 'much', 'багато'),
      MinPair('fan', 'вентилятор, фанат', 'fun', 'веселощі'),
      MinPair('bat', 'кажан', 'but', 'але'),
    ],
  ),
  SoundContrast(
    id: 'o_ou',
    title: 'Коротке [ɒ] і [əʊ]',
    a: SoundSide(
      'ɒ',
      'коротке о',
      'Коротке відкрите «о», губи трохи округлені.',
    ),
    b: SoundSide(
      'əʊ',
      'о-у',
      'Ковзання від нейтрального «е» до «у»: «еу». Не чисте «о»!',
    ),
    tip:
        'Ми кажемо «о» в обох словах, а британці в note, go, home '
        'кажуть «еу». Інакше note (нотатка) звучить як not (не).',
    pairs: [
      MinPair('not', 'не', 'note', 'нотатка'),
      MinPair('got', 'отримав', 'goat', 'коза'),
      MinPair('cost', 'вартість', 'coast', 'узбережжя'),
      MinPair('rob', 'грабувати', 'robe', 'халат'),
      MinPair('hop', 'стрибати', 'hope', 'надія'),
      MinPair('cot', 'дитяче ліжко', 'coat', 'пальто'),
      MinPair('sock', 'шкарпетка', 'soak', 'замочити'),
    ],
  ),
  SoundContrast(
    id: 'er_or',
    title: '[ɜː] і [ɔː]',
    a: SoundSide(
      'ɜː',
      'довге ьо',
      'Губи розслаблені й не округлені, язик посередині: довге «ьо» без «о».',
    ),
    b: SoundSide(
      'ɔː',
      'довге о',
      'Довге «о», губи округлені й витягнуті вперед.',
    ),
    tip:
        'Work (працювати) і walk (ходити) плутають найчастіше. '
        'У work губи НЕ округлюй.',
    pairs: [
      MinPair('work', 'працювати', 'walk', 'ходити'),
      MinPair('bird', 'птах', 'board', 'дошка'),
      MinPair('shirt', 'сорочка', 'short', 'короткий'),
      MinPair('burn', 'горіти', 'born', 'народжений'),
      MinPair('firm', 'фірма', 'form', 'форма'),
      MinPair('word', 'слово', 'ward', 'палата'),
    ],
  ),
  SoundContrast(
    id: 'w_v',
    title: '[w] і [v]',
    a: SoundSide(
      'w',
      'губне у',
      'Губи округлені трубочкою, як для «у», зуби губ НЕ торкаються.',
    ),
    b: SoundSide('v', 'в', 'Верхні зуби торкаються нижньої губи, як у «в».'),
    tip:
        'Українське «в» часто звучить як [w], тож west і vest зливаються. '
        'Для [w] почни з «у»: «у-ест».',
    pairs: [
      MinPair('west', 'захід', 'vest', 'жилет'),
      MinPair('wine', 'вино', 'vine', 'виноградна лоза'),
      MinPair('wet', 'мокрий', 'vet', 'ветеринар'),
      MinPair('worse', 'гірше', 'verse', 'вірш'),
      MinPair('wheel', 'колесо', 'veal', 'телятина'),
      MinPair('went', 'пішов', 'vent', 'вентиляція'),
    ],
  ),
  SoundContrast(
    id: 'th_s',
    title: '[θ] і [s]',
    a: SoundSide(
      'θ',
      'th глухий',
      'Кінчик язика між зубами, видихни повітря: глухе «с» через язик.',
    ),
    b: SoundSide('s', 'с', 'Звичайне «с», язик за зубами.'),
    tip:
        'Без язика між зубами think (думати) стає sink (раковина). '
        'Перевір у дзеркалі: кінчик язика видно.',
    pairs: [
      MinPair('think', 'думати', 'sink', 'раковина'),
      MinPair('thick', 'товстий', 'sick', 'хворий'),
      MinPair('thing', 'річ', 'sing', 'співати'),
      MinPair('mouth', 'рот', 'mouse', 'миша'),
      MinPair('path', 'стежка', 'pass', 'пройти'),
      MinPair('thank', 'дякувати', 'sank', 'потонув'),
      MinPair('faith', 'віра', 'face', 'обличчя'),
    ],
  ),
  SoundContrast(
    id: 'th_f',
    title: '[θ] і [f]',
    a: SoundSide('θ', 'th глухий', 'Кінчик язика між зубами, видих.'),
    b: SoundSide('f', 'ф', 'Верхні зуби на нижній губі, як «ф».'),
    tip: 'Three (три) і free (вільний): у three працює язик, а не губа.',
    pairs: [
      MinPair('three', 'три', 'free', 'вільний'),
      MinPair('thin', 'тонкий', 'fin', 'плавець'),
      MinPair('thought', 'думка', 'fought', 'бився'),
      MinPair('death', 'смерть', 'deaf', 'глухий'),
      MinPair('thirst', 'спрага', 'first', 'перший'),
    ],
  ),
  SoundContrast(
    id: 'dh_d',
    title: '[ð] і [d]',
    a: SoundSide(
      'ð',
      'th дзвінкий',
      'Кінчик язика між зубами і голос: дзвінке «з» через язик.',
    ),
    b: SoundSide(
      'd',
      'д',
      'Язик за зубами, як «д», тільки трохи вище, на горбиках за зубами.',
    ),
    tip:
        'They (вони) замість day (день): дрібниця, яку чути в кожному '
        'реченні (the, this, that). Язик між зубами!',
    pairs: [
      MinPair('they', 'вони', 'day', 'день'),
      MinPair('then', 'тоді', 'den', 'лігво'),
      MinPair('though', 'хоча', 'dough', 'тісто'),
      MinPair('there', 'там', 'dare', 'наважитися'),
      MinPair('those', 'ті', 'doze', 'дрімати'),
      MinPair('worthy', 'гідний', 'wordy', 'багатослівний'),
    ],
  ),
  SoundContrast(
    id: 'ng_n',
    title: '[ŋ] і [n]',
    a: SoundSide('n', 'н', 'Звичайне «н», кінчик язика за зубами.'),
    b: SoundSide(
      'ŋ',
      'носове нг',
      'Задня частина язика притиснута до неба, звук іде в ніс. '
          '«г» в кінці НЕ вимовляй.',
    ),
    tip: 'В -ing немає окремого «г»: sing, а не «сінг». Але й не sin (гріх).',
    pairs: [
      MinPair('sin', 'гріх', 'sing', 'співати'),
      MinPair('thin', 'тонкий', 'thing', 'річ'),
      MinPair('ran', 'біг', 'rang', 'дзвонив'),
      MinPair('ban', 'заборона', 'bang', 'гуркіт'),
      MinPair('win', 'вигравати', 'wing', 'крило'),
      MinPair('kin', 'рідня', 'king', 'король'),
      MinPair('sun', 'сонце', 'sung', 'проспіваний'),
    ],
  ),
  SoundContrast(
    id: 'final_voice',
    title: 'Дзвінкий і глухий у кінці',
    a: SoundSide(
      'b d g z v',
      'дзвінкий',
      'Голос до самого кінця слова, а голосний перед ним трохи довший.',
    ),
    b: SoundSide(
      'p t k s f',
      'глухий',
      'Без голосу, а голосний перед ним коротший.',
    ),
    tip:
        'Якщо оглушити кінець, bag (сумка) стає back (спина), '
        'eyes (очі) стає ice (лід). Тягни голосний перед дзвінким.',
    pairs: [
      MinPair('bag', 'сумка', 'back', 'спина'),
      MinPair('dog', 'собака', 'dock', 'причал'),
      MinPair('eyes', 'очі', 'ice', 'лід'),
      MinPair('card', 'картка', 'cart', 'візок'),
      MinPair('prize', 'приз', 'price', 'ціна'),
      MinPair('leave', 'залишати', 'leaf', 'листок'),
      MinPair('bed', 'ліжко', 'bet', 'парі'),
    ],
  ),
  SoundContrast(
    id: 'ei_e',
    title: '[eɪ] і [e]',
    a: SoundSide('eɪ', 'ей', 'Ковзання від «е» до «й»: «ей».'),
    b: SoundSide('e', 'е', 'Коротке чисте «е» без «й».'),
    tip: 'Late (пізно) і let (дозволити): без «й» слово змінюється.',
    pairs: [
      MinPair('late', 'пізно', 'let', 'дозволити'),
      MinPair('wait', 'чекати', 'wet', 'мокрий'),
      MinPair('pain', 'біль', 'pen', 'ручка'),
      MinPair('sale', 'розпродаж', 'sell', 'продавати'),
      MinPair('taste', 'смак', 'test', 'тест'),
      MinPair('gate', 'ворота', 'get', 'отримати'),
    ],
  ),
];

/// Усі слова тренажера без повторів.
Set<String> get minPairWords => {
  for (final c in soundContrasts)
    for (final p in c.pairs) ...[p.a, p.b],
};

/// Транскрипція слів тренажера поточного видання (без косих рисок).
Map<String, String> get minPairIpa => isDe
    ? deMinPairIpa
    : isEs
    ? esMinPairIpa
    : isIt
    ? itMinPairIpa
    : isFr
    ? const {}
    : _enMinPairIpa;

/// Британська транскрипція слів тренажера (без косих рисок).
const _enMinPairIpa = <String, String>{
  'ship': 'ʃɪp',
  'sheep': 'ʃiːp',
  'bit': 'bɪt',
  'beat': 'biːt',
  'fill': 'fɪl',
  'feel': 'fiːl',
  'hit': 'hɪt',
  'heat': 'hiːt',
  'sit': 'sɪt',
  'seat': 'siːt',
  'chip': 'tʃɪp',
  'cheap': 'tʃiːp',
  'fit': 'fɪt',
  'feet': 'fiːt',
  'it': 'ɪt',
  'eat': 'iːt',
  'bad': 'bæd',
  'bed': 'bed',
  'man': 'mæn',
  'men': 'men',
  'pan': 'pæn',
  'pen': 'pen',
  'sad': 'sæd',
  'said': 'sed',
  'had': 'hæd',
  'head': 'hed',
  'bag': 'bæɡ',
  'beg': 'beɡ',
  'sat': 'sæt',
  'set': 'set',
  'land': 'lænd',
  'lend': 'lend',
  'cat': 'kæt',
  'cut': 'kʌt',
  'hat': 'hæt',
  'hut': 'hʌt',
  'cap': 'kæp',
  'cup': 'kʌp',
  'bug': 'bʌɡ',
  'ran': 'ræn',
  'run': 'rʌn',
  'match': 'mætʃ',
  'much': 'mʌtʃ',
  'fan': 'fæn',
  'fun': 'fʌn',
  'bat': 'bæt',
  'but': 'bʌt',
  'not': 'nɒt',
  'note': 'nəʊt',
  'got': 'ɡɒt',
  'goat': 'ɡəʊt',
  'cost': 'kɒst',
  'coast': 'kəʊst',
  'rob': 'rɒb',
  'robe': 'rəʊb',
  'hop': 'hɒp',
  'hope': 'həʊp',
  'cot': 'kɒt',
  'coat': 'kəʊt',
  'sock': 'sɒk',
  'soak': 'səʊk',
  'work': 'wɜːk',
  'walk': 'wɔːk',
  'bird': 'bɜːd',
  'board': 'bɔːd',
  'shirt': 'ʃɜːt',
  'short': 'ʃɔːt',
  'burn': 'bɜːn',
  'born': 'bɔːn',
  'firm': 'fɜːm',
  'form': 'fɔːm',
  'word': 'wɜːd',
  'ward': 'wɔːd',
  'west': 'west',
  'vest': 'vest',
  'wine': 'waɪn',
  'vine': 'vaɪn',
  'wet': 'wet',
  'vet': 'vet',
  'worse': 'wɜːs',
  'verse': 'vɜːs',
  'wheel': 'wiːl',
  'veal': 'viːl',
  'went': 'went',
  'vent': 'vent',
  'think': 'θɪŋk',
  'sink': 'sɪŋk',
  'thick': 'θɪk',
  'sick': 'sɪk',
  'thing': 'θɪŋ',
  'sing': 'sɪŋ',
  'mouth': 'maʊθ',
  'mouse': 'maʊs',
  'path': 'pɑːθ',
  'pass': 'pɑːs',
  'thank': 'θæŋk',
  'sank': 'sæŋk',
  'faith': 'feɪθ',
  'face': 'feɪs',
  'three': 'θriː',
  'free': 'friː',
  'thin': 'θɪn',
  'fin': 'fɪn',
  'thought': 'θɔːt',
  'fought': 'fɔːt',
  'death': 'deθ',
  'deaf': 'def',
  'thirst': 'θɜːst',
  'first': 'fɜːst',
  'they': 'ðeɪ',
  'day': 'deɪ',
  'then': 'ðen',
  'den': 'den',
  'though': 'ðəʊ',
  'dough': 'dəʊ',
  'there': 'ðeə',
  'dare': 'deə',
  'those': 'ðəʊz',
  'doze': 'dəʊz',
  'worthy': 'ˈwɜːði',
  'wordy': 'ˈwɜːdi',
  'sin': 'sɪn',
  'rang': 'ræŋ',
  'ban': 'bæn',
  'bang': 'bæŋ',
  'win': 'wɪn',
  'wing': 'wɪŋ',
  'kin': 'kɪn',
  'king': 'kɪŋ',
  'sun': 'sʌn',
  'sung': 'sʌŋ',
  'back': 'bæk',
  'dog': 'dɒɡ',
  'dock': 'dɒk',
  'eyes': 'aɪz',
  'ice': 'aɪs',
  'card': 'kɑːd',
  'cart': 'kɑːt',
  'prize': 'praɪz',
  'price': 'praɪs',
  'leave': 'liːv',
  'leaf': 'liːf',
  'bet': 'bet',
  'late': 'leɪt',
  'let': 'let',
  'wait': 'weɪt',
  'pain': 'peɪn',
  'sale': 'seɪl',
  'sell': 'sel',
  'taste': 'teɪst',
  'test': 'test',
  'gate': 'ɡeɪt',
  'get': 'ɡet',
};

/// «/ʃɪp/» або порожньо, якщо транскрипції нема.
String minPairTranscription(String word) {
  final t = minPairIpa[word.toLowerCase()];
  return t == null ? '' : '/$t/';
}
