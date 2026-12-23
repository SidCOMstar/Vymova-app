/// Букви англійської абетки та їхні звуки (британська вимова).
/// У Vymova DE — німецька абетка з lib/src/de/de_letters.dart,
/// у Vymova FR — французька з lib/src/fr/fr_letters.dart,
/// у Vymova ES — іспанська з lib/src/es/es_letters.dart,
/// у Vymova IT — італійська з lib/src/it/it_letters.dart.
///
/// Для кожної букви: як вона називається і як читається в словах.
/// Якщо буква читається по-різному, кожен звук іде окремою групою з правилом.
library;

import 'de/de_letters.dart';
import 'edition.dart';
import 'es/es_letters.dart';
import 'fr/fr_letters.dart';
import 'it/it_letters.dart';

class LetterWord {
  const LetterWord(this.en, this.ipa);

  final String en;
  final String ipa;

  /// Вбудований запис Kokoro (генерує tools/kokoro/make_audio.py).
  String get asset =>
      'assets/audio/x_${isEnglish ? en.toLowerCase() : fileKey(en)}.ogg';
}

class LetterSound {
  const LetterSound(this.ipa, this.rule, this.words);

  /// Звук або буквосполучення, наприклад '/æ/' чи 'sh → /ʃ/'.
  final String ipa;

  /// Правило українською: чому буква тут читається саме так.
  final String rule;
  final List<LetterWord> words;
}

class Letter {
  const Letter(this.char, this.name, this.sounds);

  final String char;

  /// Як буква називається в абетці, наприклад /eɪ/.
  final String name;
  final List<LetterSound> sounds;
}

List<Letter> get letters => isDe
    ? deLetters
    : isFr
    ? frLetters
    : isEs
    ? esLetters
    : isIt
    ? itLetters
    : _enLetters;

