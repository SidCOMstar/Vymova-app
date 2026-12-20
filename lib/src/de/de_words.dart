// ЗГЕНЕРОВАНО tools/de/build_de.py з tools/de/content/words_*.txt.
// Не редагуй вручну: зміни текст там і запусти скрипт знову.
// ignore_for_file: lines_longer_than_80_chars
import '../words.dart';

const _ach = 'ch після a, o, u, au — тверде «х» глибоко в горлі: acht, Buch.';
const _ae = 'ä читається як відкрите «е»: Käse — «кезе».';
const _auEu = 'au читається як «ау» (Haus), а äu та eu — як «ой» (Häuser, neu).';
const _eEnd = 'e в кінці слова читається коротко й нечітко, але читається: Katze — «каце».';
const _ei = 'ei читається як «ай»: drei, mein.';
const _er = '-er у кінці слова читається як коротке «а»: Vater — «фата».';
const _eu = 'eu і äu читаються як «ой»: neu, heute, Häuser.';
const _final = 'У кінці слова дзвінкий звук оглушується: Hund — «хунт», Tag — «так», gelb — «гельп».';
const _h = 'h після голосної не читається, лише робить її довгою: gehen, Uhr, Bahn.';
const _hStart = 'h на початку слова чи складу — легкий видих, як на скло. Не «г» і не «х».';
const _ich = 'ch після e, i, ä, ö, ü, ei, eu і приголосних — м\'яке «хь», ніби шипить кіт: ich, Milch. Закінчення -ig читається так само: billig.';
const _ie = 'ie — довге «і»: vier, wie.';
const _j = 'j читається як «й»: ja, Jacke.';
const _long = 'Подвоєна голосна — довгий звук: Tee, Schnee, Kaffee. Голосна у відкритому складі теж довга: Brot.';
const _ng = 'ng — один носовий звук без «г» у кінці: Rechnung, langsam.';
const _oe = 'ö: губи округли, як для «о», а кажи «е».';
const _pf = 'pf — обидва звуки разом, «пф»: Apfel, Kopf, Pferd.';
const _r = 'r гаркаве: задня частина язика біля м\'якого піднебіння, ніби легко полощеш горло. Не «р» кінчиком язика.';
const _s = 's перед голосною — дзвінке «з»: Sonne — «зоне», lesen — «лезен».';
const _sch = 'sch читається як «ш»; tsch — як «ч».';
const _short = 'Перед подвоєною приголосною голосна коротка і чітка: Bett, essen, bitte.';
const _sp = 'sp і st на початку слова чи кореня читаються «шп», «шт»: Straße — «штрасе», verstehen — «фер-штеен».';
const _ss = 'ß читається як «с». Голосна перед ним зазвичай довга: groß, Fuß, Straße.';
const _ue = 'ü: губи витягни трубочкою, як для «у», а кажи «і».';
const _v = 'v у німецьких словах читається як «ф»: Vater — «фатер».';
const _w = 'w читається як «в»: Wasser — «васер».';
const _z = 'z читається як «ц»: zwei — «цвай».';

