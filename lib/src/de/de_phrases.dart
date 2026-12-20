/// «Речення та діалоги» для Vymova DE (рівень 0 і A1 частина 1).
///
/// Озвучка assets/audio_de/p_ID.ogg (tools/de/make_audio_de.py):
/// твої репліки й речення читає Eva, співрозмовника (partner: true) — Thorsten.
library;

import '../phrases.dart';

const deSentenceSets = <Talk>[
  // ---------- Рівень 0 ----------
  Talk(
    'ds0_zoo',
    'Смішні тварини',
    'Тварини роблять дивні речі',
    level: '0',
    groups: ['animals', 'colours', 'actions'],
    [
      Say('ds0_zoo1', 'Die Katze ist schwarz.', 'Кішка чорна.'),
      Say('ds0_zoo2', 'Mein Hund kann singen.', 'Мій собака вміє співати.'),
      Say('ds0_zoo3', 'Die Maus isst Käse.', 'Миша їсть сир.'),
      Say('ds0_zoo4', 'Das Pferd schläft im Bett.', 'Кінь спить у ліжку.'),
      Say('ds0_zoo5', 'Der Fisch trinkt Milch.', 'Риба п\'є молоко.'),
      Say('ds0_zoo6', 'Ein weißer Vogel liest.', 'Білий птах читає.'),
    ],
  ),
  Talk(
    'ds0_home',
    'Вдома',
    'Сім\'я, їжа і дім',
    level: '0',
    groups: ['home', 'family', 'food'],
    [
      Say('ds0_home1', 'Meine Mutter ist zu Hause.', 'Моя мама вдома.'),
      Say('ds0_home2', 'Die Tür ist rot.', 'Двері червоні.'),
      Say(
        'ds0_home3',
        'Mein Bruder isst einen Apfel.',
        'Мій брат їсть яблуко.',
      ),
      Say('ds0_home4', 'Der Vater trinkt Wasser.', 'Тато п\'є воду.'),
      Say('ds0_home5', 'Das Kind schläft.', 'Дитина спить.'),
      Say(
        'ds0_home6',
        'Der Käse liegt auf dem Stuhl.',
        'Сир лежить на стільці.',
      ),
    ],
  ),
  Talk(
    'ds0_city',
    'У місті',
    'Вулиця, парк і вокзал',
    level: '0',
    groups: ['city', 'describe'],
    [
      Say('ds0_city1', 'Der Bus ist neu.', 'Автобус новий.'),
      Say('ds0_city2', 'Der Park ist schön.', 'Парк гарний.'),
      Say('ds0_city3', 'Der Bahnhof ist groß.', 'Вокзал великий.'),
      Say('ds0_city4', 'Das Auto ist alt.', 'Машина стара.'),
      Say('ds0_city5', 'Der Laden ist klein.', 'Крамниця маленька.'),
      Say('ds0_city6', 'Die Straße ist lang.', 'Вулиця довга.'),
    ],
  ),
  // ---------- Рівень A1 ----------
  Talk(
    'ds1_me',
    'Про себе',
    'Розповідаєш, хто ти',
    level: 'A1',
    groups: ['verbs', 'polite', 'jobs'],
    [
      Say('ds1_me1', 'Ich heiße Olena.', 'Мене звати Олена.'),
      Say('ds1_me2', 'Ich komme aus der Ukraine.', 'Я з України.'),
      Say('ds1_me3', 'Ich wohne in Berlin.', 'Я живу в Берліні.'),
      Say(
        'ds1_me4',
        'Ich bin Lehrerin von Beruf.',
        'За професією я вчителька.',
      ),
      Say(
        'ds1_me5',
        'Ich spreche ein bisschen Deutsch.',
        'Я трохи говорю німецькою.',
      ),
      Say('ds1_me6', 'Ich lerne jeden Tag.', 'Я вчуся щодня.'),
    ],
  ),
  Talk(
    'ds1_day',
    'Мій день',
    'Час, погода і плани',
    level: 'A1',
    groups: ['time', 'weather', 'numbers'],
    [
      Say('ds1_day1', 'Heute ist es kalt.', 'Сьогодні холодно.'),
      Say('ds1_day2', 'Ich stehe um sieben Uhr auf.', 'Я встаю о сьомій.'),
      Say('ds1_day3', 'Der Bus kommt um acht.', 'Автобус приходить о восьмій.'),
      Say('ds1_day4', 'Ich arbeite bis fünf Uhr.', 'Я працюю до п\'ятої.'),
      Say('ds1_day5', 'Morgen scheint die Sonne.', 'Завтра світитиме сонце.'),
      Say('ds1_day6', 'Am Abend lese ich ein Buch.', 'Увечері я читаю книжку.'),
    ],
  ),
  Talk(
    'ds1_city',
    'Справи в місті',
    'Аптека, банк і пошта',
    level: 'A1',
    groups: ['places', 'things', 'verbs2'],
    [
      Say('ds1_city1', 'Ich muss zur Apotheke.', 'Мені треба в аптеку.'),
      Say('ds1_city2', 'Die Bank ist neben der Post.', 'Банк поруч із поштою.'),
      Say(
        'ds1_city3',
        'Ich kaufe Brot im Supermarkt.',
        'Я купую хліб у супермаркеті.',
      ),
      Say('ds1_city4', 'Wo ist mein Schlüssel?', 'Де мій ключ?'),
      Say(
        'ds1_city5',
        'Ich habe einen Termin beim Amt.',
        'У мене запис в установі.',
      ),
      Say('ds1_city6', 'Das Krankenhaus ist nicht weit.', 'Лікарня недалеко.'),
    ],
  ),
];