const _enLetters = <Letter>[
  Letter('A', '/eɪ/', [
    LetterSound(
      '/æ/',
      'Закритий склад: після a стоїть приголосна, і слово на ній закінчується. Рот широко, звук між «а» та «е».',
      [
        LetterWord('cat', '/kæt/'),
        LetterWord('map', '/mæp/'),
        LetterWord('bag', '/bæɡ/'),
        LetterWord('hand', '/hænd/'),
      ],
    ),
    LetterSound(
      '/eɪ/',
      'Відкритий склад: після приголосної йде німа e в кінці слова. Тоді a читається, як називається в абетці.',
      [
        LetterWord('name', '/neɪm/'),
        LetterWord('cake', '/keɪk/'),
        LetterWord('late', '/leɪt/'),
        LetterWord('make', '/meɪk/'),
      ],
    ),
    LetterSound(
      '/ɑː/',
      'ar: r після голосної не вимовляється, а a стає довгим «а-а». Так само в багатьох словах перед ss, st, th.',
      [
        LetterWord('car', '/kɑː/'),
        LetterWord('park', '/pɑːk/'),
        LetterWord('star', '/stɑː/'),
        LetterWord('glass', '/ɡlɑːs/'),
      ],
    ),
    LetterSound(
      '/ɔː/',
      'al, all, aw: довгий звук «о-о» з округленими губами. l перед k не читається.',
      [
        LetterWord('all', '/ɔːl/'),
        LetterWord('ball', '/bɔːl/'),
        LetterWord('talk', '/tɔːk/'),
        LetterWord('walk', '/wɔːk/'),
      ],
    ),
    LetterSound('/ɒ/', 'Після w буква a часто звучить як коротке «о».', [
      LetterWord('was', '/wɒz/'),
      LetterWord('want', '/wɒnt/'),
      LetterWord('what', '/wɒt/'),
      LetterWord('watch', '/wɒtʃ/'),
    ]),
  ]),
  Letter('B', '/biː/', [
    LetterSound('/b/', 'Як українське «б». У кінці слова не оглушуй до «п».', [
      LetterWord('bed', '/bed/'),
      LetterWord('big', '/bɪɡ/'),
      LetterWord('bus', '/bʌs/'),
      LetterWord('baby', '/ˈbeɪbi/'),
    ]),
    LetterSound('німа b', 'mb у кінці слова: b не читається.', [
      LetterWord('lamb', '/læm/'),
      LetterWord('climb', '/klaɪm/'),
      LetterWord('comb', '/kəʊm/'),
    ]),
  ]),
  Letter('C', '/siː/', [
    LetterSound(
      '/k/',
      'Перед a, o, u, перед приголосними і в кінці слова c читається як «к». ck теж «к».',
      [
        LetterWord('cat', '/kæt/'),
        LetterWord('cold', '/kəʊld/'),
        LetterWord('cup', '/kʌp/'),
        LetterWord('black', '/blæk/'),
      ],
    ),
    LetterSound('/s/', 'Перед e, i, y буква c читається як «с».', [
      LetterWord('city', '/ˈsɪti/'),
      LetterWord('face', '/feɪs/'),
      LetterWord('nice', '/naɪs/'),
      LetterWord('pencil', '/ˈpensl/'),
    ]),
    LetterSound('ch → /tʃ/', 'ch читається як «ч».', [
      LetterWord('chair', '/tʃeə/'),
      LetterWord('cheese', '/tʃiːz/'),
      LetterWord('child', '/tʃaɪld/'),
      LetterWord('lunch', '/lʌntʃ/'),
    ]),
  ]),
  Letter('D', '/diː/', [
    LetterSound(
      '/d/',
      'Як «д», але кінчик язика торкається ясен над зубами, а не зубів. У кінці слова не оглушуй до «т».',
      [
        LetterWord('dog', '/dɒɡ/'),
        LetterWord('door', '/dɔː/'),
        LetterWord('red', '/red/'),
        LetterWord('bed', '/bed/'),
      ],
    ),
  ]),
  Letter('E', '/iː/', [
    LetterSound(
      '/e/',
      'Закритий склад: після e стоїть приголосна. Звук як українське «е».',
      [
        LetterWord('bed', '/bed/'),
        LetterWord('red', '/red/'),
        LetterWord('egg', '/eɡ/'),
        LetterWord('pen', '/pen/'),
      ],
    ),
    LetterSound(
      '/iː/',
      'Відкритий склад, а також ee і часто ea: довге «і-і».',
      [
        LetterWord('me', '/miː/'),
        LetterWord('tree', '/triː/'),
        LetterWord('see', '/siː/'),
        LetterWord('tea', '/tiː/'),
      ],
    ),
    LetterSound(
      'німа e',
      'e в кінці слова не читається, але робить попередню голосну «довгою»: читаємо її, як вона називається.',
      [
        LetterWord('name', '/neɪm/'),
        LetterWord('time', '/taɪm/'),
        LetterWord('home', '/həʊm/'),
        LetterWord('cute', '/kjuːt/'),
      ],
    ),
    LetterSound(
      '/ɜː/',
      'er перед приголосною або в кінці наголошеного складу: довгий звук, губи не округлюй, r не вимовляється.',
      [
        LetterWord('her', '/hɜː/'),
        LetterWord('verb', '/vɜːb/'),
        LetterWord('term', '/tɜːm/'),
      ],
    ),
  ]),
  Letter('F', '/ef/', [
    LetterSound('/f/', 'Як «ф»: верхні зуби легко торкаються нижньої губи.', [
      LetterWord('fish', '/fɪʃ/'),
      LetterWord('fast', '/fɑːst/'),
      LetterWord('friend', '/frend/'),
      LetterWord('leaf', '/liːf/'),
    ]),
  ]),
  Letter('G', '/dʒiː/', [
    LetterSound(
      '/ɡ/',
      'Перед a, o, u, перед приголосними і в кінці слова g звучить як «ґ».',
      [
        LetterWord('go', '/ɡəʊ/'),
        LetterWord('big', '/bɪɡ/'),
        LetterWord('green', '/ɡriːn/'),
        LetterWord('dog', '/dɒɡ/'),
      ],
    ),
    LetterSound(
      '/dʒ/',
      'Перед e, i, y буква g часто звучить як «дж». ge в кінці слова теж «дж».',
      [
        LetterWord('page', '/peɪdʒ/'),
        LetterWord('orange', '/ˈɒrɪndʒ/'),
        LetterWord('giant', '/ˈdʒaɪənt/'),
      ],
    ),
    LetterSound('німа gh', 'igh: gh не читається, а i звучить як /aɪ/.', [
      LetterWord('night', '/naɪt/'),
      LetterWord('light', '/laɪt/'),
      LetterWord('high', '/haɪ/'),
    ]),
  ]),
  Letter('H', '/eɪtʃ/', [
    LetterSound(
      '/h/',
      'Легкий видих, як коли зігріваєш руки. Не «х» з горла.',
      [
        LetterWord('house', '/haʊs/'),
        LetterWord('hot', '/hɒt/'),
        LetterWord('happy', '/ˈhæpi/'),
        LetterWord('hand', '/hænd/'),
      ],
    ),
    LetterSound(
      'німа h',
      'У кількох словах h на початку не читається. Їх треба запам\'ятати.',
      [LetterWord('hour', '/ˈaʊə/'), LetterWord('honest', '/ˈɒnɪst/')],
    ),
  ]),
  Letter('I', '/aɪ/', [
    LetterSound('/ɪ/', 'Закритий склад: коротке «і», трохи ближче до «и».', [
      LetterWord('big', '/bɪɡ/'),
      LetterWord('fish', '/fɪʃ/'),
      LetterWord('milk', '/mɪlk/'),
      LetterWord('sit', '/sɪt/'),
    ]),
    LetterSound(
      '/aɪ/',
      'Відкритий склад (з німою e), а також igh, ind, ild: читаємо, як називається в абетці, «ай».',
      [
        LetterWord('time', '/taɪm/'),
        LetterWord('white', '/waɪt/'),
        LetterWord('kind', '/kaɪnd/'),
        LetterWord('night', '/naɪt/'),
      ],
    ),
    LetterSound(
      '/ɜː/',
      'ir: довгий звук без округлення губ, r не вимовляється.',
      [
        LetterWord('bird', '/bɜːd/'),
        LetterWord('girl', '/ɡɜːl/'),
        LetterWord('first', '/fɜːst/'),
      ],
    ),
  ]),
  Letter('J', '/dʒeɪ/', [
    LetterSound('/dʒ/', 'Завжди «дж», одним злитим звуком.', [
      LetterWord('jam', '/dʒæm/'),
      LetterWord('job', '/dʒɒb/'),
      LetterWord('juice', '/dʒuːs/'),
    ]),
  ]),
  Letter('K', '/keɪ/', [
    LetterSound('/k/', 'Як «к», з легким видихом після нього.', [
      LetterWord('key', '/kiː/'),
      LetterWord('kind', '/kaɪnd/'),
      LetterWord('milk', '/mɪlk/'),
      LetterWord('book', '/bʊk/'),
    ]),
    LetterSound('німа k', 'kn на початку слова: k не читається.', [
      LetterWord('know', '/nəʊ/'),
      LetterWord('knife', '/naɪf/'),
      LetterWord('knee', '/niː/'),
    ]),
  ]),
  Letter('L', '/el/', [
    LetterSound(
      '/l/',
      'Перед голосною «л» світліше, у кінці слова й перед приголосною глибше, темніше.',
      [
        LetterWord('leg', '/leɡ/'),
        LetterWord('look', '/lʊk/'),
        LetterWord('ball', '/bɔːl/'),
        LetterWord('milk', '/mɪlk/'),
      ],
    ),
    LetterSound('німа l', 'alk, alf: l не читається.', [
      LetterWord('walk', '/wɔːk/'),
      LetterWord('talk', '/tɔːk/'),
      LetterWord('half', '/hɑːf/'),
    ]),
  ]),
  Letter('M', '/em/', [
    LetterSound('/m/', 'Як «м».', [
      LetterWord('man', '/mæn/'),
      LetterWord('milk', '/mɪlk/'),
      LetterWord('mother', '/ˈmʌðə/'),
      LetterWord('home', '/həʊm/'),
    ]),
  ]),
  Letter('N', '/en/', [
    LetterSound('/n/', 'Як «н», язик торкається ясен над зубами.', [
      LetterWord('no', '/nəʊ/'),
      LetterWord('sun', '/sʌn/'),
      LetterWord('hand', '/hænd/'),
      LetterWord('ten', '/ten/'),
    ]),
    LetterSound(
      'ng → /ŋ/',
      'ng в кінці слова: один носовий звук, задня частина язика торкається піднебіння. «Ґ» в кінці не вимовляй.',
      [
        LetterWord('sing', '/sɪŋ/'),
        LetterWord('long', '/lɒŋ/'),
        LetterWord('king', '/kɪŋ/'),
      ],
    ),
    LetterSound('nk → /ŋk/', 'nk: той самий носовий /ŋ/, а потім «к».', [
      LetterWord('think', '/θɪŋk/'),
      LetterWord('pink', '/pɪŋk/'),
      LetterWord('drink', '/drɪŋk/'),
    ]),
  ]),
  Letter('O', '/əʊ/', [
    LetterSound('/ɒ/', 'Закритий склад: коротке «о», рот відкритий.', [
      LetterWord('dog', '/dɒɡ/'),
      LetterWord('hot', '/hɒt/'),
      LetterWord('shop', '/ʃɒp/'),
      LetterWord('frog', '/frɒɡ/'),
    ]),
    LetterSound(
      '/əʊ/',
      'Відкритий склад (з німою e), а також oa і old: «оу», починаючи з нейтрального звуку.',
      [
        LetterWord('home', '/həʊm/'),
        LetterWord('go', '/ɡəʊ/'),
        LetterWord('boat', '/bəʊt/'),
        LetterWord('cold', '/kəʊld/'),
      ],
    ),
    LetterSound(
      '/ʌ/',
      'У частині слів, часто перед m, n, v, th: короткий звук між «а» та «о». Ці слова краще запам\'ятати.',
      [
        LetterWord('mother', '/ˈmʌðə/'),
        LetterWord('brother', '/ˈbrʌðə/'),
        LetterWord('love', '/lʌv/'),
        LetterWord('some', '/sʌm/'),
      ],
    ),
    LetterSound('/ɔː/', 'or, oor: довге «о-о», r не вимовляється.', [
      LetterWord('horse', '/hɔːs/'),
      LetterWord('door', '/dɔː/'),
      LetterWord('short', '/ʃɔːt/'),
    ]),
    LetterSound('oo → /uː/', 'oo часто довге «у-у».', [
      LetterWord('school', '/skuːl/'),
      LetterWord('food', '/fuːd/'),
      LetterWord('moon', '/muːn/'),
    ]),
    LetterSound('oo → /ʊ/', 'Перед k, d і в кількох словах oo коротке «у».', [
      LetterWord('book', '/bʊk/'),
      LetterWord('look', '/lʊk/'),
      LetterWord('good', '/ɡʊd/'),
    ]),
    LetterSound('ou, ow → /aʊ/', 'ou і ow часто звучать як «ау».', [
      LetterWord('house', '/haʊs/'),
      LetterWord('now', '/naʊ/'),
      LetterWord('brown', '/braʊn/'),
    ]),
  ]),
  Letter('P', '/piː/', [
    LetterSound(
      '/p/',
      'Як «п», з легким видихом після нього на початку слова.',
      [
        LetterWord('park', '/pɑːk/'),
        LetterWord('pen', '/pen/'),
        LetterWord('apple', '/ˈæpl/'),
        LetterWord('shop', '/ʃɒp/'),
      ],
    ),
    LetterSound('ph → /f/', 'ph читається як «ф».', [
      LetterWord('phone', '/fəʊn/'),
      LetterWord('photo', '/ˈfəʊtəʊ/'),
      LetterWord('elephant', '/ˈelɪfənt/'),
    ]),
  ]),
  Letter('Q', '/kjuː/', [
    LetterSound(
      'qu → /kw/',
      'Q майже завжди йде з u і читається «кв», губи трубочкою на /w/.',
      [
        LetterWord('queen', '/kwiːn/'),
        LetterWord('quick', '/kwɪk/'),
        LetterWord('question', '/ˈkwestʃən/'),
      ],
    ),
  ]),
  Letter('R', '/ɑː/', [
    LetterSound(
      '/r/',
      'Перед голосною: язик не вібрує і не торкається піднебіння, кінчик трохи загнутий назад.',
      [
        LetterWord('red', '/red/'),
        LetterWord('run', '/rʌn/'),
        LetterWord('bread', '/bred/'),
        LetterWord('very', '/ˈveri/'),
      ],
    ),
    LetterSound(
      'німа r',
      'Після голосної (в кінці слова чи перед приголосною) r у британській вимові не читається, лише подовжує голосну.',
      [
        LetterWord('car', '/kɑː/'),
        LetterWord('bird', '/bɜːd/'),
        LetterWord('door', '/dɔː/'),
        LetterWord('her', '/hɜː/'),
      ],
    ),
  ]),
  Letter('S', '/es/', [
    LetterSound(
      '/s/',
      'На початку слова, поруч із глухими приголосними: «с».',
      [
        LetterWord('sun', '/sʌn/'),
        LetterWord('sister', '/ˈsɪstə/'),
        LetterWord('bus', '/bʌs/'),
        LetterWord('street', '/striːt/'),
      ],
    ),
    LetterSound(
      '/z/',
      'Між голосними і в кінці слова після дзвінких звуків s звучить як «з».',
      [
        LetterWord('is', '/ɪz/'),
        LetterWord('rose', '/rəʊz/'),
        LetterWord('dogs', '/dɒɡz/'),
        LetterWord('cheese', '/tʃiːz/'),
      ],
    ),
    LetterSound('sh → /ʃ/', 'sh читається як м\'яке «ш», губи трохи вперед.', [
      LetterWord('shop', '/ʃɒp/'),
      LetterWord('fish', '/fɪʃ/'),
      LetterWord('she', '/ʃiː/'),
    ]),
  ]),
  Letter('T', '/tiː/', [
    LetterSound(
      '/t/',
      'Як «т», але кінчик язика на яснах над зубами, з легким видихом.',
      [
        LetterWord('tea', '/tiː/'),
        LetterWord('table', '/ˈteɪbl/'),
        LetterWord('cat', '/kæt/'),
        LetterWord('ten', '/ten/'),
      ],
    ),
    LetterSound(
      'th → /θ/',
      'Глухий th: кінчик язика між зубами, видихай без голосу. Не «с» і не «ф».',
      [
        LetterWord('think', '/θɪŋk/'),
        LetterWord('three', '/θriː/'),
        LetterWord('bath', '/bɑːθ/'),
      ],
    ),
    LetterSound(
      'th → /ð/',
      'Дзвінкий th: язик так само між зубами, але з голосом. Не «д» і не «з».',
      [
        LetterWord('the', '/ðə/'),
        LetterWord('this', '/ðɪs/'),
        LetterWord('mother', '/ˈmʌðə/'),
        LetterWord('father', '/ˈfɑːðə/'),
      ],
    ),
  ]),
  Letter('U', '/juː/', [
    LetterSound('/ʌ/', 'Закритий склад: короткий звук між «а» та «о».', [
      LetterWord('bus', '/bʌs/'),
      LetterWord('run', '/rʌn/'),
      LetterWord('sun', '/sʌn/'),
      LetterWord('cup', '/kʌp/'),
    ]),
    LetterSound(
      '/juː/',
      'Відкритий склад (з німою e): читаємо, як називається в абетці, «ю-у».',
      [
        LetterWord('cute', '/kjuːt/'),
        LetterWord('music', '/ˈmjuːzɪk/'),
        LetterWord('use', '/juːz/'),
      ],
    ),
    LetterSound(
      '/uː/',
      'Після r, l, j і в ue звук «й» зникає: просто довге «у-у».',
      [
        LetterWord('blue', '/bluː/'),
        LetterWord('rule', '/ruːl/'),
        LetterWord('June', '/dʒuːn/'),
      ],
    ),
    LetterSound('/ʊ/', 'У кількох словах після p, b, f: коротке «у».', [
      LetterWord('put', '/pʊt/'),
      LetterWord('full', '/fʊl/'),
      LetterWord('push', '/pʊʃ/'),
    ]),
    LetterSound(
      '/ɜː/',
      'ur: довгий звук без округлення губ, r не вимовляється.',
      [
        LetterWord('nurse', '/nɜːs/'),
        LetterWord('turn', '/tɜːn/'),
        LetterWord('Thursday', '/ˈθɜːzdeɪ/'),
      ],
    ),
  ]),
  Letter('V', '/viː/', [
    LetterSound(
      '/v/',
      'Верхні зуби на нижній губі, з голосом. Не плутай з w.',
      [
        LetterWord('very', '/ˈveri/'),
        LetterWord('five', '/faɪv/'),
        LetterWord('love', '/lʌv/'),
        LetterWord('drive', '/draɪv/'),
      ],
    ),
  ]),
  Letter('W', '/ˈdʌbljuː/', [
    LetterSound(
      '/w/',
      'Губи трубочкою, як коротке «у», і одразу голосна. Зуби губи не торкаються, це не «в».',
      [
        LetterWord('water', '/ˈwɔːtə/'),
        LetterWord('window', '/ˈwɪndəʊ/'),
        LetterWord('we', '/wiː/'),
      ],
    ),
    LetterSound('wh → /w/', 'wh зазвичай читається як просто /w/.', [
      LetterWord('what', '/wɒt/'),
      LetterWord('white', '/waɪt/'),
      LetterWord('when', '/wen/'),
    ]),
    LetterSound('німа w', 'wr на початку слова: w не читається.', [
      LetterWord('write', '/raɪt/'),
      LetterWord('wrong', '/rɒŋ/'),
    ]),
  ]),
  Letter('X', '/eks/', [
    LetterSound('/ks/', 'Найчастіше «кс».', [
      LetterWord('box', '/bɒks/'),
      LetterWord('six', '/sɪks/'),
      LetterWord('fox', '/fɒks/'),
    ]),
    LetterSound('/ɡz/', 'ex перед наголошеною голосною: «ґз».', [
      LetterWord('exam', '/ɪɡˈzæm/'),
      LetterWord('example', '/ɪɡˈzɑːmpl/'),
    ]),
  ]),
  Letter('Y', '/waɪ/', [
    LetterSound('/j/', 'На початку слова y звучить як «й».', [
      LetterWord('yes', '/jes/'),
      LetterWord('yellow', '/ˈjeləʊ/'),
      LetterWord('you', '/juː/'),
    ]),
    LetterSound('/aɪ/', 'У кінці короткого слова під наголосом: «ай».', [
      LetterWord('my', '/maɪ/'),
      LetterWord('fly', '/flaɪ/'),
      LetterWord('why', '/waɪ/'),
    ]),
    LetterSound('/i/', 'У кінці довшого слова без наголосу: коротке «і».', [
      LetterWord('happy', '/ˈhæpi/'),
      LetterWord('baby', '/ˈbeɪbi/'),
      LetterWord('city', '/ˈsɪti/'),
    ]),
  ]),
  Letter('Z', '/zed/', [
    LetterSound(
      '/z/',
      'Як «з». У британській абетці буква називається «зед».',
      [
        LetterWord('zoo', '/zuː/'),
        LetterWord('zero', '/ˈzɪərəʊ/'),
        LetterWord('size', '/saɪz/'),
      ],
    ),
  ]),
];
