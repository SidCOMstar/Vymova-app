// ЗГЕНЕРОВАНО tools/de/build_de.py з tools/de/content/letters.txt.
// ignore_for_file: lines_longer_than_80_chars
import '../letters.dart';

const deLetters = <Letter>[
  Letter('A', '/aː/', [
    LetterSound(
      '/a/ коротке',
      'Перед двома приголосними a коротке, як українське «а».',
      [
        LetterWord('Hand', '/ˈhant/'),
        LetterWord('Katze', '/ˈkatsə/'),
        LetterWord('alt', '/ˈalt/'),
      ],
    ),
    LetterSound(
      '/aː/ довге',
      'У відкритому складі, перед h або aa — довге «а-а».',
      [
        LetterWord('Name', '/ˈnaːmə/'),
        LetterWord('Bahn', '/ˈbaːn/'),
        LetterWord('Tag', '/ˈtaːk/'),
      ],
    ),
  ]),
  Letter('Ä', '/ɛː/', [
    LetterSound('/ɛ/, /ɛː/', 'ä — це відкрите «е», ніби між «е» та «а».', [
      LetterWord('Käse', '/ˈkɛːzə/'),
      LetterWord('Äpfel', '/ˈɛpfəl/'),
      LetterWord('Hände', '/ˈhɛndə/'),
    ]),
  ]),
  Letter('B', '/beː/', [
    LetterSound(
      '/b/',
      'Як «б». У кінці слова оглушується в «п»: gelb — «гельп».',
      [
        LetterWord('Brot', '/ˈbʁoːt/'),
        LetterWord('Bus', '/ˈbʊs/'),
        LetterWord('gelb', '/ˈɡɛlp/'),
      ],
    ),
  ]),
  Letter('C', '/tseː/', [
    LetterSound(
      '/k/, /ts/',
      'Окремо c трапляється рідко, переважно в запозиченнях: Café — «к», Cent — «ц».',
      [LetterWord('Computer', '/kɔmˈpjuːtɐ/'), LetterWord('Café', '/kaˈfeː/')],
    ),
    LetterSound('/x/ ch після a, o, u', 'Тверде «х» глибоко в горлі.', [
      LetterWord('acht', '/ˈaxt/'),
      LetterWord('Buch', '/ˈbuːx/'),
      LetterWord('kochen', '/ˈkɔxən/'),
    ]),
    LetterSound('/ç/ ch після e, i, ü…', 'М\'яке «хь», ніби шипить кіт.', [
      LetterWord('ich', '/ɪç/'),
      LetterWord('Milch', '/ˈmɪlç/'),
      LetterWord('Bücher', '/ˈbyːçɐ/'),
    ]),
  ]),
  Letter('D', '/deː/', [
    LetterSound('/d/', 'Як «д». У кінці слова — «т»: Hund — «хунт».', [
      LetterWord('Dach', '/ˈdax/'),
      LetterWord('danke', '/ˈdaŋkə/'),
      LetterWord('Hund', '/ˈhʊnt/'),
    ]),
  ]),
  Letter('E', '/eː/', [
    LetterSound(
      '/e/, /ɛ/',
      'Під наголосом — «е»: довге в Tee, коротке в Bett.',
      [
        LetterWord('Tee', '/ˈteː/'),
        LetterWord('Bett', '/ˈbɛt/'),
        LetterWord('lesen', '/ˈleːzən/'),
      ],
    ),
    LetterSound(
      '/ə/',
      'Ненаголошене e в кінці слова й у -en — короткий нечіткий звук.',
      [
        LetterWord('Katze', '/ˈkatsə/'),
        LetterWord('Name', '/ˈnaːmə/'),
        LetterWord('haben', '/ˈhaːbən/'),
      ],
    ),
    LetterSound('/aɪ̯/ ei', 'ei читається як «ай».', [
      LetterWord('drei', '/ˈdʁaɪ̯/'),
      LetterWord('mein', '/ˈmaɪ̯n/'),
      LetterWord('klein', '/ˈklaɪ̯n/'),
    ]),
    LetterSound('/iː/ ie', 'ie — довге «і».', [
      LetterWord('vier', '/ˈfiːɐ̯/'),
      LetterWord('wie', '/viː/'),
      LetterWord('Brief', '/ˈbʁiːf/'),
    ]),
    LetterSound('/ɔʏ̯/ eu', 'eu читається як «ой».', [
      LetterWord('neu', '/ˈnɔʏ̯/'),
      LetterWord('heute', '/ˈhɔʏ̯tə/'),
      LetterWord('Euro', '/ˈɔʏ̯ʁo/'),
    ]),
  ]),
  Letter('F', '/ɛf/', [
    LetterSound('/f/', 'Як «ф».', [
      LetterWord('Fisch', '/ˈfɪʃ/'),
      LetterWord('fünf', '/ˈfʏnf/'),
      LetterWord('Frau', '/ˈfʁaʊ̯/'),
    ]),
  ]),
  Letter('G', '/ɡeː/', [
    LetterSound('/ɡ/', 'Як «ґ» (не «г»!). У кінці слова — «к»: Tag — «так».', [
      LetterWord('gut', '/ˈɡuːt/'),
      LetterWord('groß', '/ˈɡʁoːs/'),
      LetterWord('Tag', '/ˈtaːk/'),
    ]),
    LetterSound('/ç/ -ig', 'Закінчення -ig читається як м\'яке «іхь».', [
      LetterWord('billig', '/ˈbɪlɪç/'),
      LetterWord('richtig', '/ˈʁɪçtɪç/'),
      LetterWord('König', '/ˈkøːnɪç/'),
    ]),
  ]),
  Letter('H', '/haː/', [
    LetterSound('/h/', 'На початку слова — легкий видих, не «г» і не «х».', [
      LetterWord('Haus', '/ˈhaʊ̯s/'),
      LetterWord('Hund', '/ˈhʊnt/'),
      LetterWord('heute', '/ˈhɔʏ̯tə/'),
    ]),
    LetterSound(
      'мовчазне h',
      'Після голосної h не читається, лише робить її довгою.',
      [
        LetterWord('gehen', '/ˈɡeːən/'),
        LetterWord('Uhr', '/ˈuːɐ̯/'),
        LetterWord('Bahn', '/ˈbaːn/'),
      ],
    ),
  ]),
  Letter('I', '/iː/', [
    LetterSound(
      '/ɪ/, /iː/',
      'Коротке «і» перед двома приголосними, довге — у відкритому складі.',
      [
        LetterWord('Fisch', '/ˈfɪʃ/'),
        LetterWord('Kino', '/ˈkiːno/'),
        LetterWord('Bild', '/ˈbɪlt/'),
      ],
    ),
  ]),
  Letter('J', '/jɔt/', [
    LetterSound('/j/', 'j читається як «й».', [
      LetterWord('ja', '/ˈjaː/'),
      LetterWord('Jacke', '/ˈjakə/'),
      LetterWord('Jahr', '/ˈjaːɐ̯/'),
    ]),
  ]),
  Letter('K', '/kaː/', [
    LetterSound('/k/', 'Як «к», з легким видихом.', [
      LetterWord('Kind', '/ˈkɪnt/'),
      LetterWord('Kaffee', '/ˈkafeː/'),
      LetterWord('Kopf', '/ˈkɔpf/'),
    ]),
  ]),
  Letter('L', '/ɛl/', [
    LetterSound('/l/', 'Світле «л», ближче до «ль».', [
      LetterWord('Licht', '/ˈlɪçt/'),
      LetterWord('alt', '/ˈalt/'),
      LetterWord('lesen', '/ˈleːzən/'),
    ]),
  ]),
  Letter('M', '/ɛm/', [
    LetterSound('/m/', 'Як «м».', [
      LetterWord('Mutter', '/ˈmʊtɐ/'),
      LetterWord('Milch', '/ˈmɪlç/'),
      LetterWord('Mann', '/ˈman/'),
    ]),
  ]),
  Letter('N', '/ɛn/', [
    LetterSound('/n/', 'Як «н».', [
      LetterWord('nein', '/ˈnaɪ̯n/'),
      LetterWord('neu', '/ˈnɔʏ̯/'),
      LetterWord('Nase', '/ˈnaːzə/'),
    ]),
    LetterSound('/ŋ/ ng', 'ng — один носовий звук, «г» у кінці не вимовляй.', [
      LetterWord('lang', '/ˈlaŋ/'),
      LetterWord('Rechnung', '/ˈʁɛçnʊŋ/'),
      LetterWord('singen', '/ˈzɪŋən/'),
    ]),
  ]),
  Letter('O', '/oː/', [
    LetterSound(
      '/ɔ/, /oː/',
      'Коротке відкрите «о» перед двома приголосними, довге закрите — у відкритому складі.',
      [
        LetterWord('Sonne', '/ˈzɔnə/'),
        LetterWord('rot', '/ˈʁoːt/'),
        LetterWord('Boot', '/ˈboːt/'),
      ],
    ),
  ]),
  Letter('Ö', '/øː/', [
    LetterSound('/øː/, /œ/', 'Губи округли, як для «о», а кажи «е».', [
      LetterWord('schön', '/ˈʃøːn/'),
      LetterWord('zwölf', '/ˈtsvœlf/'),
      LetterWord('hören', '/ˈhøːʁən/'),
    ]),
  ]),
  Letter('P', '/peː/', [
    LetterSound('/p/', 'Як «п», з легким видихом.', [
      LetterWord('Park', '/ˈpaɐ̯k/'),
      LetterWord('Post', '/ˈpɔst/'),
      LetterWord('Suppe', '/ˈzʊpə/'),
    ]),
    LetterSound('/pf/ pf', 'pf — обидва звуки разом.', [
      LetterWord('Apfel', '/ˈapfəl/'),
      LetterWord('Kopf', '/ˈkɔpf/'),
      LetterWord('Pferd', '/ˈpfeːɐ̯t/'),
    ]),
  ]),
  Letter('Q', '/kuː/', [
    LetterSound('/kv/ qu', 'Q буває лише в qu і читається «кв».', [
      LetterWord('Quark', '/ˈkvaɐ̯k/'),
      LetterWord('bequem', '/bəˈkveːm/'),
      LetterWord('Quelle', '/ˈkvɛlə/'),
    ]),
  ]),
  Letter('R', '/ɛʁ/', [
    LetterSound('/ʁ/', 'Гаркаве r у горлі, ніби легко полощеш горло.', [
      LetterWord('rot', '/ˈʁoːt/'),
      LetterWord('Regen', '/ˈʁeːɡən/'),
      LetterWord('Brot', '/ˈbʁoːt/'),
    ]),
    LetterSound('/ɐ/ -er', 'Після голосної і в -er r звучить як коротке «а».', [
      LetterWord('Vater', '/ˈfaːtɐ/'),
      LetterWord('Tür', '/ˈtyːɐ̯/'),
      LetterWord('mir', '/ˈmiːɐ̯/'),
    ]),
  ]),
  Letter('S', '/ɛs/', [
    LetterSound('/z/', 'Перед голосною s дзвінке — «з».', [
      LetterWord('Sonne', '/ˈzɔnə/'),
      LetterWord('sehen', '/ˈzeːən/'),
      LetterWord('Hose', '/ˈhoːzə/'),
    ]),
    LetterSound('/s/', 'У кінці слова і перед приголосною — «с».', [
      LetterWord('Bus', '/ˈbʊs/'),
      LetterWord('Haus', '/ˈhaʊ̯s/'),
      LetterWord('Glas', '/ˈɡlaːs/'),
    ]),
    LetterSound('/ʃ/ sch', 'sch читається як «ш».', [
      LetterWord('Schule', '/ˈʃuːlə/'),
      LetterWord('Tisch', '/ˈtɪʃ/'),
      LetterWord('schön', '/ˈʃøːn/'),
    ]),
    LetterSound(
      '/ʃt/, /ʃp/',
      'st і sp на початку слова чи кореня — «шт», «шп».',
      [
        LetterWord('Straße', '/ˈʃtʁaːsə/'),
        LetterWord('spielen', '/ˈʃpiːlən/'),
        LetterWord('Stuhl', '/ˈʃtuːl/'),
      ],
    ),
  ]),
  Letter('ß', '/ɛsˈtsɛt/', [
    LetterSound(
      '/s/',
      'ß читається як «с». Голосна перед ним зазвичай довга.',
      [
        LetterWord('groß', '/ˈɡʁoːs/'),
        LetterWord('Fuß', '/ˈfuːs/'),
        LetterWord('Straße', '/ˈʃtʁaːsə/'),
      ],
    ),
  ]),
  Letter('T', '/teː/', [
    LetterSound('/t/', 'Як «т», з легким видихом.', [
      LetterWord('Tag', '/ˈtaːk/'),
      LetterWord('Tee', '/ˈteː/'),
      LetterWord('Tür', '/ˈtyːɐ̯/'),
    ]),
    LetterSound('/tʃ/ tsch', 'tsch читається як «ч».', [
      LetterWord('tschüss', '/ˈtʃʏs/'),
      LetterWord('Deutsch', '/ˈdɔʏ̯tʃ/'),
      LetterWord('Quatsch', '/ˈkvatʃ/'),
    ]),
  ]),
  Letter('U', '/uː/', [
    LetterSound(
      '/ʊ/, /uː/',
      'Коротке «у» перед двома приголосними, довге — у відкритому складі чи перед h.',
      [
        LetterWord('Mutter', '/ˈmʊtɐ/'),
        LetterWord('gut', '/ˈɡuːt/'),
        LetterWord('Uhr', '/ˈuːɐ̯/'),
      ],
    ),
    LetterSound('/aʊ̯/ au', 'au читається як «ау».', [
      LetterWord('Haus', '/ˈhaʊ̯s/'),
      LetterWord('Frau', '/ˈfʁaʊ̯/'),
      LetterWord('blau', '/ˈblaʊ̯/'),
    ]),
  ]),
  Letter('Ü', '/yː/', [
    LetterSound('/yː/, /ʏ/', 'Губи трубочкою, як для «у», а кажи «і».', [
      LetterWord('Tür', '/ˈtyːɐ̯/'),
      LetterWord('fünf', '/ˈfʏnf/'),
      LetterWord('müde', '/ˈmyːdə/'),
    ]),
    LetterSound('/ɔʏ̯/ äu', 'äu читається як «ой», так само як eu.', [
      LetterWord('Häuser', '/ˈhɔʏ̯zɐ/'),
      LetterWord('Bäume', '/ˈbɔʏ̯mə/'),
      LetterWord('Mäuse', '/ˈmɔʏ̯zə/'),
    ]),
  ]),
  Letter('V', '/faʊ̯/', [
    LetterSound('/f/', 'У німецьких словах v читається як «ф».', [
      LetterWord('Vater', '/ˈfaːtɐ/'),
      LetterWord('vier', '/ˈfiːɐ̯/'),
      LetterWord('Vogel', '/ˈfoːɡəl/'),
    ]),
  ]),
  Letter('W', '/veː/', [
    LetterSound('/v/', 'w читається як «в».', [
      LetterWord('Wasser', '/ˈvasɐ/'),
      LetterWord('wo', '/voː/'),
      LetterWord('Wetter', '/ˈvɛtɐ/'),
    ]),
  ]),
  Letter('X', '/ɪks/', [
    LetterSound('/ks/', 'Як «кс».', [
      LetterWord('Taxi', '/ˈtaksi/'),
      LetterWord('Text', '/ˈtɛkst/'),
      LetterWord('sechs', '/ˈzɛks/'),
    ]),
  ]),
  Letter('Y', '/ˈʏpsilɔn/', [
    LetterSound(
      '/ʏ/',
      'Рідко, переважно в запозиченнях. Часто як «ю» без «й» (ü).',
      [
        LetterWord('Typ', '/ˈtyːp/'),
        LetterWord('Handy', '/ˈhɛndi/'),
        LetterWord('Baby', '/ˈbeɪbi/'),
      ],
    ),
  ]),
  Letter('Z', '/tsɛt/', [
    LetterSound('/ts/', 'z читається як «ц».', [
      LetterWord('Zug', '/ˈtsuːk/'),
      LetterWord('zehn', '/ˈtseːn/'),
      LetterWord('Zucker', '/ˈtsʊkɐ/'),
    ]),
  ]),
];