const deGroups = <WordGroup>[
  WordGroup('animals', 'Тварини', [
    Word('katze', 'die Katze', '/diː ˈkatsə/', 'кішка', 'Meine Katze fährt einen roten Bus.', 'Моя кішка водить червоний автобус.', tip: _eEnd, plural: 'die Katzen'),
    Word('hund', 'der Hund', '/dɛɐ̯ ˈhʊnt/', 'собака', 'Der Hund liest ein Buch.', 'Собака читає книжку.', tip: _final, plural: 'die Hunde'),
    Word('fisch', 'der Fisch', '/dɛɐ̯ ˈfɪʃ/', 'риба', 'Ein Fisch kann nicht laufen.', 'Риба не вміє бігати.', tip: _sch, plural: 'die Fische'),
    Word('vogel', 'der Vogel', '/dɛɐ̯ ˈfoːɡəl/', 'птах', 'Der Vogel singt im Park.', 'Птах співає в парку.', tip: _v, plural: 'die Vögel'),
    Word('pferd', 'das Pferd', '/das ˈpfeːɐ̯t/', 'кінь', 'Ein Pferd schläft in meinem Bett.', 'Кінь спить у моєму ліжку.', tip: _pf, plural: 'die Pferde'),
    Word('maus', 'die Maus', '/diː ˈmaʊ̯s/', 'миша', 'Die Maus trinkt Tee.', 'Миша п\'є чай.', tip: _auEu, plural: 'die Mäuse'),
  ]),
  WordGroup('food', 'Їжа', [
    Word('brot', 'das Brot', '/das ˈbʁoːt/', 'хліб', 'Ich kaufe Brot und Milch.', 'Я купую хліб і молоко.', tip: _long, plural: 'die Brote'),
    Word('milch', 'die Milch', '/diː ˈmɪlç/', 'молоко', 'Die Katze trinkt kalte Milch.', 'Кішка п\'є холодне молоко.', tip: _ich),
    Word('wasser', 'das Wasser', '/das ˈvasɐ/', 'вода', 'Ein Glas Wasser, bitte.', 'Склянку води, будь ласка.', tip: _w),
    Word('apfel', 'der Apfel', '/dɛɐ̯ ˈapfəl/', 'яблуко', 'Der Apfel ist rot.', 'Яблуко червоне.', tip: _pf, plural: 'die Äpfel'),
    Word('kaese', 'der Käse', '/dɛɐ̯ ˈkɛːzə/', 'сир', 'Die Maus liebt Käse.', 'Миша любить сир.', tip: _ae),
    Word('ei', 'das Ei', '/das ˈaɪ̯/', 'яйце', 'Zum Frühstück esse ich ein Ei.', 'На сніданок я їм яйце.', tip: _ei, plural: 'die Eier'),
  ]),
  WordGroup('colours', 'Кольори', [
    Word('rot', 'rot', '/ˈʁoːt/', 'червоний', 'Mein Auto ist rot.', 'Моя машина червона.', tip: _r),
    Word('blau', 'blau', '/ˈblaʊ̯/', 'синій', 'Der Himmel ist blau.', 'Небо синє.'),
    Word('gruen', 'grün', '/ˈɡʁyːn/', 'зелений', 'Das Gras ist grün.', 'Трава зелена.', tip: _ue),
    Word('gelb', 'gelb', '/ˈɡɛlp/', 'жовтий', 'Die Banane ist gelb.', 'Банан жовтий.', tip: _final),
    Word('schwarz', 'schwarz', '/ˈʃvaɐ̯ts/', 'чорний', 'Die Katze ist schwarz.', 'Кішка чорна.', tip: _z),
    Word('weiss', 'weiß', '/ˈvaɪ̯s/', 'білий', 'Der Schnee ist weiß.', 'Сніг білий.', tip: _ss),
  ]),
  WordGroup('home', 'Дім', [
    Word('haus', 'das Haus', '/das ˈhaʊ̯s/', 'будинок', 'Unser Haus ist klein.', 'Наш будинок маленький.', tip: _auEu, plural: 'die Häuser'),
    Word('tuer', 'die Tür', '/diː ˈtyːɐ̯/', 'двері', 'Mach bitte die Tür zu.', 'Зачини, будь ласка, двері.', tip: _ue, plural: 'die Türen'),
    Word('fenster', 'das Fenster', '/das ˈfɛnstɐ/', 'вікно', 'Das Fenster ist offen.', 'Вікно відчинене.', tip: _er, plural: 'die Fenster'),
    Word('bett', 'das Bett', '/das ˈbɛt/', 'ліжко', 'Der Hund schläft im Bett.', 'Собака спить у ліжку.', tip: _short, plural: 'die Betten'),
    Word('tisch', 'der Tisch', '/dɛɐ̯ ˈtɪʃ/', 'стіл', 'Das Buch liegt auf dem Tisch.', 'Книжка лежить на столі.', tip: _sch, plural: 'die Tische'),
    Word('stuhl', 'der Stuhl', '/dɛɐ̯ ˈʃtuːl/', 'стілець', 'Der Stuhl ist neu.', 'Стілець новий.', tip: _sp, plural: 'die Stühle'),
  ]),
  WordGroup('family', 'Сім\'я', [
    Word('mutter', 'die Mutter', '/diː ˈmʊtɐ/', 'мати', 'Meine Mutter tanzt in der Küche.', 'Моя мама танцює на кухні.', tip: _er, plural: 'die Mütter'),
    Word('vater', 'der Vater', '/dɛɐ̯ ˈfaːtɐ/', 'батько', 'Mein Vater kocht Suppe.', 'Мій тато варить суп.', tip: _v, plural: 'die Väter'),
    Word('bruder', 'der Bruder', '/dɛɐ̯ ˈbʁuːdɐ/', 'брат', 'Mein Bruder spielt Fußball.', 'Мій брат грає у футбол.', tip: _er, plural: 'die Brüder'),
    Word('schwester', 'die Schwester', '/diː ˈʃvɛstɐ/', 'сестра', 'Meine Schwester wohnt in Berlin.', 'Моя сестра живе в Берліні.', tip: _sch, plural: 'die Schwestern'),
    Word('kind', 'das Kind', '/das ˈkɪnt/', 'дитина', 'Das Kind lacht.', 'Дитина сміється.', tip: _final, plural: 'die Kinder'),
    Word('oma', 'die Oma', '/diː ˈoːma/', 'бабуся', 'Die Oma fährt Motorrad.', 'Бабуся їздить на мотоциклі.', plural: 'die Omas'),
    Word('opa', 'der Opa', '/dɛɐ̯ ˈoːpa/', 'дідусь', 'Der Opa liest die Zeitung.', 'Дідусь читає газету.', plural: 'die Opas'),
  ]),
  WordGroup('actions', 'Дії', [
    Word('gehen', 'gehen', '/ˈɡeːən/', 'іти', 'Ich gehe nach Hause.', 'Я йду додому.', tip: _h),
    Word('essen', 'essen', '/ˈɛsən/', 'їсти', 'Wir essen um sieben Uhr.', 'Ми їмо о сьомій.', tip: _short),
    Word('trinken', 'trinken', '/ˈtʁɪŋkən/', 'пити', 'Ich trinke gern Tee.', 'Я люблю пити чай.', tip: _ng),
    Word('schlafen', 'schlafen', '/ˈʃlaːfən/', 'спати', 'Die Katze schläft den ganzen Tag.', 'Кішка спить цілий день.', tip: _sch),
    Word('lesen', 'lesen', '/ˈleːzən/', 'читати', 'Ich lese ein Buch.', 'Я читаю книжку.', tip: _s),
    Word('spielen', 'spielen', '/ˈʃpiːlən/', 'грати', 'Die Kinder spielen im Park.', 'Діти граються в парку.', tip: _sp),
  ]),
  WordGroup('city', 'Місто', [
    Word('strasse', 'die Straße', '/diː ˈʃtʁaːsə/', 'вулиця', 'Die Straße ist lang.', 'Вулиця довга.', tip: _sp, plural: 'die Straßen'),
    Word('bus', 'der Bus', '/dɛɐ̯ ˈbʊs/', 'автобус', 'Der Bus kommt um acht.', 'Автобус приходить о восьмій.', plural: 'die Busse'),
    Word('auto', 'das Auto', '/das ˈaʊ̯to/', 'машина', 'Das Auto ist schnell.', 'Машина швидка.', plural: 'die Autos'),
    Word('bahnhof', 'der Bahnhof', '/dɛɐ̯ ˈbaːnhoːf/', 'вокзал', 'Wo ist der Bahnhof?', 'Де вокзал?', tip: _h, plural: 'die Bahnhöfe'),
    Word('laden', 'der Laden', '/dɛɐ̯ ˈlaːdən/', 'крамниця', 'Der Laden ist heute zu.', 'Крамниця сьогодні зачинена.', plural: 'die Läden'),
    Word('park', 'der Park', '/dɛɐ̯ ˈpaɐ̯k/', 'парк', 'Wir gehen in den Park.', 'Ми йдемо в парк.', tip: _r, plural: 'die Parks'),
  ]),
  WordGroup('describe', 'Опис', [
    Word('gross', 'groß', '/ˈɡʁoːs/', 'великий', 'Das Haus ist groß.', 'Будинок великий.', tip: _ss),
    Word('klein', 'klein', '/ˈklaɪ̯n/', 'маленький', 'Die Maus ist klein.', 'Миша маленька.', tip: _ei),
    Word('gut', 'gut', '/ˈɡuːt/', 'добрий, добре', 'Das Essen ist gut.', 'Їжа добра.'),
    Word('schlecht', 'schlecht', '/ˈʃlɛçt/', 'поганий', 'Das Wetter ist schlecht.', 'Погода погана.', tip: _ich),
    Word('alt', 'alt', '/ˈalt/', 'старий', 'Mein Opa ist alt, aber schnell.', 'Мій дідусь старий, але швидкий.'),
    Word('neu', 'neu', '/ˈnɔʏ̯/', 'новий', 'Ich habe ein neues Handy.', 'У мене новий телефон.', tip: _eu),
    Word('schoen', 'schön', '/ˈʃøːn/', 'гарний', 'Berlin ist schön.', 'Берлін гарний.', tip: _oe),
  ]),
  WordGroup('numbers', 'Числа', level: 'A1', [
    Word('eins', 'eins', '/ˈaɪ̯ns/', 'один', 'Ich habe eins, du hast zwei.', 'У мене один, у тебе два.', tip: _ei),
    Word('zwei', 'zwei', '/ˈtsvaɪ̯/', 'два', 'Zwei Kaffee, bitte.', 'Дві кави, будь ласка.', tip: _z),
    Word('drei', 'drei', '/ˈdʁaɪ̯/', 'три', 'Ich habe drei Katzen.', 'У мене три кішки.', tip: _ei),
    Word('vier', 'vier', '/ˈfiːɐ̯/', 'чотири', 'Der Tisch hat vier Beine.', 'У стола чотири ніжки.', tip: _ie),
    Word('fuenf', 'fünf', '/ˈfʏnf/', 'п\'ять', 'Der Bus kommt in fünf Minuten.', 'Автобус приїде за п\'ять хвилин.', tip: _ue),
    Word('zehn', 'zehn', '/ˈtseːn/', 'десять', 'Ich arbeite zehn Stunden.', 'Я працюю десять годин.', tip: _z),
    Word('zwoelf', 'zwölf', '/ˈtsvœlf/', 'дванадцять', 'Wir essen um zwölf Uhr.', 'Ми обідаємо о дванадцятій.', tip: _oe),
  ]),
  WordGroup('time', 'Час', level: 'A1', [
    Word('tag', 'der Tag', '/dɛɐ̯ ˈtaːk/', 'день', 'Guten Tag!', 'Добрий день!', tip: _final, plural: 'die Tage'),
    Word('woche', 'die Woche', '/diː ˈvɔxə/', 'тиждень', 'Die Woche hat sieben Tage.', 'У тижні сім днів.', tip: _ach, plural: 'die Wochen'),
    Word('jahr', 'das Jahr', '/das ˈjaːɐ̯/', 'рік', 'Ich lerne seit einem Jahr Deutsch.', 'Я вчу німецьку вже рік.', tip: _j, plural: 'die Jahre'),
    Word('uhr', 'die Uhr', '/diː ˈuːɐ̯/', 'годинник; година', 'Es ist acht Uhr.', 'Зараз восьма година.', tip: _h, plural: 'die Uhren'),
    Word('heute', 'heute', '/ˈhɔʏ̯tə/', 'сьогодні', 'Heute ist Montag.', 'Сьогодні понеділок.', tip: _eu),
    Word('morgen', 'morgen', '/ˈmɔɐ̯ɡən/', 'завтра', 'Morgen habe ich frei.', 'Завтра в мене вихідний.', tip: _r),
    Word('gestern', 'gestern', '/ˈɡɛstɐn/', 'учора', 'Gestern war ich im Kino.', 'Учора я був у кіно.', tip: _er),
  ]),
  WordGroup('body', 'Тіло', level: 'A1', [
    Word('kopf', 'der Kopf', '/dɛɐ̯ ˈkɔpf/', 'голова', 'Mein Kopf tut weh.', 'У мене болить голова.', tip: _pf, plural: 'die Köpfe'),
    Word('hand', 'die Hand', '/diː ˈhant/', 'рука, кисть', 'Gib mir die Hand.', 'Дай мені руку.', tip: _final, plural: 'die Hände'),
    Word('auge', 'das Auge', '/das ˈaʊ̯ɡə/', 'око', 'Sie hat blaue Augen.', 'У неї блакитні очі.', tip: _eEnd, plural: 'die Augen'),
    Word('mund', 'der Mund', '/dɛɐ̯ ˈmʊnt/', 'рот', 'Mach den Mund auf.', 'Відкрий рот.', tip: _final, plural: 'die Münder'),
    Word('bein', 'das Bein', '/das ˈbaɪ̯n/', 'нога', 'Mein Bein tut weh.', 'У мене болить нога.', tip: _ei, plural: 'die Beine'),
    Word('fuss', 'der Fuß', '/dɛɐ̯ ˈfuːs/', 'стопа', 'Ich gehe zu Fuß.', 'Я йду пішки.', tip: _ss, plural: 'die Füße'),
    Word('ohr', 'das Ohr', '/das ˈoːɐ̯/', 'вухо', 'Der Hund hat lange Ohren.', 'У собаки довгі вуха.', tip: _h, plural: 'die Ohren'),
  ]),
  WordGroup('clothes', 'Одяг', level: 'A1', [
    Word('jacke', 'die Jacke', '/diː ˈjakə/', 'куртка', 'Nimm eine Jacke mit, es ist kalt.', 'Візьми куртку, холодно.', tip: _j, plural: 'die Jacken'),
    Word('hemd', 'das Hemd', '/das ˈhɛmt/', 'сорочка', 'Das Hemd ist weiß.', 'Сорочка біла.', tip: _final, plural: 'die Hemden'),
    Word('hose', 'die Hose', '/diː ˈhoːzə/', 'штани', 'Die Hose ist zu lang.', 'Штани задовгі.', tip: _s, plural: 'die Hosen'),
    Word('schuh', 'der Schuh', '/dɛɐ̯ ˈʃuː/', 'черевик', 'Wo ist mein Schuh?', 'Де мій черевик?', tip: _h, plural: 'die Schuhe'),
    Word('kleid', 'das Kleid', '/das ˈklaɪ̯t/', 'сукня', 'Das Kleid ist schön.', 'Сукня гарна.', tip: _final, plural: 'die Kleider'),
    Word('muetze', 'die Mütze', '/diː ˈmʏtsə/', 'шапка', 'Im Winter trage ich eine Mütze.', 'Узимку я ношу шапку.', tip: _ue, plural: 'die Mützen'),
    Word('rock', 'der Rock', '/dɛɐ̯ ˈʁɔk/', 'спідниця', 'Der Rock ist kurz.', 'Спідниця коротка.', tip: _r, plural: 'die Röcke'),
  ]),
  WordGroup('weather', 'Погода', level: 'A1', [
    Word('wetter', 'das Wetter', '/das ˈvɛtɐ/', 'погода', 'Wie ist das Wetter heute?', 'Яка сьогодні погода?', tip: _w),
    Word('sonne', 'die Sonne', '/diː ˈzɔnə/', 'сонце', 'Die Sonne scheint.', 'Світить сонце.', tip: _s),
    Word('regen', 'der Regen', '/dɛɐ̯ ˈʁeːɡən/', 'дощ', 'Ich mag keinen Regen.', 'Я не люблю дощ.', tip: _r),
    Word('schnee', 'der Schnee', '/dɛɐ̯ ˈʃneː/', 'сніг', 'Im Januar liegt Schnee.', 'У січні лежить сніг.', tip: _long),
    Word('wind', 'der Wind', '/dɛɐ̯ ˈvɪnt/', 'вітер', 'Der Wind ist stark.', 'Вітер сильний.', tip: _final, plural: 'die Winde'),
    Word('warm', 'warm', '/ˈvaɐ̯m/', 'теплий', 'Heute ist es warm.', 'Сьогодні тепло.', tip: _w),
    Word('kalt', 'kalt', '/ˈkalt/', 'холодний', 'Das Wasser ist kalt.', 'Вода холодна.'),
  ]),
  WordGroup('cafe', 'Кафе', level: 'A1', [
    Word('kaffee', 'der Kaffee', '/dɛɐ̯ ˈkafeː/', 'кава', 'Einen Kaffee mit Milch, bitte.', 'Каву з молоком, будь ласка.', tip: _long),
    Word('tee', 'der Tee', '/dɛɐ̯ ˈteː/', 'чай', 'Ich trinke Tee ohne Zucker.', 'Я п\'ю чай без цукру.', tip: _long),
    Word('speisekarte', 'die Speisekarte', '/diː ˈʃpaɪ̯zəˌkaʁtə/', 'меню', 'Die Speisekarte, bitte.', 'Меню, будь ласка.', tip: _sp, plural: 'die Speisekarten'),
    Word('rechnung', 'die Rechnung', '/diː ˈʁɛçnʊŋ/', 'рахунок', 'Die Rechnung, bitte!', 'Рахунок, будь ласка!', tip: _ng, plural: 'die Rechnungen'),
    Word('broetchen', 'das Brötchen', '/das ˈbʁøːtçən/', 'булочка', 'Zwei Brötchen, bitte.', 'Дві булочки, будь ласка.', tip: _oe, plural: 'die Brötchen'),
    Word('kuchen', 'der Kuchen', '/dɛɐ̯ ˈkuːxən/', 'пиріг', 'Der Kuchen ist sehr lecker.', 'Пиріг дуже смачний.', tip: _ach, plural: 'die Kuchen'),
    Word('zucker', 'der Zucker', '/dɛɐ̯ ˈtsʊkɐ/', 'цукор', 'Mit Zucker oder ohne?', 'З цукром чи без?', tip: _z),
  ]),
  WordGroup('polite', 'Ввічливість', level: 'A1', [
    Word('bitte', 'bitte', '/ˈbɪtə/', 'будь ласка; прошу', 'Bitte schön!', 'Будь ласка!', tip: _short),
    Word('danke', 'danke', '/ˈdaŋkə/', 'дякую', 'Danke schön!', 'Щиро дякую!'),
    Word('entschuldigung', 'Entschuldigung', '/ɛntˈʃʊldɪɡʊŋ/', 'вибачте', 'Entschuldigung, wie spät ist es?', 'Вибачте, котра година?', tip: _sch),
    Word('hallo', 'hallo', '/ˈhalo/', 'привіт', 'Hallo, ich bin Anna.', 'Привіт, я Анна.', tip: _hStart),
    Word('tschuess', 'tschüss', '/ˈtʃʏs/', 'бувай', 'Tschüss, bis morgen!', 'Бувай, до завтра!', tip: _ue),
    Word('ja', 'ja', '/ˈjaː/', 'так', 'Ja, gern.', 'Так, охоче.', tip: _j),
    Word('nein', 'nein', '/ˈnaɪ̯n/', 'ні', 'Nein, danke.', 'Ні, дякую.', tip: _ei),
  ]),
  WordGroup('questions', 'Питання', level: 'A1', [
    Word('wer', 'wer', '/ˈveːɐ̯/', 'хто', 'Wer ist das?', 'Хто це?', tip: _w),
    Word('was', 'was', '/ˈvas/', 'що', 'Was ist das?', 'Що це?', tip: _w),
    Word('wo', 'wo', '/voː/', 'де', 'Wo wohnst du?', 'Де ти живеш?', tip: _w),
    Word('wann', 'wann', '/ˈvan/', 'коли', 'Wann kommt der Zug?', 'Коли прибуває потяг?', tip: _short),
    Word('warum', 'warum', '/vaˈʁʊm/', 'чому', 'Warum lachst du?', 'Чому ти смієшся?', tip: _w),
    Word('wie', 'wie', '/viː/', 'як', 'Wie heißt du?', 'Як тебе звати?', tip: _ie),
    Word('woher', 'woher', '/voːˈheːɐ̯/', 'звідки', 'Woher kommst du?', 'Звідки ти?', tip: _w),
  ]),
  WordGroup('verbs', 'Дієслова', level: 'A1', [
    Word('haben', 'haben', '/ˈhaːbən/', 'мати', 'Ich habe einen Hund.', 'У мене є собака.'),
    Word('sein', 'sein', '/zaɪ̯n/', 'бути', 'Ich möchte zu Hause sein.', 'Я хочу бути вдома.', tip: _s),
    Word('machen', 'machen', '/ˈmaxən/', 'робити', 'Was machst du heute?', 'Що ти робиш сьогодні?', tip: _ach),
    Word('kommen', 'kommen', '/ˈkɔmən/', 'приходити', 'Ich komme aus der Ukraine.', 'Я з України.', tip: _short),
    Word('sprechen', 'sprechen', '/ˈʃpʁɛçən/', 'говорити', 'Ich spreche ein bisschen Deutsch.', 'Я трохи говорю німецькою.', tip: _sp),
    Word('wohnen', 'wohnen', '/ˈvoːnən/', 'жити, мешкати', 'Ich wohne in Hamburg.', 'Я живу в Гамбурзі.', tip: _h),
    Word('arbeiten', 'arbeiten', '/ˈaɐ̯baɪ̯tən/', 'працювати', 'Ich arbeite in einem Café.', 'Я працюю в кафе.', tip: _ei),
  ]),
  WordGroup('verbs2', 'Дієслова 2', level: 'A1', [
    Word('kaufen', 'kaufen', '/ˈkaʊ̯fən/', 'купувати', 'Ich kaufe ein Ticket.', 'Я купую квиток.'),
    Word('fahren', 'fahren', '/ˈfaːʁən/', 'їхати', 'Wir fahren mit dem Zug.', 'Ми їдемо потягом.', tip: _h),
    Word('sehen', 'sehen', '/ˈzeːən/', 'бачити', 'Ich sehe einen Elefanten im Bus.', 'Я бачу слона в автобусі.', tip: _h),
    Word('hoeren', 'hören', '/ˈhøːʁən/', 'слухати, чути', 'Ich höre Musik.', 'Я слухаю музику.', tip: _oe),
    Word('schreiben', 'schreiben', '/ˈʃʁaɪ̯bən/', 'писати', 'Ich schreibe eine E-Mail.', 'Я пишу електронний лист.', tip: _sch),
    Word('verstehen', 'verstehen', '/fɛɐ̯ˈʃteːən/', 'розуміти', 'Ich verstehe das nicht.', 'Я цього не розумію.', tip: _sp),
    Word('lernen', 'lernen', '/ˈlɛɐ̯nən/', 'вчити', 'Ich lerne jeden Tag Deutsch.', 'Я щодня вчу німецьку.', tip: _r),
  ]),
  WordGroup('jobs', 'Професії', level: 'A1', [
    Word('arzt', 'der Arzt', '/dɛɐ̯ ˈaɐ̯tst/', 'лікар', 'Ich muss zum Arzt.', 'Мені треба до лікаря.', tip: _z, plural: 'die Ärzte'),
    Word('lehrerin', 'die Lehrerin', '/diː ˈleːʁəʁɪn/', 'вчителька', 'Die Lehrerin ist nett.', 'Вчителька приємна.', tip: _h, plural: 'die Lehrerinnen'),
    Word('koch', 'der Koch', '/dɛɐ̯ ˈkɔx/', 'кухар', 'Der Koch macht Pizza.', 'Кухар готує піцу.', tip: _ach, plural: 'die Köche'),
    Word('verkaeufer', 'der Verkäufer', '/dɛɐ̯ fɛɐ̯ˈkɔʏ̯fɐ/', 'продавець', 'Der Verkäufer ist freundlich.', 'Продавець привітний.', tip: _eu, plural: 'die Verkäufer'),
    Word('fahrer', 'der Fahrer', '/dɛɐ̯ ˈfaːʁɐ/', 'водій', 'Der Fahrer wartet.', 'Водій чекає.', tip: _er, plural: 'die Fahrer'),
    Word('arbeit', 'die Arbeit', '/diː ˈaɐ̯baɪ̯t/', 'робота', 'Ich suche Arbeit.', 'Я шукаю роботу.', tip: _ei),
    Word('beruf', 'der Beruf', '/dɛɐ̯ bəˈʁuːf/', 'професія', 'Was ist Ihr Beruf?', 'Яка ваша професія?', plural: 'die Berufe'),
  ]),
  WordGroup('computer', 'Комп\'ютер', level: 'A1', [
    Word('computer', 'der Computer', '/dɛɐ̯ kɔmˈpjuːtɐ/', 'комп\'ютер', 'Der Computer ist langsam.', 'Комп\'ютер повільний.', tip: _er, plural: 'die Computer'),
    Word('handy', 'das Handy', '/das ˈhɛndi/', 'мобільний телефон', 'Mein Handy ist leer.', 'У мене розрядився телефон.', tip: _hStart, plural: 'die Handys'),
    Word('taste', 'die Taste', '/diː ˈtastə/', 'клавіша', 'Drück die rote Taste.', 'Натисни червону клавішу.', tip: _eEnd, plural: 'die Tasten'),
    Word('bildschirm', 'der Bildschirm', '/dɛɐ̯ ˈbɪltʃɪɐ̯m/', 'екран', 'Der Bildschirm ist kaputt.', 'Екран зламався.', tip: _sch, plural: 'die Bildschirme'),
    Word('passwort', 'das Passwort', '/das ˈpasvɔɐ̯t/', 'пароль', 'Ich habe mein Passwort vergessen.', 'Я забув пароль.', tip: _w, plural: 'die Passwörter'),
    Word('email', 'die E-Mail', '/diː ˈiːmeɪ̯l/', 'електронний лист', 'Schreib mir eine E-Mail.', 'Напиши мені листа.', plural: 'die E-Mails'),
    Word('internet', 'das Internet', '/das ˈɪntɐˌnɛt/', 'інтернет', 'Das Internet funktioniert nicht.', 'Інтернет не працює.'),
  ]),
  WordGroup('travel', 'Подорожі', level: 'A1', [
    Word('zug', 'der Zug', '/dɛɐ̯ ˈtsuːk/', 'потяг', 'Der Zug hat Verspätung.', 'Потяг запізнюється.', tip: _z, plural: 'die Züge'),
    Word('flugzeug', 'das Flugzeug', '/das ˈfluːktsɔʏ̯k/', 'літак', 'Das Flugzeug fliegt nach Kyjiw.', 'Літак летить до Києва.', tip: _eu, plural: 'die Flugzeuge'),
    Word('fahrkarte', 'die Fahrkarte', '/diː ˈfaːɐ̯kaɐ̯tə/', 'квиток', 'Wo kann ich eine Fahrkarte kaufen?', 'Де можна купити квиток?', tip: _h, plural: 'die Fahrkarten'),
    Word('koffer', 'der Koffer', '/dɛɐ̯ ˈkɔfɐ/', 'валіза', 'Mein Koffer ist schwer.', 'Моя валіза важка.', tip: _er, plural: 'die Koffer'),
    Word('pass', 'der Pass', '/dɛɐ̯ ˈpas/', 'паспорт', 'Hier ist mein Pass.', 'Ось мій паспорт.', tip: _short, plural: 'die Pässe'),
    Word('hotel', 'das Hotel', '/das hoˈtɛl/', 'готель', 'Das Hotel ist am Bahnhof.', 'Готель біля вокзалу.', plural: 'die Hotels'),
    Word('reise', 'die Reise', '/diː ˈʁaɪ̯zə/', 'подорож', 'Gute Reise!', 'Щасливої дороги!', tip: _s, plural: 'die Reisen'),
  ]),
  WordGroup('describe2', 'Опис 2', level: 'A1', [
    Word('schnell', 'schnell', '/ˈʃnɛl/', 'швидкий', 'Mein Opa fährt sehr schnell.', 'Мій дідусь їздить дуже швидко.', tip: _sch),
    Word('langsam', 'langsam', '/ˈlaŋzaːm/', 'повільний', 'Bitte sprechen Sie langsam.', 'Говоріть, будь ласка, повільно.', tip: _ng),
    Word('teuer', 'teuer', '/ˈtɔʏ̯ɐ/', 'дорогий', 'Das Hotel ist zu teuer.', 'Готель надто дорогий.', tip: _eu),
    Word('billig', 'billig', '/ˈbɪlɪç/', 'дешевий', 'Der Apfel ist billig.', 'Яблуко дешеве.', tip: _ich),
    Word('leicht', 'leicht', '/ˈlaɪ̯çt/', 'легкий', 'Deutsch ist nicht leicht.', 'Німецька не легка.', tip: _ich),
    Word('schwer', 'schwer', '/ˈʃveːɐ̯/', 'важкий', 'Der Koffer ist schwer.', 'Валіза важка.', tip: _er),
    Word('muede', 'müde', '/ˈmyːdə/', 'втомлений', 'Ich bin sehr müde.', 'Я дуже втомився.', tip: _ue),
  ]),
  WordGroup('places', 'Місця', level: 'A1', [
    Word('apotheke', 'die Apotheke', '/diː apoˈteːkə/', 'аптека', 'Die Apotheke ist um die Ecke.', 'Аптека за рогом.', tip: _eEnd, plural: 'die Apotheken'),
    Word('bank', 'die Bank', '/diː ˈbaŋk/', 'банк', 'Ich gehe zur Bank.', 'Я йду в банк.', plural: 'die Banken'),
    Word('schule', 'die Schule', '/diː ˈʃuːlə/', 'школа', 'Mein Sohn geht zur Schule.', 'Мій син ходить до школи.', tip: _sch, plural: 'die Schulen'),
    Word('krankenhaus', 'das Krankenhaus', '/das ˈkʁaŋkənˌhaʊ̯s/', 'лікарня', 'Das Krankenhaus ist groß.', 'Лікарня велика.', tip: _auEu, plural: 'die Krankenhäuser'),
    Word('supermarkt', 'der Supermarkt', '/dɛɐ̯ ˈzuːpɐˌmaɐ̯kt/', 'супермаркет', 'Ich kaufe Milch im Supermarkt.', 'Я купую молоко в супермаркеті.', tip: _s, plural: 'die Supermärkte'),
    Word('post', 'die Post', '/diː ˈpɔst/', 'пошта', 'Die Post ist bis sechs Uhr offen.', 'Пошта відчинена до шостої.'),
    Word('amt', 'das Amt', '/das ˈamt/', 'установа, відомство', 'Ich habe einen Termin beim Amt.', 'У мене запис в установі.', plural: 'die Ämter'),
  ]),
  WordGroup('things', 'Речі', level: 'A1', [
    Word('schluessel', 'der Schlüssel', '/dɛɐ̯ ˈʃlʏsəl/', 'ключ', 'Wo ist mein Schlüssel?', 'Де мій ключ?', tip: _ue, plural: 'die Schlüssel'),
    Word('tasche', 'die Tasche', '/diː ˈtaʃə/', 'сумка', 'Die Tasche ist leer.', 'Сумка порожня.', tip: _sch, plural: 'die Taschen'),
    Word('geld', 'das Geld', '/das ˈɡɛlt/', 'гроші', 'Ich habe kein Geld dabei.', 'У мене немає з собою грошей.', tip: _final),
    Word('brille', 'die Brille', '/diː ˈbʁɪlə/', 'окуляри', 'Ohne Brille sehe ich nichts.', 'Без окулярів я нічого не бачу.', tip: _short, plural: 'die Brillen'),
    Word('buch', 'das Buch', '/das ˈbuːx/', 'книжка', 'Das Buch ist spannend.', 'Книжка цікава.', tip: _ach, plural: 'die Bücher'),
    Word('stift', 'der Stift', '/dɛɐ̯ ˈʃtɪft/', 'ручка, олівець', 'Hast du einen Stift?', 'У тебе є ручка?', tip: _sp, plural: 'die Stifte'),
    Word('flasche', 'die Flasche', '/diː ˈflaʃə/', 'пляшка', 'Eine Flasche Wasser, bitte.', 'Пляшку води, будь ласка.', tip: _sch, plural: 'die Flaschen'),
  ]),
];