const deDialogues = <Talk>[
  // ---------- Рівень 0 ----------
  Talk(
    'dd0_meet',
    'Знайомство',
    'Ти знайомишся з Томасом',
    level: '0',
    groups: ['animals', 'describe', 'family'],
    isDialogue: true,
    [
      Say(
        'dd0_meet1',
        'Hallo! Ich bin Thomas.',
        'Привіт! Я Томас.',
        partner: true,
      ),
      Say(
        'dd0_meet2',
        'Hallo, Thomas! Ich bin Anna.',
        'Привіт, Томасе! Я Анна.',
      ),
      Say('dd0_meet3', 'Hast du eine Katze?', 'У тебе є кішка?', partner: true),
      Say('dd0_meet4', 'Nein, ich habe einen Hund.', 'Ні, у мене собака.'),
      Say(
        'dd0_meet5',
        'Ist dein Hund groß?',
        'Твій собака великий?',
        partner: true,
      ),
      Say(
        'dd0_meet6',
        'Nein, er ist klein und alt.',
        'Ні, він маленький і старий.',
      ),
    ],
  ),
  Talk(
    'dd0_food',
    'Сніданок',
    'Мама питає, що ти будеш',
    level: '0',
    groups: ['food', 'family'],
    isDialogue: true,
    [
      Say('dd0_food1', 'Möchtest du ein Ei?', 'Хочеш яйце?', partner: true),
      Say('dd0_food2', 'Ja, bitte. Und Brot.', 'Так, будь ласка. І хліб.'),
      Say('dd0_food3', 'Milch oder Wasser?', 'Молоко чи воду?', partner: true),
      Say('dd0_food4', 'Milch, bitte.', 'Молоко, будь ласка.'),
      Say('dd0_food5', 'Hier ist auch Käse.', 'Ось іще сир.', partner: true),
      Say('dd0_food6', 'Danke, Mama!', 'Дякую, мамо!'),
    ],
  ),
  // ---------- Рівень A1 ----------
  Talk(
    'dd1_cafe',
    'У пекарні',
    'Купуєш булочки й каву',
    level: 'A1',
    groups: ['cafe', 'polite', 'numbers'],
    isDialogue: true,
    [
      Say(
        'dd1_cafe1',
        'Guten Morgen! Was möchten Sie?',
        'Доброго ранку! Що бажаєте?',
        partner: true,
      ),
      Say('dd1_cafe2', 'Zwei Brötchen, bitte.', 'Дві булочки, будь ласка.'),
      Say('dd1_cafe3', 'Sonst noch etwas?', 'Ще щось?', partner: true),
      Say('dd1_cafe4', 'Einen Kaffee mit Milch.', 'Каву з молоком.'),
      Say(
        'dd1_cafe5',
        'Zum Mitnehmen oder hier?',
        'З собою чи тут?',
        partner: true,
      ),
      Say('dd1_cafe6', 'Zum Mitnehmen, bitte.', 'З собою, будь ласка.'),
      Say(
        'dd1_cafe7',
        'Das macht vier Euro zehn.',
        'З вас чотири євро десять.',
        partner: true,
      ),
      Say(
        'dd1_cafe8',
        'Hier, bitte. Danke schön!',
        'Ось, будь ласка. Щиро дякую!',
      ),
    ],
  ),
  Talk(
    'dd1_station',
    'На вокзалі',
    'Питаєш про потяг до Мюнхена',
    level: 'A1',
    groups: ['travel', 'questions', 'time'],
    isDialogue: true,
    [
      Say(
        'dd1_station1',
        'Entschuldigung, wann fährt der Zug nach München?',
        'Вибачте, коли відходить потяг до Мюнхена?',
      ),
      Say(
        'dd1_station2',
        'Um zehn Uhr, von Gleis drei.',
        'О десятій, з третьої колії.',
        partner: true,
      ),
      Say(
        'dd1_station3',
        'Wo kann ich eine Fahrkarte kaufen?',
        'Де можна купити квиток?',
      ),
      Say(
        'dd1_station4',
        'Am Automaten oder in der App.',
        'В автоматі або в застосунку.',
        partner: true,
      ),
      Say('dd1_station5', 'Hat der Zug Verspätung?', 'Потяг запізнюється?'),
      Say(
        'dd1_station6',
        'Ja, leider fünf Minuten.',
        'Так, на жаль, на п\'ять хвилин.',
        partner: true,
      ),
      Say('dd1_station7', 'Danke für die Hilfe!', 'Дякую за допомогу!'),
    ],
  ),
  Talk(
    'dd1_pharmacy',
    'В аптеці',
    'Болить голова',
    level: 'A1',
    groups: ['body', 'places', 'polite'],
    isDialogue: true,
    [
      Say(
        'dd1_pharmacy1',
        'Guten Tag! Wie kann ich helfen?',
        'Добрий день! Чим можу допомогти?',
        partner: true,
      ),
      Say('dd1_pharmacy2', 'Ich habe Kopfschmerzen.', 'У мене болить голова.'),
      Say('dd1_pharmacy3', 'Seit wann?', 'Відколи?', partner: true),
      Say('dd1_pharmacy4', 'Seit gestern.', 'З учора.'),
      Say(
        'dd1_pharmacy5',
        'Nehmen Sie diese Tabletten. Zwei pro Tag.',
        'Приймайте ці таблетки. Дві на день.',
        partner: true,
      ),
      Say(
        'dd1_pharmacy6',
        'Danke. Was kostet das?',
        'Дякую. Скільки це коштує?',
      ),
      Say(
        'dd1_pharmacy7',
        'Fünf Euro, bitte.',
        'П\'ять євро, будь ласка.',
        partner: true,
      ),
    ],
  ),
  Talk(
    'dd1_amt',
    'В установі',
    'Ти прийшов на запис',
    level: 'A1',
    groups: ['places', 'things', 'verbs'],
    isDialogue: true,
    [
      Say(
        'dd1_amt1',
        'Guten Tag! Haben Sie einen Termin?',
        'Добрий день! У вас є запис?',
        partner: true,
      ),
      Say('dd1_amt2', 'Ja, um neun Uhr.', 'Так, на дев\'яту.'),
      Say('dd1_amt3', 'Wie ist Ihr Name?', 'Як ваше прізвище?', partner: true),
      Say('dd1_amt4', 'Mein Name ist Kovalenko.', 'Моє прізвище Коваленко.'),
      Say(
        'dd1_amt5',
        'Haben Sie Ihren Pass dabei?',
        'Паспорт маєте з собою?',
        partner: true,
      ),
      Say('dd1_amt6', 'Ja, hier ist mein Pass.', 'Так, ось мій паспорт.'),
      Say(
        'dd1_amt7',
        'Danke. Bitte warten Sie hier.',
        'Дякую. Зачекайте тут, будь ласка.',
        partner: true,
      ),
      Say('dd1_amt8', 'Gut, danke.', 'Добре, дякую.'),
    ],
  ),
];
