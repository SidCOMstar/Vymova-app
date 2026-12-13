/// Розділ «Речення та діалоги»: цілі фрази, які кажуть уголос.
///
/// Кожна фраза має свій id і озвучку assets/audio/`p_<id>.ogg`.
/// tools/kokoro/run.bat сам читає цей файл: репліки співрозмовника
/// (partner: true) озвучує чоловічий голос, усе інше голос bf_emma.
library;

class Say {
  const Say(this.id, this.en, this.uk, {this.partner = false});

  final String id;
  final String en;
  final String uk;

  /// Репліка співрозмовника в діалозі (за замовчуванням говориш ти).
  final bool partner;

  String get asset => 'assets/audio/p_$id.ogg';
}

/// Набір речень або діалог.
class Talk {
  const Talk(
    this.id,
    this.title,
    this.about,
    this.lines, {
    required this.level,
    required this.groups,
    this.isDialogue = false,
    this.part = 1,
  });

  final String id;
  final String title;

  /// Ситуація, коротко українською.
  final String about;
  final List<Say> lines;

  /// Id рівня з words.dart.
  final String level;

  /// Групи слів, на яких побудовані фрази.
  final List<String> groups;
  final bool isDialogue;

  /// Частина рівня, як у [WordGroup.part].
  final int part;
}

const sentenceSets = <Talk>[
  // ---------- Рівень 0 ----------
  Talk(
    's0_zoo',
    'Смішні тварини',
    'Тварини роблять дивні речі',
    level: '0',
    groups: ['animals', 'colours', 'actions'],
    [
      Say('s0_zoo1', 'The cat is black.', 'Кіт чорний.'),
      Say('s0_zoo2', 'My dog can sing.', 'Мій собака вміє співати.'),
      Say('s0_zoo3', 'A green frog eats bread.', 'Зелена жаба їсть хліб.'),
      Say(
        's0_zoo4',
        'The horse sleeps in my bed.',
        'Кінь спить у моєму ліжку.',
      ),
      Say('s0_zoo5', 'The fish drinks milk.', 'Риба п\'є молоко.'),
      Say('s0_zoo6', 'A white bird reads a book.', 'Білий птах читає книжку.'),
    ],
  ),
  Talk(
    's0_home',
    'Вдома',
    'Сім\'я, їжа і дім',
    level: '0',
    groups: ['home', 'family', 'food'],
    [
      Say('s0_home1', 'My mother is at home.', 'Моя мама вдома.'),
      Say('s0_home2', 'The door is red.', 'Двері червоні.'),
      Say('s0_home3', 'My brother eats an apple.', 'Мій брат їсть яблуко.'),
      Say('s0_home4', 'Father drinks hot tea.', 'Тато п\'є гарячий чай.'),
      Say(
        's0_home5',
        'The baby sleeps in a small bed.',
        'Малюк спить у маленькому ліжку.',
      ),
      Say('s0_home6', 'The cheese is on the chair.', 'Сир лежить на стільці.'),
    ],
  ),
  Talk(
    's0_city',
    'У місті',
    'Вулиця, парк і школа',
    level: '0',
    groups: ['city', 'describe', 'family'],
    [
      Say('s0_city1', 'The bus is fast.', 'Автобус швидкий.'),
      Say('s0_city2', 'I run in the park.', 'Я бігаю в парку.'),
      Say('s0_city3', 'My school is big.', 'Моя школа велика.'),
      Say('s0_city4', 'The shop is on this street.', 'Магазин на цій вулиці.'),
      Say(
        's0_city5',
        'The yellow car is very small.',
        'Жовта машина дуже маленька.',
      ),
      Say('s0_city6', 'My friend is happy.', 'Мій друг щасливий.'),
    ],
  ),
  Talk(
    's0_fun',
    'Дивні речення',
    'Смішне легше запам\'ятати',
    level: '0',
    groups: ['food', 'animals', 'describe', 'actions'],
    [
      Say('s0_fun1', 'The cold egg can sing.', 'Холодне яйце вміє співати.'),
      Say('s0_fun2', 'A happy horse drinks tea.', 'Щасливий кінь п\'є чай.'),
      Say('s0_fun3', 'The frog is my best friend.', 'Жаба мій найкращий друг.'),
      Say('s0_fun4', 'I think the fish is hot.', 'Я думаю, риба гаряча.'),
      Say(
        's0_fun5',
        'The blue dog runs to school.',
        'Синій пес біжить до школи.',
      ),
      Say('s0_fun6', 'My sister eats the window.', 'Моя сестра їсть вікно.'),
    ],
  ),

  // ---------- Рівень A1 ----------
  Talk(
    's1_day',
    'Мій день',
    'Час, числа і дії',
    level: 'A1',
    groups: ['time', 'numbers', 'verbs'],
    [
      Say('s1_day1', 'I work every day.', 'Я працюю щодня.'),
      Say('s1_day2', 'Today I go to the park.', 'Сьогодні я йду в парк.'),
      Say('s1_day3', 'In the morning I drink coffee.', 'Зранку я п\'ю каву.'),
      Say(
        's1_day4',
        'I have two cats and one dog.',
        'У мене два коти й один собака.',
      ),
      Say(
        's1_day5',
        'My cat sleeps ten hours a day.',
        'Мій кіт спить десять годин на день.',
      ),
      Say('s1_day6', 'See you tomorrow!', 'Побачимось завтра!'),
    ],
  ),
  Talk(
    's1_people',
    'Люди',
    'Професії, тіло і одяг',
    level: 'A1',
    groups: ['jobs', 'body', 'clothes', 'describe2'],
    [
      Say('s1_people1', 'My sister is a doctor.', 'Моя сестра лікарка.'),
      Say(
        's1_people2',
        'The teacher has long hair.',
        'У вчительки довге волосся.',
      ),
      Say('s1_people3', 'I am a programmer.', 'Я програміст.'),
      Say(
        's1_people4',
        'The cook has a new white shirt.',
        'У кухаря нова біла сорочка.',
      ),
      Say(
        's1_people5',
        'My shoes are old, but good.',
        'Мої черевики старі, але добрі.',
      ),
      Say(
        's1_people6',
        'The driver wears a big hat.',
        'Водій носить великий капелюх.',
      ),
    ],
  ),
  Talk(
    's1_ask',
    'Питання',
    'Найчастіші питання',
    level: 'A1',
    groups: ['questions', 'polite'],
    [
      Say('s1_ask1', 'What is your name?', 'Як тебе звати?'),
      Say('s1_ask2', 'Where is the bank?', 'Де банк?'),
      Say('s1_ask3', 'How are you today?', 'Як ти сьогодні?'),
      Say('s1_ask4', 'Who is your teacher?', 'Хто твій учитель?'),
      Say('s1_ask5', 'When does the train come?', 'Коли приходить потяг?'),
      Say('s1_ask6', 'Why is the cat on the table?', 'Чому кіт на столі?'),
    ],
  ),
  Talk(
    's1_work',
    'На роботі',
    'Комп\'ютер і офіс',
    level: 'A1',
    groups: ['computer', 'places', 'verbs2'],
    [
      Say('s1_work1', 'I write an email.', 'Я пишу імейл.'),
      Say('s1_work2', 'The computer is in the office.', 'Комп\'ютер в офісі.'),
      Say('s1_work3', 'Please open the file.', 'Будь ласка, відкрий файл.'),
      Say(
        's1_work4',
        'My phone has a big screen.',
        'У мого телефона великий екран.',
      ),
      Say('s1_work5', 'My password is very long.', 'Мій пароль дуже довгий.'),
      Say(
        's1_work6',
        'The cat sits on my keyboard.',
        'Кіт сидить на моїй клавіатурі.',
      ),
    ],
  ),
  Talk(
    's1_fun',
    'Дивні речення 2',
    'Смішне легше запам\'ятати',
    level: 'A1',
    groups: ['travel', 'things', 'cafe', 'jobs'],
    [
      Say(
        's1_fun1',
        'The horse buys a ticket for the train.',
        'Кінь купує квиток на потяг.',
      ),
      Say(
        's1_fun2',
        'My dog speaks English.',
        'Мій собака говорить англійською.',
      ),
      Say('s1_fun3', 'A frog works in the bank.', 'Жаба працює в банку.'),
      Say('s1_fun4', 'The cake is in my coat.', 'Торт у моєму пальті.'),
      Say('s1_fun5', 'The clock sleeps at night.', 'Годинник спить уночі.'),
      Say(
        's1_fun6',
        'My cat writes emails at night.',
        'Мій кіт пише імейли вночі.',
      ),
    ],
  ),
  // ---------- Рівень A1, частина 2 ----------
  Talk(
    's1b_week',
    'Мій тиждень',
    'Дні тижня і що я роблю',
    level: 'A1',
    part: 2,
    groups: ['days', 'time2', 'verbs4'],
    [
      Say(
        's1b_week1',
        'On Monday I start work at nine.',
        'У понеділок я починаю роботу о дев\'ятій.',
      ),
      Say(
        's1b_week2',
        'On Tuesday I learn English.',
        'У вівторок я вчу англійську.',
      ),
      Say(
        's1b_week3',
        'On Wednesday I finish work late.',
        'У середу я закінчую роботу пізно.',
      ),
      Say(
        's1b_week4',
        'On Friday evening I go to a party.',
        'У п\'ятницю ввечері я йду на вечірку.',
      ),
      Say(
        's1b_week5',
        'On Saturday I sleep until lunch.',
        'У суботу я сплю до обіду.',
      ),
      Say(
        's1b_week6',
        'On Sunday I wash my car.',
        'У неділю я мию свою машину.',
      ),
    ],
  ),
  Talk(
    's1b_kitchen',
    'На кухні',
    'Їжа, посуд і холодильник',
    level: 'A1',
    part: 2,
    groups: ['breakfast', 'kitchen', 'fruit'],
    [
      Say(
        's1b_kitchen1',
        'The butter is in the fridge.',
        'Масло в холодильнику.',
      ),
      Say(
        's1b_kitchen2',
        'I eat my soup with a big spoon.',
        'Я їм суп великою ложкою.',
      ),
      Say(
        's1b_kitchen3',
        'Put the plate on the table, please.',
        'Поклади тарілку на стіл, будь ласка.',
      ),
      Say(
        's1b_kitchen4',
        'My cat drinks milk from a glass.',
        'Мій кіт п\'є молоко зі склянки.',
      ),
      Say(
        's1b_kitchen5',
        'We have potatoes and carrots for dinner.',
        'На вечерю в нас картопля і морква.',
      ),
      Say(
        's1b_kitchen6',
        'A banana and an orange for breakfast.',
        'Банан і апельсин на сніданок.',
      ),
    ],
  ),
  Talk(
    's1b_family',
    'Моя родина',
    'Хто є хто в сім\'ї',
    level: 'A1',
    part: 2,
    groups: ['family2', 'people', 'describe4'],
    [
      Say(
        's1b_family1',
        'My husband is tall and strong.',
        'Мій чоловік високий і сильний.',
      ),
      Say(
        's1b_family2',
        'My wife is very clever.',
        'Моя дружина дуже розумна.',
      ),
      Say('s1b_family3', 'My son is a funny boy.', 'Мій син смішний хлопчик.'),
      Say(
        's1b_family4',
        'My daughter is a quiet girl.',
        'Моя донька тиха дівчинка.',
      ),
      Say(
        's1b_family5',
        'My uncle and aunt have a farm.',
        'У мого дядька і тітки є ферма.',
      ),
      Say(
        's1b_family6',
        'My grandmother is a beautiful woman.',
        'Моя бабуся красива жінка.',
      ),
    ],
  ),
  Talk(
    's1b_farm',
    'На фермі',
    'Тварини роблять дивні речі',
    level: 'A1',
    part: 2,
    groups: ['animals2', 'verbs3', 'numbers2'],
    [
      Say(
        's1b_farm1',
        'Six cows dance in the rain.',
        'Шість корів танцюють під дощем.',
      ),
      Say('s1b_farm2', 'The pig plays the guitar.', 'Свиня грає на гітарі.'),
      Say(
        's1b_farm3',
        'Eight sheep wait for the bus.',
        'Вісім овець чекають на автобус.',
      ),
      Say('s1b_farm4', 'The chicken sells eggs.', 'Курка продає яйця.'),
      Say(
        's1b_farm5',
        'A rabbit can jump very high.',
        'Кролик уміє дуже високо стрибати.',
      ),
      Say('s1b_farm6', 'The duck helps the mouse.', 'Качка допомагає миші.'),
    ],
  ),
  Talk(
    's1b_school',
    'На уроці',
    'Школа, слова і питання',
    level: 'A1',
    part: 2,
    groups: ['school', 'verbs4', 'body2'],
    [
      Say('s1b_school1', 'I have a question.', 'У мене є питання.'),
      Say('s1b_school2', 'What does this word mean?', 'Що означає це слово?'),
      Say('s1b_school3', 'I do not understand.', 'Я не розумію.'),
      Say(
        's1b_school4',
        'Please write it on the board.',
        'Будь ласка, напиши це на дошці.',
      ),
      Say('s1b_school5', 'I forgot my homework.', 'Я забув домашнє завдання.'),
      Say(
        's1b_school6',
        'The lesson starts in an hour.',
        'Урок починається за годину.',
      ),
    ],
  ),
  Talk(
    's1b_home',
    'Мій дім',
    'Кімнати і пори року',
    level: 'A1',
    part: 2,
    groups: ['rooms', 'seasons', 'time2'],
    [
      Say(
        's1b_home1',
        'My bedroom has a big window.',
        'У моїй спальні велике вікно.',
      ),
      Say(
        's1b_home2',
        'The bathroom is up the stairs.',
        'Ванна кімната нагорі.',
      ),
      Say(
        's1b_home3',
        'In winter I sit on the sofa.',
        'Узимку я сиджу на дивані.',
      ),
      Say(
        's1b_home4',
        'In summer we eat in the garden.',
        'Улітку ми їмо в саду.',
      ),
      Say(
        's1b_home5',
        'There is a lamp on the floor.',
        'На підлозі стоїть лампа.',
      ),
      Say(
        's1b_home6',
        'Yesterday I painted the wall.',
        'Учора я пофарбував стіну.',
      ),
    ],
  ),
  // ---------- Рівень A2 ----------
  Talk(
    's2_yesterday',
    'Мій учорашній день',
    'Розповідь у минулому часі',
    level: 'A2',
    groups: ['past', 'past2', 'things'],
    [
      Say(
        's2_yesterday1',
        'Yesterday I went to the shop.',
        'Учора я ходив у магазин.',
      ),
      Say(
        's2_yesterday2',
        'I bought milk, bread and a hat for my cat.',
        'Я купив молоко, хліб і капелюх для кота.',
      ),
      Say(
        's2_yesterday3',
        'Then I met an old friend.',
        'Потім я зустрів старого друга.',
      ),
      Say(
        's2_yesterday4',
        'He told me a very funny story.',
        'Він розповів мені дуже смішну історію.',
      ),
      Say(
        's2_yesterday5',
        'I came home late and I was tired.',
        'Я прийшов додому пізно і був утомлений.',
      ),
      Say(
        's2_yesterday6',
        'I found my phone in the fridge.',
        'Я знайшов свій телефон у холодильнику.',
      ),
    ],
  ),
  Talk(
    's2_health',
    'Як я почуваюся',
    'Здоров\'я і почуття',
    level: 'A2',
    groups: ['health', 'feelings'],
    [
      Say('s2_health1', 'I feel ill today.', 'Сьогодні я почуваюся хворим.'),
      Say(
        's2_health2',
        'I have a headache and a pain in my back.',
        'У мене болить голова і спина.',
      ),
      Say(
        's2_health3',
        'I was very tired yesterday.',
        'Учора я був дуже втомлений.',
      ),
      Say(
        's2_health4',
        'The doctor gave me some medicine.',
        'Лікар дав мені ліки.',
      ),
      Say(
        's2_health5',
        'I am worried about my test.',
        'Я хвилююся через свій тест.',
      ),
      Say(
        's2_health6',
        'Now I am healthy and happy.',
        'Тепер я здоровий і щасливий.',
      ),
    ],
  ),
  Talk(
    's2_compare',
    'Порівняння',
    'Дешевше, цікавіше, важливіше',
    level: 'A2',
    groups: ['describe3', 'shopping', 'linkers'],
    [
      Say(
        's2_compare1',
        'This phone is cheaper than that one.',
        'Цей телефон дешевший за той.',
      ),
      Say(
        's2_compare2',
        'My cat is more dangerous than my dog.',
        'Мій кіт небезпечніший за мого собаку.',
      ),
      Say(
        's2_compare3',
        'English is easy, but pronunciation is difficult.',
        'Англійська легка, але вимова складна.',
      ),
      Say(
        's2_compare4',
        'Coffee here is more expensive than in Kyiv.',
        'Кава тут дорожча, ніж у Києві.',
      ),
      Say(
        's2_compare5',
        'Sleep is more important than work.',
        'Сон важливіший за роботу.',
      ),
      Say(
        's2_compare6',
        'I always buy the same bread because it is cheap.',
        'Я завжди купую той самий хліб, бо він дешевий.',
      ),
    ],
  ),
  Talk(
    's2_code',
    'Мій код',
    'Перші речення про програмування',
    level: 'A2',
    groups: ['it_basic', 'it_code', 'ai_docs'],
    [
      Say(
        's2_code1',
        'I write code on my old laptop.',
        'Я пишу код на своєму старому ноутбуці.',
      ),
      Say(
        's2_code2',
        'There is a bug in my program.',
        'У моїй програмі є баг.',
      ),
      Say(
        's2_code3',
        'The error says: file not found.',
        'Помилка каже: файл не знайдено.',
      ),
      Say(
        's2_code4',
        'I asked the AI model for help.',
        'Я попросив модель ШІ допомогти.',
      ),
      Say(
        's2_code5',
        'The answer was long, but it was useful.',
        'Відповідь була довга, але корисна.',
      ),
      Say(
        's2_code6',
        'I saved the file and installed the new version.',
        'Я зберіг файл і встановив нову версію.',
      ),
    ],
  ),
  Talk(
    's2_docs',
    'Читаю документацію',
    'Типові фрази з інструкцій',
    level: 'A2',
    groups: ['ai_docs', 'it_code', 'it_basic'],
    [
      Say(
        's2_docs1',
        'Download the app from the website.',
        'Завантаж застосунок із сайту.',
      ),
      Say(
        's2_docs2',
        'Install the new version on your laptop.',
        'Встанови нову версію на ноутбук.',
      ),
      Say('s2_docs3', 'Follow these steps.', 'Виконай ці кроки.'),
      Say(
        's2_docs4',
        'Look at the example below.',
        'Подивись на приклад нижче.',
      ),
      Say(
        's2_docs5',
        'Save the file before you close the program.',
        'Збережи файл, перш ніж закрити програму.',
      ),
      Say(
        's2_docs6',
        'The user can delete the data.',
        'Користувач може видалити дані.',
      ),
    ],
  ),
  Talk(
    's2_fun',
    'Дивні історії',
    'Смішне легше запам\'ятати',
    level: 'A2',
    groups: ['past', 'transport', 'nature', 'sport'],
    [
      Say(
        's2_fun1',
        'My luggage went on holiday without me.',
        'Мій багаж поїхав у відпустку без мене.',
      ),
      Say(
        's2_fun2',
        'The fish won a football game.',
        'Риба виграла футбольний матч.',
      ),
      Say(
        's2_fun3',
        'I saw a horse at the airport.',
        'Я побачив коня в аеропорту.',
      ),
      Say(
        's2_fun4',
        'My grandmother swam across the sea.',
        'Моя бабуся перепливла море.',
      ),
      Say(
        's2_fun5',
        'The dog bought a guitar and started a band.',
        'Собака купив гітару і заснував гурт.',
      ),
      Say(
        's2_fun6',
        'A frog was my boss for one day.',
        'Жаба була моїм начальником один день.',
      ),
    ],
  ),
  // ---------- Рівень B1 ----------
  Talk(
    's3_experience',
    'Мій досвід',
    'Що ти вже робив у житті (have done)',
    level: 'B1',
    groups: ['perfect', 'travel2'],
    [
      Say(
        's3_experience1',
        'I have never been abroad, but I have seen many films about Paris.',
        'Я ніколи не був за кордоном, але бачив багато фільмів про Париж.',
      ),
      Say(
        's3_experience2',
        'Have you ever eaten a frog?',
        'Ти коли-небудь їв жабу?',
      ),
      Say(
        's3_experience3',
        'I have just finished my first online course.',
        'Я щойно закінчив свій перший онлайн-курс.',
      ),
      Say(
        's3_experience4',
        'I have not found my passport yet.',
        'Я ще не знайшов свій паспорт.',
      ),
      Say(
        's3_experience5',
        'She has already visited ten countries this year.',
        'Цього року вона вже побувала в десяти країнах.',
      ),
      Say(
        's3_experience6',
        'We have known each other since school.',
        'Ми знайомі ще зі школи.',
      ),
    ],
  ),
  Talk(
    's3_opinion',
    'Моя думка',
    'Кажемо, що думаємо, і погоджуємося чи ні',
    level: 'B1',
    groups: ['opinion', 'linkers2'],
    [
      Say(
        's3_opinion1',
        'In my opinion, working from home is better.',
        'На мою думку, працювати з дому краще.',
      ),
      Say(
        's3_opinion2',
        'I agree with you, although it is not easy.',
        'Я з тобою згоден, хоча це непросто.',
      ),
      Say(
        's3_opinion3',
        'I do not agree, because people need to talk face to face.',
        'Я не згоден, бо людям треба говорити віч-на-віч.',
      ),
      Say(
        's3_opinion4',
        'Can you explain the main reason?',
        'Можеш пояснити головну причину?',
      ),
      Say(
        's3_opinion5',
        'I suggest we discuss it after lunch.',
        'Пропоную обговорити це після обіду.',
      ),
      Say(
        's3_opinion6',
        'If we can not decide, we will ask the cat.',
        'Якщо ми не зможемо вирішити, спитаємо кота.',
      ),
    ],
  ),
  Talk(
    's3_if',
    'Якщо…',
    'Умовні речення з if і unless',
    level: 'B1',
    groups: ['linkers2', 'environment', 'money'],
    [
      Say(
        's3_if1',
        'If I have time, I will learn ten new words.',
        'Якщо матиму час, вивчу десять нових слів.',
      ),
      Say(
        's3_if2',
        'If you heat ice, it melts.',
        'Якщо нагріти лід, він тане.',
      ),
      Say(
        's3_if3',
        'We will miss the train unless we leave now.',
        'Ми спізнимося на потяг, якщо не вийдемо зараз.',
      ),
      Say(
        's3_if4',
        'If everyone recycles plastic, the sea will be cleaner.',
        'Якщо всі перероблятимуть пластик, море буде чистішим.',
      ),
      Say(
        's3_if5',
        'If I earn more money, I will spend it on books. Probably.',
        'Якщо я заробятиму більше, витрачу гроші на книжки. Мабуть.',
      ),
      Say(
        's3_if6',
        'However, if the price is too high, I will wait for a discount.',
        'Однак, якщо ціна зависока, я почекаю знижки.',
      ),
    ],
  ),
  Talk(
    's3_team',
    'Нарада',
    'Говоримо про завдання і терміни',
    level: 'B1',
    groups: ['work3', 'it_dev'],
    [
      Say(
        's3_team1',
        'Our goal for this week is to finish the new feature.',
        'Наша мета на цей тиждень закінчити нову функцію.',
      ),
      Say(
        's3_team2',
        'I have already written the tests.',
        'Я вже написав тести.',
      ),
      Say(
        's3_team3',
        'The deadline is on Friday, so we do not have much time.',
        'Термін у п\'ятницю, тож часу небагато.',
      ),
      Say(
        's3_team4',
        'The client wants a short report every day.',
        'Клієнт хоче короткий звіт щодня.',
      ),
      Say(
        's3_team5',
        'Let me check the schedule and come back to you.',
        'Дайте я перевірю графік і повернуся до вас.',
      ),
      Say(
        's3_team6',
        'The manager has suggested a break. Best idea today.',
        'Керівник запропонував перерву. Найкраща ідея за день.',
      ),
    ],
  ),
  Talk(
    's3_ai',
    'Як працює ШІ',
    'Читаємо просте пояснення про моделі',
    level: 'B1',
    groups: ['ai_tech', 'it_systems'],
    [
      Say(
        's3_ai1',
        'A language model is trained on a very large dataset.',
        'Мовну модель навчають на дуже великому наборі даних.',
      ),
      Say(
        's3_ai2',
        'The model reads your prompt as tokens.',
        'Модель читає твій запит як токени.',
      ),
      Say(
        's3_ai3',
        'Then it generates the output one token at a time.',
        'Потім вона генерує результат по одному токену.',
      ),
      Say(
        's3_ai4',
        'The accuracy is high, but the model can still make mistakes.',
        'Точність висока, але модель усе одно може помилятися.',
      ),
      Say(
        's3_ai5',
        'An agent can run code and use tools on its own.',
        'Агент може сам запускати код і користуватися інструментами.',
      ),
      Say(
        's3_ai6',
        'Always check the output before you trust it.',
        'Завжди перевіряй результат, перш ніж йому довіряти.',
      ),
    ],
  ),
  Talk(
    's3_docs',
    'Документація',
    'Типові речення з інструкцій',
    level: 'B1',
    groups: ['docs_read', 'it_dev', 'it_systems'],
    [
      Say(
        's3_docs1',
        'This library requires Python three point ten or newer.',
        'Ця бібліотека вимагає Python 3.10 або новіший.',
      ),
      Say(
        's3_docs2',
        'By default, all options are turned off.',
        'За замовчуванням усі параметри вимкнені.',
      ),
      Say(
        's3_docs3',
        'Note: you need access to the repository.',
        'Примітка: вам потрібен доступ до репозиторію.',
      ),
      Say(
        's3_docs4',
        'This feature is not available in the free version.',
        'Ця функція недоступна в безкоштовній версії.',
      ),
      Say(
        's3_docs5',
        'Warning: make a backup before you update the database.',
        'Попередження: зробіть резервну копію, перш ніж оновлювати базу даних.',
      ),
      Say(
        's3_docs6',
        'The function returns an error if the variable is empty.',
        'Функція повертає помилку, якщо змінна порожня.',
      ),
    ],
  ),
  // ---------- Рівень B2 ----------
  Talk(
    's4_wish',
    'Якби ж то…',
    'Мрії і жалі: would, wish, якби',
    level: 'B2',
    groups: ['conditionals', 'feelings2'],
    [
      Say(
        's4_wish1',
        'If I had more time, I would learn to play the piano.',
        'Якби в мене було більше часу, я б навчився грати на піаніно.',
      ),
      Say(
        's4_wish2',
        'I wish I could speak English like a native.',
        'Шкода, що я не можу говорити англійською як носій.',
      ),
      Say(
        's4_wish3',
        'If I were you, I would apologise to her.',
        'На твоєму місці я б перепросив її.',
      ),
      Say(
        's4_wish4',
        'If we had left earlier, we would not have missed the train.',
        'Якби ми вийшли раніше, то не запізнилися б на потяг.',
      ),
      Say(
        's4_wish5',
        'Imagine what would happen if cats could use the internet.',
        'Уяви, що було б, якби коти вміли користуватися інтернетом.',
      ),
      Say(
        's4_wish6',
        'I regret saying that, but I was really annoyed.',
        'Шкодую, що це сказав, але я був дуже роздратований.',
      ),
    ],
  ),
  Talk(
    's4_idioms',
    'Ідіоми щодня',
    'Живі вирази, як у носіїв',
    level: 'B2',
    groups: ['idioms'],
    [
      Say(
        's4_idioms1',
        'Do not worry, this task is a piece of cake.',
        'Не хвилюйся, це завдання дуже легке.',
      ),
      Say(
        's4_idioms2',
        'I am feeling a bit under the weather, so I will work from home.',
        'Я трохи нездужаю, тож попрацюю з дому.',
      ),
      Say(
        's4_idioms3',
        'Let us start with a joke to break the ice.',
        'Почнімо з жарту, щоб розрядити обстановку.',
      ),
      Say(
        's4_idioms4',
        'A new graphics card costs an arm and a leg.',
        'Нова відеокарта коштує шалених грошей.',
      ),
      Say(
        's4_idioms5',
        'I eat fast food once in a blue moon.',
        'Я їм фастфуд раз на сто років.',
      ),
      Say(
        's4_idioms6',
        'After a week with the new editor, I got the hang of it.',
        'Після тижня з новим редактором я набив руку.',
      ),
    ],
  ),
  Talk(
    's4_passive',
    'Як це зроблено',
    'Пасив: було зроблено, відкрито, винайдено',
    level: 'B2',
    groups: ['passive', 'science'],
    [
      Say(
        's4_passive1',
        'The first computer bug was found in nineteen forty-seven.',
        'Перший комп\'ютерний баг знайшли в тисяча дев\'ятсот сорок сьомому.',
      ),
      Say(
        's4_passive2',
        'This experiment has been repeated many times.',
        'Цей експеримент повторювали багато разів.',
      ),
      Say(
        's4_passive3',
        'The results will be published next month.',
        'Результати опублікують наступного місяця.',
      ),
      Say(
        's4_passive4',
        'Linux was written by a student from Finland.',
        'Linux написав студент із Фінляндії.',
      ),
      Say(
        's4_passive5',
        'The problem was caused by a single missing comma.',
        'Проблему спричинила одна пропущена кома.',
      ),
      Say(
        's4_passive6',
        'Smoking is not allowed anywhere in the building.',
        'Курити ніде в будівлі не дозволено.',
      ),
    ],
  ),
  Talk(
    's4_email',
    'Діловий лист',
    'Пишемо і читаємо офіційний лист',
    level: 'B2',
    groups: ['formal', 'business'],
    [
      Say(
        's4_email1',
        'Dear Mr Smith, I am writing regarding the project budget.',
        'Шановний пане Сміт, пишу щодо бюджету проєкту.',
      ),
      Say(
        's4_email2',
        'Please find attached our proposal for the next quarter.',
        'До листа додаю нашу пропозицію на наступний квартал.',
      ),
      Say(
        's4_email3',
        'Could you please confirm the agenda for Monday?',
        'Чи не могли б ви підтвердити порядок денний на понеділок?',
      ),
      Say(
        's4_email4',
        'We apologise for any inconvenience this may cause.',
        'Перепрошуємо за можливі незручності.',
      ),
      Say(
        's4_email5',
        'I would appreciate it if you could reply by Friday.',
        'Буду вдячний, якщо відповісте до п\'ятниці.',
      ),
      Say(
        's4_email6',
        'I look forward to hearing from you. Yours sincerely, Igor.',
        'Чекаю на вашу відповідь. З повагою, Ігор.',
      ),
    ],
  ),
  Talk(
    's4_debate',
    'Дискусія',
    'Сперечаємося ввічливо і з аргументами',
    level: 'B2',
    groups: ['discussion', 'linkers3', 'society'],
    [
      Say(
        's4_debate1',
        'I see your point, but I am not convinced.',
        'Я розумію твою думку, але ти мене не переконав.',
      ),
      Say(
        's4_debate2',
        'Is there any evidence to support that claim?',
        'Чи є докази на підтримку цього твердження?',
      ),
      Say(
        's4_debate3',
        'Despite the high cost, the new law will help the community.',
        'Попри високу ціну, новий закон допоможе громаді.',
      ),
      Say(
        's4_debate4',
        'Young people use social media, whereas their parents watch TV.',
        'Молодь сидить у соцмережах, тоді як їхні батьки дивляться телевізор.',
      ),
      Say(
        's4_debate5',
        'Nevertheless, we should find a compromise.',
        'Проте нам варто знайти компроміс.',
      ),
      Say(
        's4_debate6',
        'To be honest, I have changed my mind.',
        'Чесно кажучи, я передумав.',
      ),
    ],
  ),
  Talk(
    's4_docs',
    'Документація глибше',
    'Речення з технічної документації',
    level: 'B2',
    groups: ['docs_deep', 'it_cloud', 'it_security'],
    [
      Say(
        's4_docs1',
        'This method is deprecated. Use the new one instead.',
        'Цей метод застарів. Використовуйте натомість новий.',
      ),
      Say(
        's4_docs2',
        'Make sure that all dependencies are compatible with your version.',
        'Переконайтеся, що всі залежності сумісні з вашою версією.',
      ),
      Say(
        's4_docs3',
        'You can specify the port in the configuration file.',
        'Порт можна вказати у файлі налаштувань.',
      ),
      Say(
        's4_docs4',
        'The service is deployed in a container and scales automatically.',
        'Сервіс розгорнуто в контейнері, і він масштабується автоматично.',
      ),
      Say(
        's4_docs5',
        'If the build fails, see the troubleshooting section below.',
        'Якщо збірка не вдалася, дивіться розділ про усунення проблем нижче.',
      ),
      Say(
        's4_docs6',
        'All requests require authentication with a valid token.',
        'Усі запити вимагають автентифікації з дійсним токеном.',
      ),
    ],
  ),
];

const dialogues = <Talk>[
  // ---------- Рівень 0 ----------
  Talk(
    'd0_meet',
    'Знайомство',
    'Ти знайомишся з Томом',
    level: '0',
    groups: ['animals', 'describe', 'colours'],
    isDialogue: true,
    [
      Say('d0_meet1', 'Hi! I am Tom.', 'Привіт! Я Том.', partner: true),
      Say(
        'd0_meet2',
        'Hi, Tom! Nice to meet you.',
        'Привіт, Томе! Радий знайомству.',
      ),
      Say('d0_meet3', 'Do you have a cat?', 'У тебе є кіт?', partner: true),
      Say('d0_meet4', 'No, I have a dog.', 'Ні, у мене собака.'),
      Say(
        'd0_meet5',
        'Is your dog big?',
        'Твій собака великий?',
        partner: true,
      ),
      Say(
        'd0_meet6',
        'No, it is small and happy.',
        'Ні, він маленький і щасливий.',
      ),
      Say(
        'd0_meet7',
        'My cat is big and black.',
        'Мій кіт великий і чорний.',
        partner: true,
      ),
      Say('d0_meet8', 'My dog likes cats!', 'Мій собака любить котів!'),
    ],
  ),
  Talk(
    'd0_food',
    'Сніданок',
    'Мама питає, що ти будеш',
    level: '0',
    groups: ['food', 'family', 'describe'],
    isDialogue: true,
    [
      Say(
        'd0_food1',
        'Good morning! Tea or milk?',
        'Доброго ранку! Чай чи молоко?',
        partner: true,
      ),
      Say('d0_food2', 'Tea, please.', 'Чай, будь ласка.'),
      Say('d0_food3', 'Hot or cold?', 'Гарячий чи холодний?', partner: true),
      Say('d0_food4', 'Hot tea, please.', 'Гарячий чай, будь ласка.'),
      Say('d0_food5', 'An egg and bread?', 'Яйце і хліб?', partner: true),
      Say('d0_food6', 'Yes, and an apple too.', 'Так, і ще яблуко.'),
      Say('d0_food7', 'Here you are.', 'Ось, тримай.', partner: true),
      Say('d0_food8', 'Thank you, Mum!', 'Дякую, мамо!'),
    ],
  ),
  Talk(
    'd0_park',
    'Кінь у парку',
    'Друг бачить щось дивне',
    level: '0',
    groups: ['animals', 'city', 'actions'],
    isDialogue: true,
    [
      Say(
        'd0_park1',
        'Look! A horse in the park!',
        'Дивись! Кінь у парку!',
        partner: true,
      ),
      Say('d0_park2', 'A horse? Is it big?', 'Кінь? Він великий?'),
      Say(
        'd0_park3',
        'Yes, and it eats bread.',
        'Так, і він їсть хліб.',
        partner: true,
      ),
      Say('d0_park4', 'My bread!', 'Мій хліб!'),
      Say(
        'd0_park5',
        'Now it runs to the bus.',
        'Тепер він біжить до автобуса.',
        partner: true,
      ),
      Say(
        'd0_park6',
        'A horse on a bus? I think it is a dream.',
        'Кінь в автобусі? Я думаю, це сон.',
      ),
    ],
  ),

  // ---------- Рівень A1 ----------
  Talk(
    'd1_cafe',
    'У кафе',
    'Ти замовляєш каву й торт',
    level: 'A1',
    groups: ['cafe', 'polite', 'numbers'],
    isDialogue: true,
    [
      Say(
        'd1_cafe1',
        'Hello! What would you like?',
        'Привіт! Що бажаєте?',
        partner: true,
      ),
      Say('d1_cafe2', 'A coffee, please.', 'Каву, будь ласка.'),
      Say(
        'd1_cafe3',
        'With milk and sugar?',
        'З молоком і цукром?',
        partner: true,
      ),
      Say('d1_cafe4', 'With milk, no sugar.', 'З молоком, без цукру.'),
      Say('d1_cafe5', 'Anything to eat?', 'Щось поїсти?', partner: true),
      Say(
        'd1_cafe6',
        'Yes, a piece of cake, please.',
        'Так, шматок торта, будь ласка.',
      ),
      Say(
        'd1_cafe7',
        'That is five pounds.',
        'З вас п\'ять фунтів.',
        partner: true,
      ),
      Say('d1_cafe8', 'Here you are. Thank you!', 'Ось, тримайте. Дякую!'),
    ],
  ),
  Talk(
    'd1_hotel',
    'У готелі',
    'Ти заселяєшся в номер',
    level: 'A1',
    groups: ['travel', 'places', 'polite', 'questions'],
    isDialogue: true,
    [
      Say(
        'd1_hotel1',
        'Good evening! How can I help you?',
        'Добрий вечір! Чим можу допомогти?',
        partner: true,
      ),
      Say(
        'd1_hotel2',
        'Hello! I have a room for two nights.',
        'Добрий вечір! У мене замовлено номер на дві ночі.',
      ),
      Say(
        'd1_hotel3',
        'What is your name, please?',
        'Ваше прізвище, будь ласка?',
        partner: true,
      ),
      Say('d1_hotel4', 'My name is Max Brown.', 'Мене звати Макс Браун.'),
      Say(
        'd1_hotel5',
        'Thank you. Your room is number ten.',
        'Дякую. Ваш номер десятий.',
        partner: true,
      ),
      Say('d1_hotel6', 'Where is the restaurant?', 'Де ресторан?'),
      Say(
        'd1_hotel7',
        'On the first floor. Breakfast is at seven.',
        'На першому поверсі. Сніданок о сьомій.',
        partner: true,
      ),
      Say('d1_hotel8', 'Thanks a lot. Good night!', 'Дуже дякую. На добраніч!'),
    ],
  ),
  Talk(
    'd1_way',
    'Як пройти',
    'Ти шукаєш вокзал',
    level: 'A1',
    groups: ['travel', 'questions', 'verbs2', 'polite'],
    isDialogue: true,
    [
      Say(
        'd1_way1',
        'Excuse me, where is the station?',
        'Перепрошую, де вокзал?',
      ),
      Say(
        'd1_way2',
        'Go down this street and turn left.',
        'Ідіть цією вулицею і поверніть ліворуч.',
        partner: true,
      ),
      Say('d1_way3', 'Is it far?', 'Це далеко?'),
      Say(
        'd1_way4',
        'No, it is a five minute walk.',
        'Ні, п\'ять хвилин пішки.',
        partner: true,
      ),
      Say('d1_way5', 'Can I take a bus?', 'Можна поїхати автобусом?'),
      Say(
        'd1_way6',
        'Yes, bus number ten.',
        'Так, автобус номер десять.',
        partner: true,
      ),
      Say('d1_way7', 'Thank you very much!', 'Дуже дякую!'),
      Say('d1_way8', 'You are welcome.', 'Будь ласка.', partner: true),
    ],
  ),
  Talk(
    'd1_train',
    'На вокзалі',
    'Ти купуєш квиток на потяг',
    level: 'A1',
    groups: ['travel', 'numbers', 'questions'],
    isDialogue: true,
    [
      Say(
        'd1_train1',
        'Hello! One ticket to London, please.',
        'Добрий день! Один квиток до Лондона, будь ласка.',
      ),
      Say(
        'd1_train2',
        'One way or return?',
        'В один бік чи туди й назад?',
        partner: true,
      ),
      Say(
        'd1_train3',
        'Return, please. When is the next train?',
        'Туди й назад. Коли наступний потяг?',
      ),
      Say('d1_train4', 'At ten o\'clock.', 'О десятій.', partner: true),
      Say('d1_train5', 'Which platform?', 'Яка платформа?'),
      Say('d1_train6', 'Platform two.', 'Платформа два.', partner: true),
      Say('d1_train7', 'How much is it?', 'Скільки коштує?'),
      Say('d1_train8', 'Thirty pounds.', 'Тридцять фунтів.', partner: true),
    ],
  ),
  Talk(
    'd1_doctor',
    'У лікаря',
    'У тебе болить голова',
    level: 'A1',
    groups: ['body', 'jobs', 'time', 'describe'],
    isDialogue: true,
    [
      Say(
        'd1_doctor1',
        'Hello! What is the problem?',
        'Добрий день! Що турбує?',
        partner: true,
      ),
      Say(
        'd1_doctor2',
        'My head hurts and I am cold.',
        'У мене болить голова і мені холодно.',
      ),
      Say('d1_doctor3', 'Since when?', 'Відколи?', partner: true),
      Say('d1_doctor4', 'Since yesterday morning.', 'З учорашнього ранку.'),
      Say(
        'd1_doctor5',
        'Open your mouth, please.',
        'Відкрийте рот, будь ласка.',
        partner: true,
      ),
      Say('d1_doctor6', 'Is it bad, doctor?', 'Це погано, лікарю?'),
      Say(
        'd1_doctor7',
        'No, it is a cold. Drink hot tea and sleep.',
        'Ні, це застуда. Пийте гарячий чай і спіть.',
        partner: true,
      ),
      Say('d1_doctor8', 'Thank you, doctor!', 'Дякую, лікарю!'),
    ],
  ),
  Talk(
    'd1_work',
    'Комп\'ютер не працює',
    'Колега питає про твій комп\'ютер',
    level: 'A1',
    groups: ['computer', 'places', 'verbs2'],
    isDialogue: true,
    [
      Say(
        'd1_work1',
        'Good morning! Is your computer OK?',
        'Доброго ранку! З комп\'ютером усе гаразд?',
        partner: true,
      ),
      Say(
        'd1_work2',
        'No, I can not open my email.',
        'Ні, я не можу відкрити пошту.',
      ),
      Say(
        'd1_work3',
        'Is your password right?',
        'Пароль правильний?',
        partner: true,
      ),
      Say(
        'd1_work4',
        'Yes, but the screen is black.',
        'Так, але екран чорний.',
      ),
      Say(
        'd1_work5',
        'Is the computer on?',
        'Комп\'ютер увімкнений?',
        partner: true,
      ),
      Say('d1_work6', 'Oh. No, it is off. Sorry!', 'Ой. Ні, вимкнений. Вибач!'),
      Say('d1_work7', 'No problem!', 'Нічого страшного!', partner: true),
    ],
  ),
  Talk(
    'd1_weather',
    'Про погоду',
    'Розмова з сусідом',
    level: 'A1',
    groups: ['weather', 'cafe', 'time'],
    isDialogue: true,
    [
      Say(
        'd1_weather1',
        'What a cold day!',
        'Який холодний день!',
        partner: true,
      ),
      Say(
        'd1_weather2',
        'Yes, and tomorrow there is snow.',
        'Так, а завтра буде сніг.',
      ),
      Say(
        'd1_weather3',
        'I like snow. And you?',
        'Я люблю сніг. А ти?',
        partner: true,
      ),
      Say(
        'd1_weather4',
        'I like the sun and warm days.',
        'Я люблю сонце і теплі дні.',
      ),
      Say(
        'd1_weather5',
        'Me too. Do you want a hot coffee?',
        'Я теж. Хочеш гарячої кави?',
        partner: true,
      ),
      Say(
        'd1_weather6',
        'Yes, please! Good idea.',
        'Так, будь ласка! Гарна ідея.',
      ),
    ],
  ),
  Talk(
    'd1_dog',
    'Собака-програміст',
    'Друг бачить твого собаку за комп\'ютером',
    level: 'A1',
    groups: ['jobs', 'computer', 'animals'],
    isDialogue: true,
    [
      Say(
        'd1_dog1',
        'Why is your dog at the computer?',
        'Чому твій собака за комп\'ютером?',
        partner: true,
      ),
      Say('d1_dog2', 'He is a programmer.', 'Він програміст.'),
      Say(
        'd1_dog3',
        'A dog? A programmer?',
        'Собака? Програміст?',
        partner: true,
      ),
      Say('d1_dog4', 'Yes, he works at night.', 'Так, він працює вночі.'),
      Say('d1_dog5', 'Is he good?', 'І він добрий програміст?', partner: true),
      Say(
        'd1_dog6',
        'Very good. But he eats the keyboard.',
        'Дуже добрий. Але він їсть клавіатуру.',
      ),
    ],
  ),
  // ---------- Рівень A1, частина 2 ----------
  Talk(
    'd1b_meet',
    'Знайомство',
    'Ти знайомишся з новим сусідом',
    level: 'A1',
    part: 2,
    groups: ['people', 'family2', 'numbers2'],
    isDialogue: true,
    [
      Say(
        'd1b_meet1',
        'Hello! I am your new neighbour.',
        'Привіт! Я твій новий сусід.',
        partner: true,
      ),
      Say('d1b_meet2', 'Hello! What is your name?', 'Привіт! Як тебе звати?'),
      Say(
        'd1b_meet3',
        'My name is Tom. And you?',
        'Мене звати Том. А тебе?',
        partner: true,
      ),
      Say(
        'd1b_meet4',
        'I am Anna. Nice to meet you.',
        'Я Анна. Приємно познайомитись.',
      ),
      Say(
        'd1b_meet5',
        'Is this boy your son?',
        'Цей хлопчик твій син?',
        partner: true,
      ),
      Say('d1b_meet6', 'Yes, he is seven.', 'Так, йому сім.'),
      Say(
        'd1b_meet7',
        'My daughter is seven too!',
        'Моїй доньці теж сім!',
        partner: true,
      ),
      Say(
        'd1b_meet8',
        'Great! They can play together.',
        'Чудово! Вони можуть гратися разом.',
      ),
    ],
  ),
  Talk(
    'd1b_breakfast',
    'Сніданок',
    'Мама питає, що ти будеш їсти',
    level: 'A1',
    part: 2,
    groups: ['breakfast', 'fruit', 'kitchen'],
    isDialogue: true,
    [
      Say(
        'd1b_breakfast1',
        'Good morning! Breakfast is ready.',
        'Доброго ранку! Сніданок готовий.',
        partner: true,
      ),
      Say(
        'd1b_breakfast2',
        'Good morning! What do we have?',
        'Доброго ранку! Що в нас є?',
      ),
      Say(
        'd1b_breakfast3',
        'Eggs, bread and butter.',
        'Яйця, хліб і масло.',
        partner: true,
      ),
      Say('d1b_breakfast4', 'Can I have a banana too?', 'Можна мені ще банан?'),
      Say(
        'd1b_breakfast5',
        'Yes, they are on the plate.',
        'Так, вони на тарілці.',
        partner: true,
      ),
      Say('d1b_breakfast6', 'Where is the honey?', 'Де мед?'),
      Say(
        'd1b_breakfast7',
        'It is in the fridge.',
        'Він у холодильнику.',
        partner: true,
      ),
      Say('d1b_breakfast8', 'Thank you! I love honey.', 'Дякую! Я люблю мед.'),
    ],
  ),
  Talk(
    'd1b_plans',
    'Плани на вихідні',
    'Друг кличе тебе на вечірку',
    level: 'A1',
    part: 2,
    groups: ['days', 'seasons', 'time2'],
    isDialogue: true,
    [
      Say(
        'd1b_plans1',
        'What are you doing on Saturday?',
        'Що ти робиш у суботу?',
        partner: true,
      ),
      Say('d1b_plans2', 'Nothing. Why?', 'Нічого. А що?'),
      Say(
        'd1b_plans3',
        'It is my birthday. Come to my party!',
        'У мене день народження. Приходь на вечірку!',
        partner: true,
      ),
      Say(
        'd1b_plans4',
        'Happy birthday! What time?',
        'З днем народження! О котрій?',
      ),
      Say(
        'd1b_plans5',
        'At seven in the evening.',
        'О сьомій вечора.',
        partner: true,
      ),
      Say(
        'd1b_plans6',
        'Great. Can I bring a gift?',
        'Чудово. Можна принести подарунок?',
      ),
      Say(
        'd1b_plans7',
        'Just bring a cake!',
        'Просто принеси торт!',
        partner: true,
      ),
      Say(
        'd1b_plans8',
        'OK. See you on Saturday!',
        'Добре. Побачимось у суботу!',
      ),
    ],
  ),
  Talk(
    'd1b_farm',
    'Дивна ферма',
    'Друг розповідає про ферму дядька',
    level: 'A1',
    part: 2,
    groups: ['animals2', 'verbs3', 'family2'],
    isDialogue: true,
    [
      Say(
        'd1b_farm1',
        'My uncle has a farm.',
        'У мого дядька є ферма.',
        partner: true,
      ),
      Say(
        'd1b_farm2',
        'Cool! What animals does he have?',
        'Класно! Які в нього тварини?',
      ),
      Say(
        'd1b_farm3',
        'Cows, pigs and a duck.',
        'Корови, свині і качка.',
        partner: true,
      ),
      Say('d1b_farm4', 'A duck? What does it do?', 'Качка? І що вона робить?'),
      Say(
        'd1b_farm5',
        'It dances on the table.',
        'Вона танцює на столі.',
        partner: true,
      ),
      Say('d1b_farm6', 'That is funny!', 'Це смішно!'),
      Say(
        'd1b_farm7',
        'And the pig plays the guitar.',
        'А свиня грає на гітарі.',
        partner: true,
      ),
      Say('d1b_farm8', 'I want to see this farm!', 'Я хочу побачити цю ферму!'),
    ],
  ),
  Talk(
    'd1b_lesson',
    'На уроці',
    'Ти питаєш учителя про нове слово',
    level: 'A1',
    part: 2,
    groups: ['school', 'verbs4'],
    isDialogue: true,
    [
      Say(
        'd1b_lesson1',
        'Open your books, please.',
        'Відкрийте книжки, будь ласка.',
        partner: true,
      ),
      Say(
        'd1b_lesson2',
        'Sorry, I have a question.',
        'Перепрошую, у мене питання.',
      ),
      Say('d1b_lesson3', 'Yes, of course.', 'Так, звісно.', partner: true),
      Say('d1b_lesson4', 'What does this word mean?', 'Що означає це слово?'),
      Say(
        'd1b_lesson5',
        'It means a small house.',
        'Воно означає маленький будинок.',
        partner: true,
      ),
      Say('d1b_lesson6', 'Ah, now I understand.', 'А, тепер я розумію.'),
      Say(
        'd1b_lesson7',
        'Good. Do you remember the homework?',
        'Добре. Ти пам\'ятаєш домашнє завдання?',
        partner: true,
      ),
      Say('d1b_lesson8', 'Oh no, I forgot it!', 'Ой ні, я його забув!'),
    ],
  ),
  Talk(
    'd1b_doctor',
    'Болить зуб',
    'Ти в лікаря з болем',
    level: 'A1',
    part: 2,
    groups: ['body2', 'time2', 'body'],
    isDialogue: true,
    [
      Say(
        'd1b_doctor1',
        'Hello. What is the problem?',
        'Добрий день. Що турбує?',
        partner: true,
      ),
      Say('d1b_doctor2', 'My tooth hurts.', 'У мене болить зуб.'),
      Say('d1b_doctor3', 'Since when?', 'Відколи?', partner: true),
      Say('d1b_doctor4', 'Since yesterday evening.', 'З учорашнього вечора.'),
      Say(
        'd1b_doctor5',
        'Open your mouth, please.',
        'Відкрийте рот, будь ласка.',
        partner: true,
      ),
      Say('d1b_doctor6', 'Is it bad?', 'Це погано?'),
      Say(
        'd1b_doctor7',
        'No, it is OK. Come back in an hour.',
        'Ні, все гаразд. Приходьте за годину.',
        partner: true,
      ),
      Say('d1b_doctor8', 'Thank you, doctor.', 'Дякую, лікарю.'),
    ],
  ),
  Talk(
    'd1b_flat',
    'Нова квартира',
    'Друг показує тобі свою квартиру',
    level: 'A1',
    part: 2,
    groups: ['rooms', 'describe4'],
    isDialogue: true,
    [
      Say(
        'd1b_flat1',
        'Come in! This is my new flat.',
        'Заходь! Це моя нова квартира.',
        partner: true,
      ),
      Say('d1b_flat2', 'It is beautiful!', 'Вона гарна!'),
      Say('d1b_flat3', 'This is the bedroom.', 'Це спальня.', partner: true),
      Say('d1b_flat4', 'It is very quiet here.', 'Тут дуже тихо.'),
      Say(
        'd1b_flat5',
        'And the bathroom is next to it.',
        'А ванна кімната поруч.',
        partner: true,
      ),
      Say(
        'd1b_flat6',
        'I like the green sofa.',
        'Мені подобається зелений диван.',
      ),
      Say(
        'd1b_flat7',
        'Thanks! The street is a bit noisy.',
        'Дякую! Вулиця трохи галаслива.',
        partner: true,
      ),
      Say(
        'd1b_flat8',
        'That is OK. It is a great flat.',
        'Нічого. Квартира чудова.',
      ),
    ],
  ),
  Talk(
    'd1b_market',
    'На ринку',
    'Ти купуєш овочі',
    level: 'A1',
    part: 2,
    groups: ['fruit', 'numbers2', 'verbs3'],
    isDialogue: true,
    [
      Say(
        'd1b_market1',
        'Hello! Can I help you?',
        'Добрий день! Чим допомогти?',
        partner: true,
      ),
      Say(
        'd1b_market2',
        'Yes, I want some tomatoes.',
        'Так, я хочу помідорів.',
      ),
      Say('d1b_market3', 'How many?', 'Скільки?', partner: true),
      Say(
        'd1b_market4',
        'Six, please. And one onion.',
        'Шість, будь ласка. І одну цибулину.',
      ),
      Say(
        'd1b_market5',
        'Do you want potatoes too?',
        'Картоплі теж хочете?',
        partner: true,
      ),
      Say(
        'd1b_market6',
        'No, thanks. How much is it?',
        'Ні, дякую. Скільки з мене?',
      ),
      Say(
        'd1b_market7',
        'Twelve pounds, please.',
        'Дванадцять фунтів, будь ласка.',
        partner: true,
      ),
      Say(
        'd1b_market8',
        'Here you are. Goodbye!',
        'Ось, тримайте. До побачення!',
      ),
    ],
  ),
  Talk(
    'd1b_kitchen',
    'Допоможи на кухні',
    'Мама просить допомогти з вечерею',
    level: 'A1',
    part: 2,
    groups: ['kitchen', 'verbs3', 'breakfast'],
    isDialogue: true,
    [
      Say(
        'd1b_kitchen1',
        'Can you help me with dinner?',
        'Можеш допомогти мені з вечерею?',
        partner: true,
      ),
      Say(
        'd1b_kitchen2',
        'Yes, of course. What can I do?',
        'Так, звісно. Що мені зробити?',
      ),
      Say(
        'd1b_kitchen3',
        'Wash the plates, please.',
        'Помий тарілки, будь ласка.',
        partner: true,
      ),
      Say('d1b_kitchen4', 'OK. Where is the knife?', 'Добре. Де ніж?'),
      Say(
        'd1b_kitchen5',
        'Next to the fridge.',
        'Біля холодильника.',
        partner: true,
      ),
      Say('d1b_kitchen6', 'And the forks and spoons?', 'А виделки й ложки?'),
      Say(
        'd1b_kitchen7',
        'On the table. Thank you!',
        'На столі. Дякую!',
        partner: true,
      ),
      Say(
        'd1b_kitchen8',
        'No problem. When is dinner?',
        'Нема за що. Коли вечеря?',
      ),
      Say('d1b_kitchen9', 'In an hour.', 'За годину.', partner: true),
    ],
  ),
  Talk(
    'd1b_winter',
    'Улюблена пора року',
    'Ви з другом говорите про пори року',
    level: 'A1',
    part: 2,
    groups: ['seasons', 'describe4', 'verbs3'],
    isDialogue: true,
    [
      Say(
        'd1b_winter1',
        'Do you like winter?',
        'Тобі подобається зима?',
        partner: true,
      ),
      Say(
        'd1b_winter2',
        'No, it is too cold. I like summer.',
        'Ні, надто холодно. Мені подобається літо.',
      ),
      Say('d1b_winter3', 'Why summer?', 'Чому літо?', partner: true),
      Say(
        'd1b_winter4',
        'I can swim and play football.',
        'Я можу плавати і грати у футбол.',
      ),
      Say(
        'd1b_winter5',
        'I like autumn. It is quiet and beautiful.',
        'Мені подобається осінь. Вона тиха і гарна.',
        partner: true,
      ),
      Say('d1b_winter6', 'And spring?', 'А весна?'),
      Say(
        'd1b_winter7',
        'Spring is OK. My birthday is in spring!',
        'Весна теж нічого. У мене день народження навесні!',
        partner: true,
      ),
      Say('d1b_winter8', 'Then spring is the best!', 'Тоді весна найкраща!'),
    ],
  ),
  // ---------- Рівень A2 ----------
  Talk(
    'd2_doctor',
    'У лікаря',
    'Тобі погано, ти прийшов до лікаря',
    level: 'A2',
    groups: ['health', 'feelings'],
    isDialogue: true,
    [
      Say(
        'd2_doctor1',
        'Good morning. What is the problem?',
        'Доброго ранку. Що сталося?',
        partner: true,
      ),
      Say(
        'd2_doctor2',
        'I have a headache and I feel very tired.',
        'У мене болить голова, і я дуже втомлений.',
      ),
      Say(
        'd2_doctor3',
        'When did it start?',
        'Коли це почалося?',
        partner: true,
      ),
      Say(
        'd2_doctor4',
        'Two days ago. I am a bit worried.',
        'Два дні тому. Я трохи хвилююся.',
      ),
      Say(
        'd2_doctor5',
        'Do not worry. Here is some medicine. Take it after dinner.',
        'Не хвилюйтеся. Ось ліки. Приймайте після вечері.',
        partner: true,
      ),
      Say('d2_doctor6', 'Thank you, doctor.', 'Дякую, лікарю.'),
    ],
  ),
  Talk(
    'd2_shop',
    'У магазині одягу',
    'Ти хочеш купити пальто',
    level: 'A2',
    groups: ['shopping', 'clothes'],
    isDialogue: true,
    [
      Say(
        'd2_shop1',
        'Hello! Can I help you?',
        'Добрий день! Вам допомогти?',
        partner: true,
      ),
      Say(
        'd2_shop2',
        'Yes, what is the price of this coat?',
        'Так, яка ціна цього пальта?',
      ),
      Say(
        'd2_shop3',
        'It is sixty pounds.',
        'Шістдесят фунтів.',
        partner: true,
      ),
      Say(
        'd2_shop4',
        'That is expensive. Do you have a cheaper one?',
        'Це дорого. У вас є дешевше?',
      ),
      Say(
        'd2_shop5',
        'This one is on sale. Is the size good?',
        'Це зі знижкою. Розмір підходить?',
        partner: true,
      ),
      Say(
        'd2_shop6',
        'Yes, the size is fine. Can I pay by card?',
        'Так, розмір добрий. Можна заплатити карткою?',
      ),
      Say(
        'd2_shop7',
        'Of course. Here is your receipt.',
        'Звісно. Ось ваш чек.',
        partner: true,
      ),
    ],
  ),
  Talk(
    'd2_way',
    'Як пройти до музею',
    'Ти питаєш дорогу на вулиці',
    level: 'A2',
    groups: ['city2', 'places'],
    isDialogue: true,
    [
      Say(
        'd2_way1',
        'Excuse me, where is the museum?',
        'Перепрошую, де музей?',
      ),
      Say(
        'd2_way2',
        'Go straight on, then turn left at the bridge.',
        'Ідіть прямо, потім поверніть ліворуч біля мосту.',
        partner: true,
      ),
      Say('d2_way3', 'Is it far?', 'Це далеко?'),
      Say(
        'd2_way4',
        'No, about ten minutes. It is on the corner.',
        'Ні, хвилин десять. Він на розі.',
        partner: true,
      ),
      Say('d2_way5', 'Thank you very much!', 'Щиро дякую!'),
      Say(
        'd2_way6',
        'You are welcome. But it is closed on Mondays.',
        'Нема за що. Але по понеділках він зачинений.',
        partner: true,
      ),
      Say('d2_way7', 'Oh no, today is Monday!', 'О ні, сьогодні понеділок!'),
    ],
  ),
  Talk(
    'd2_airport',
    'В аеропорту',
    'Твій рейс затримується',
    level: 'A2',
    groups: ['transport', 'travel'],
    isDialogue: true,
    [
      Say(
        'd2_airport1',
        'Hello. Can I see your ticket, please?',
        'Добрий день. Можна ваш квиток?',
        partner: true,
      ),
      Say('d2_airport2', 'Here you are.', 'Ось, будь ласка.'),
      Say(
        'd2_airport3',
        'Your flight is late. It leaves at six.',
        'Ваш рейс затримується. Виліт о шостій.',
        partner: true,
      ),
      Say(
        'd2_airport4',
        'Oh no. And where is my luggage?',
        'О ні. А де мій багаж?',
      ),
      Say(
        'd2_airport5',
        'Your luggage is in Spain.',
        'Ваш багаж в Іспанії.',
        partner: true,
      ),
      Say(
        'd2_airport6',
        'In Spain? But I am going to London!',
        'В Іспанії? Але я лечу до Лондона!',
      ),
    ],
  ),
  Talk(
    'd2_interview',
    'Співбесіда',
    'Ти хочеш нову роботу в IT',
    level: 'A2',
    groups: ['work2', 'it_basic', 'past'],
    isDialogue: true,
    [
      Say(
        'd2_interview1',
        'Tell me about your last job.',
        'Розкажіть про свою останню роботу.',
        partner: true,
      ),
      Say(
        'd2_interview2',
        'I was a driver, but now I am learning to code.',
        'Я був водієм, а тепер вчуся програмувати.',
      ),
      Say(
        'd2_interview3',
        'Why do you want this job?',
        'Чому ви хочете цю роботу?',
        partner: true,
      ),
      Say(
        'd2_interview4',
        'Because I like computers and I learn fast.',
        'Бо я люблю комп\'ютери і швидко вчуся.',
      ),
      Say(
        'd2_interview5',
        'Do you know a programming language?',
        'Ви знаєте якусь мову програмування?',
        partner: true,
      ),
      Say(
        'd2_interview6',
        'A little Python. I made a small app.',
        'Трохи Python. Я зробив невеликий застосунок.',
      ),
      Say(
        'd2_interview7',
        'Interesting! When can you start?',
        'Цікаво! Коли можете почати?',
        partner: true,
      ),
      Say('d2_interview8', 'I am ready on Monday.', 'Я готовий у понеділок.'),
    ],
  ),
  Talk(
    'd2_weekend',
    'Плани на вихідні',
    'Друг питає про твої плани',
    level: 'A2',
    groups: ['plans', 'sport', 'nature'],
    isDialogue: true,
    [
      Say(
        'd2_weekend1',
        'What are your plans for the weekend?',
        'Які в тебе плани на вихідні?',
        partner: true,
      ),
      Say(
        'd2_weekend2',
        'I am going to the mountains with my team.',
        'Я їду в гори зі своєю командою.',
      ),
      Say(
        'd2_weekend3',
        'Sounds great! Can I come too?',
        'Звучить чудово! Можна мені з вами?',
        partner: true,
      ),
      Say(
        'd2_weekend4',
        'Maybe. Can you swim? There is a cold river.',
        'Можливо. Ти вмієш плавати? Там холодна річка.',
      ),
      Say(
        'd2_weekend5',
        'Not really. But I can play the guitar.',
        'Не дуже. Зате я граю на гітарі.',
        partner: true,
      ),
      Say(
        'd2_weekend6',
        'Perfect. You can play, and we can swim.',
        'Чудово. Ти граєш, а ми плаваємо.',
      ),
    ],
  ),
  Talk(
    'd2_bug',
    'Баг у коді',
    'Друг бачить, що ти злий',
    level: 'A2',
    groups: ['it_code', 'ai_docs', 'feelings'],
    isDialogue: true,
    [
      Say(
        'd2_bug1',
        'Why are you so angry?',
        'Чому ти такий злий?',
        partner: true,
      ),
      Say(
        'd2_bug2',
        'There is a bug in my code, and I can not find it.',
        'У моєму коді баг, і я не можу його знайти.',
      ),
      Say(
        'd2_bug3',
        'What does the error say?',
        'Що каже помилка?',
        partner: true,
      ),
      Say(
        'd2_bug4',
        'It says: something went wrong.',
        'Там написано: щось пішло не так.',
      ),
      Say(
        'd2_bug5',
        'Ask the AI model. Write a good prompt.',
        'Спитай модель ШІ. Напиши добрий запит.',
        partner: true,
      ),
      Say(
        'd2_bug6',
        'I did. The answer was: maybe the bug is you.',
        'Я спитав. Відповідь була: може, баг це ти.',
      ),
    ],
  ),
  // ---------- Рівень B1 ----------
  Talk(
    'd3_flat',
    'Оренда квартири',
    'Ти дзвониш власнику квартири',
    level: 'B1',
    groups: ['home2', 'money'],
    isDialogue: true,
    [
      Say(
        'd3_flat1',
        'Hello, I am calling about the flat. Is it still available?',
        'Добрий день, я дзвоню щодо квартири. Вона ще вільна?',
      ),
      Say(
        'd3_flat2',
        'Yes, it is. It has two rooms and new furniture.',
        'Так. Там дві кімнати і нові меблі.',
        partner: true,
      ),
      Say('d3_flat3', 'How much is the rent?', 'Яка оренда?'),
      Say(
        'd3_flat4',
        'Five hundred pounds a month. The bills are not included.',
        'П\'ятсот фунтів на місяць. Комунальні окремо.',
        partner: true,
      ),
      Say('d3_flat5', 'And what are the neighbours like?', 'А які там сусіди?'),
      Say(
        'd3_flat6',
        'They are very friendly. One of them plays the drums, but only on Sundays.',
        'Дуже привітні. Один грає на барабанах, але тільки в неділю.',
        partner: true,
      ),
      Say(
        'd3_flat7',
        'Hmm. Can I see the flat tomorrow?',
        'Хм. Можна подивитися квартиру завтра?',
      ),
    ],
  ),
  Talk(
    'd3_restaurant',
    'У ресторані',
    'Ти замовляєш вечерю',
    level: 'B1',
    groups: ['food2', 'money'],
    isDialogue: true,
    [
      Say(
        'd3_restaurant1',
        'Good evening. Are you ready to order?',
        'Добрий вечір. Ви готові замовити?',
        partner: true,
      ),
      Say(
        'd3_restaurant2',
        'Not yet. What do you recommend?',
        'Ще ні. Що ви порадите?',
      ),
      Say(
        'd3_restaurant3',
        'The fish is very fresh today. It is our most popular dish.',
        'Риба сьогодні дуже свіжа. Це наша найпопулярніша страва.',
        partner: true,
      ),
      Say('d3_restaurant4', 'Does it come with vegetables?', 'Вона з овочами?'),
      Say(
        'd3_restaurant5',
        'Yes, and the recipe is a secret of our chef.',
        'Так, а рецепт секрет нашого шеф-кухаря.',
        partner: true,
      ),
      Say(
        'd3_restaurant6',
        'Great, I will have the fish. Can I pay by card?',
        'Чудово, я візьму рибу. Можна заплатити карткою?',
      ),
      Say('d3_restaurant7', 'Of course.', 'Звичайно.', partner: true),
    ],
  ),
  Talk(
    'd3_hotel',
    'Реєстрація в готелі',
    'Ти приїхав у готель пізно ввечері',
    level: 'B1',
    groups: ['travel2', 'travel'],
    isDialogue: true,
    [
      Say(
        'd3_hotel1',
        'Good evening. Do you have a booking?',
        'Добрий вечір. У вас є бронювання?',
        partner: true,
      ),
      Say(
        'd3_hotel2',
        'Yes, for three nights. Sorry, I am late. There was a long delay.',
        'Так, на три ночі. Вибачте за запізнення, була довга затримка.',
      ),
      Say(
        'd3_hotel3',
        'No problem. Can I see your passport, please?',
        'Нічого страшного. Можна ваш паспорт?',
        partner: true,
      ),
      Say('d3_hotel4', 'Here you are.', 'Ось, будь ласка.'),
      Say(
        'd3_hotel5',
        'Thank you. Your room is on the fourth floor. Do you need help with your suitcase?',
        'Дякую. Ваша кімната на четвертому поверсі. Допомогти з валізою?',
        partner: true,
      ),
      Say(
        'd3_hotel6',
        'No, thank you. Is breakfast included?',
        'Ні, дякую. Сніданок входить?',
      ),
      Say(
        'd3_hotel7',
        'Yes, from seven to ten.',
        'Так, із сьомої до десятої.',
        partner: true,
      ),
    ],
  ),
  Talk(
    'd3_meeting',
    'На нараді',
    'Керівник питає про проєкт',
    level: 'B1',
    groups: ['work3', 'it_dev'],
    isDialogue: true,
    [
      Say(
        'd3_meeting1',
        'So, how is the new feature going?',
        'Ну, як просувається нова функція?',
        partner: true,
      ),
      Say(
        'd3_meeting2',
        'I have finished the main function, but I have not written all the tests yet.',
        'Я закінчив головну функцію, але ще не написав усі тести.',
      ),
      Say(
        'd3_meeting3',
        'Will you be ready before the deadline?',
        'Встигнете до терміну?',
        partner: true,
      ),
      Say(
        'd3_meeting4',
        'I think so, unless the client changes his mind again.',
        'Думаю, так, якщо клієнт знову не передумає.',
      ),
      Say(
        'd3_meeting5',
        'He has already changed it twice this week.',
        'Він уже двічі передумав цього тижня.',
        partner: true,
      ),
      Say(
        'd3_meeting6',
        'Then I suggest we freeze the plan until Friday.',
        'Тоді пропоную заморозити план до п\'ятниці.',
      ),
      Say(
        'd3_meeting7',
        'Good idea. Send me a short report tomorrow.',
        'Гарна ідея. Надішліть мені завтра короткий звіт.',
        partner: true,
      ),
    ],
  ),
  Talk(
    'd3_server',
    'Сервер упав',
    'Колега повідомляє про проблему',
    level: 'B1',
    groups: ['it_systems', 'it_code'],
    isDialogue: true,
    [
      Say(
        'd3_server1',
        'The website is not working. Have you seen the error?',
        'Сайт не працює. Ти бачив помилку?',
        partner: true,
      ),
      Say(
        'd3_server2',
        'Yes, the server can not connect to the database.',
        'Так, сервер не може підключитися до бази даних.',
      ),
      Say(
        'd3_server3',
        'Is it a network problem?',
        'Це проблема з мережею?',
        partner: true,
      ),
      Say(
        'd3_server4',
        'I do not think so. Somebody has changed the password of the database account.',
        'Не думаю. Хтось змінив пароль облікового запису бази даних.',
      ),
      Say(
        'd3_server5',
        'Oh no. That was me. For security reasons.',
        'Ой. Це був я. З міркувань безпеки.',
        partner: true,
      ),
      Say(
        'd3_server6',
        'Then please give the server access again. And next time, tell me first.',
        'Тоді, будь ласка, дай серверу доступ знову. І наступного разу скажи мені спочатку.',
      ),
    ],
  ),
  Talk(
    'd3_ai_agent',
    'Агент ШІ',
    'Друг питає, як ти користуєшся ШІ',
    level: 'B1',
    groups: ['ai_tech', 'opinion'],
    isDialogue: true,
    [
      Say(
        'd3_ai_agent1',
        'Do you really use an AI agent for your work?',
        'Ти справді користуєшся агентом ШІ для роботи?',
        partner: true,
      ),
      Say(
        'd3_ai_agent2',
        'Yes, it writes code, runs the tests and explains the errors.',
        'Так, він пише код, запускає тести і пояснює помилки.',
      ),
      Say(
        'd3_ai_agent3',
        'Is the accuracy good?',
        'А точність хороша?',
        partner: true,
      ),
      Say(
        'd3_ai_agent4',
        'Usually, yes. However, I always check the output.',
        'Зазвичай так. Однак я завжди перевіряю результат.',
      ),
      Say(
        'd3_ai_agent5',
        'In my opinion, people will forget how to program.',
        'На мою думку, люди забудуть, як програмувати.',
        partner: true,
      ),
      Say(
        'd3_ai_agent6',
        'I do not agree. I have learned more since I started using it.',
        'Я не згоден. Відколи я ним користуюся, я навчився більшого.',
      ),
    ],
  ),
  Talk(
    'd3_course',
    'Курси англійської',
    'Ти розповідаєш другові про навчання',
    level: 'B1',
    groups: ['education', 'perfect', 'character'],
    isDialogue: true,
    [
      Say(
        'd3_course1',
        'You speak much better now. What has happened?',
        'Ти тепер говориш набагато краще. Що сталося?',
        partner: true,
      ),
      Say(
        'd3_course2',
        'I have taken an online course, and I practise every day.',
        'Я пройшов онлайн-курс і практикуюся щодня.',
      ),
      Say(
        'd3_course3',
        'Was the exam difficult?',
        'Іспит був складний?',
        partner: true,
      ),
      Say(
        'd3_course4',
        'A bit. I made some mistakes, but I passed.',
        'Трохи. Я зробив кілька помилок, але склав.',
      ),
      Say(
        'd3_course5',
        'I am too shy to speak English.',
        'А я надто сором\'язливий, щоб говорити англійською.',
        partner: true,
      ),
      Say(
        'd3_course6',
        'Be patient and confident. Practice is the only secret.',
        'Будь терплячим і впевненим. Практика це єдиний секрет.',
      ),
    ],
  ),
  // ---------- Рівень B2 ----------
  Talk(
    'd4_interview',
    'Співбесіда',
    'Ти проходиш співбесіду на посаду в IT',
    level: 'B2',
    groups: ['career', 'discussion'],
    isDialogue: true,
    [
      Say(
        'd4_interview1',
        'Thank you for coming. Could you tell me a bit about yourself?',
        'Дякую, що прийшли. Розкажіть трохи про себе.',
        partner: true,
      ),
      Say(
        'd4_interview2',
        'Of course. I have worked in support for five years, and now I want to build a career in testing.',
        'Звісно. П\'ять років я працюю в підтримці, а тепер хочу будувати кар\'єру в тестуванні.',
      ),
      Say(
        'd4_interview3',
        'What would you say is your greatest strength?',
        'Яку свою сильну сторону ви назвали б головною?',
        partner: true,
      ),
      Say(
        'd4_interview4',
        'I am patient, and I always try to understand the problem before I fix it.',
        'Я терплячий і завжди намагаюся зрозуміти проблему, перш ніж її виправляти.',
      ),
      Say('d4_interview5', 'And your weakness?', 'А слабку?', partner: true),
      Say(
        'd4_interview6',
        'Sometimes I spend too much time on details. I am working on it.',
        'Іноді я витрачаю забагато часу на деталі. Я над цим працюю.',
      ),
      Say(
        'd4_interview7',
        'Good answer. Do you have any questions for us?',
        'Гарна відповідь. Маєте запитання до нас?',
        partner: true,
      ),
      Say(
        'd4_interview8',
        'Yes. What would a typical day look like in this role?',
        'Так. Який вигляд мав би звичайний день на цій посаді?',
      ),
    ],
  ),
  Talk(
    'd4_meeting',
    'Нарада про запуск',
    'Команда обговорює терміни запуску',
    level: 'B2',
    groups: ['business', 'linkers3'],
    isDialogue: true,
    [
      Say(
        'd4_meeting1',
        'Right, the first point on the agenda is the launch date.',
        'Отже, перше питання в порядку денному це дата запуску.',
        partner: true,
      ),
      Say(
        'd4_meeting2',
        'I am afraid we will not be ready by March. Several features are still not finished.',
        'Боюся, до березня ми не встигнемо. Кілька функцій ще не готові.',
      ),
      Say(
        'd4_meeting3',
        'But the budget is already approved. Moreover, the client is waiting.',
        'Але бюджет уже затверджено. Більше того, клієнт чекає.',
        partner: true,
      ),
      Say(
        'd4_meeting4',
        'I understand. What if we launch the main features first and the rest later?',
        'Розумію. А якщо спершу запустити основні функції, а решту пізніше?',
      ),
      Say(
        'd4_meeting5',
        'That could work. Can you send me a proposal by Friday?',
        'Це може спрацювати. Надішлете мені пропозицію до п\'ятниці?',
        partner: true,
      ),
      Say(
        'd4_meeting6',
        'Sure. Meanwhile, let us make security our top priority.',
        'Звісно. А тим часом зробімо безпеку головним пріоритетом.',
      ),
    ],
  ),
  Talk(
    'd4_incident',
    'Сервер упав',
    'Нічний дзвінок: щось зламалося',
    level: 'B2',
    groups: ['it_cloud', 'it_security'],
    isDialogue: true,
    [
      Say(
        'd4_incident1',
        'Sorry to call so late. The website has been down for twenty minutes.',
        'Вибач, що так пізно. Сайт не працює вже двадцять хвилин.',
        partner: true,
      ),
      Say(
        'd4_incident2',
        'Did you check the monitoring? What does it say?',
        'Ти дивився моніторинг? Що там?',
      ),
      Say(
        'd4_incident3',
        'Latency went up, and then all the containers stopped.',
        'Затримка зросла, а потім усі контейнери зупинилися.',
        partner: true,
      ),
      Say(
        'd4_incident4',
        'Was anything deployed this evening?',
        'Сьогодні ввечері щось розгортали?',
      ),
      Say(
        'd4_incident5',
        'Yes, a security patch. Maybe the configuration was changed.',
        'Так, латку безпеки. Можливо, змінили налаштування.',
        partner: true,
      ),
      Say(
        'd4_incident6',
        'Then roll it back, and we will find the cause tomorrow. Do not panic, it is not a data breach.',
        'Тоді відкоти її, а причину знайдемо завтра. Не панікуй, це не витік даних.',
      ),
    ],
  ),
  Talk(
    'd4_doctor',
    'У лікаря',
    'Ти розповідаєш лікарю, що болить',
    level: 'B2',
    groups: ['health2'],
    isDialogue: true,
    [
      Say(
        'd4_doctor1',
        'Good morning. What seems to be the problem?',
        'Добрий ранок. Що вас турбує?',
        partner: true,
      ),
      Say(
        'd4_doctor2',
        'I have been under the weather for a week. I have a headache and I cannot sleep.',
        'Я нездужаю вже тиждень. Болить голова, і я не можу спати.',
      ),
      Say(
        'd4_doctor3',
        'Have you been under a lot of stress recently?',
        'Останнім часом у вас було багато стресу?',
        partner: true,
      ),
      Say(
        'd4_doctor4',
        'Yes, I have a big deadline at work, and I sit at the computer all day.',
        'Так, на роботі великий дедлайн, і я цілий день сиджу за комп\'ютером.',
      ),
      Say(
        'd4_doctor5',
        'I will give you a prescription, but you also need some exercise and fresh air.',
        'Я випишу рецепт, але вам ще потрібні фізичні вправи і свіже повітря.',
        partner: true,
      ),
      Say(
        'd4_doctor6',
        'Thank you. How long will it take to recover?',
        'Дякую. Скільки часу знадобиться, щоб одужати?',
      ),
      Say(
        'd4_doctor7',
        'If you follow my advice, about a week. And no laptop in bed!',
        'Якщо дотримуватиметеся порад, десь тиждень. І ніякого ноутбука в ліжку!',
        partner: true,
      ),
    ],
  ),
  Talk(
    'd4_ai_review',
    'ШІ вигадує',
    'Ви з колегою перевіряєте модель ШІ',
    level: 'B2',
    groups: ['ai_models', 'science'],
    isDialogue: true,
    [
      Say(
        'd4_ai_review1',
        'Have you seen the results of the new model?',
        'Ти бачив результати нової моделі?',
        partner: true,
      ),
      Say(
        'd4_ai_review2',
        'Yes. It is better on every benchmark, but it still hallucinates.',
        'Так. Вона краща в кожному бенчмарку, але досі галюцинує.',
      ),
      Say(
        'd4_ai_review3',
        'What do you mean?',
        'Що ти маєш на увазі?',
        partner: true,
      ),
      Say(
        'd4_ai_review4',
        'I asked it about our library, and it invented a function that does not exist.',
        'Я спитав її про нашу бібліотеку, і вона вигадала функцію, якої не існує.',
      ),
      Say(
        'd4_ai_review5',
        'That is why we need to evaluate it on our own data.',
        'Саме тому треба оцінювати її на наших власних даних.',
        partner: true,
      ),
      Say(
        'd4_ai_review6',
        'Agreed. We should also check the training data for bias.',
        'Згоден. Ще варто перевірити навчальні дані на упередження.',
      ),
    ],
  ),
  Talk(
    'd4_friends',
    'Помирилися',
    'Ти миришся з другом після сварки',
    level: 'B2',
    groups: ['feelings2', 'idioms'],
    isDialogue: true,
    [
      Say(
        'd4_friends1',
        'Listen, I am sorry about yesterday. I should not have shouted at you.',
        'Слухай, вибач за вчорашнє. Не треба було на тебе кричати.',
      ),
      Say(
        'd4_friends2',
        'To be honest, I was really disappointed.',
        'Чесно кажучи, я був дуже розчарований.',
        partner: true,
      ),
      Say(
        'd4_friends3',
        'I know. I was stressed, but that is not an excuse.',
        'Знаю. Я був у стресі, але це не виправдання.',
      ),
      Say(
        'd4_friends4',
        'Thank you for saying that. I am grateful you called.',
        'Дякую, що ти це сказав. Я вдячний, що ти подзвонив.',
        partner: true,
      ),
      Say(
        'd4_friends5',
        'So are we on the same page again?',
        'То ми знову на одній хвилі?',
      ),
      Say(
        'd4_friends6',
        'Of course. But next time, the pizza is on you.',
        'Звісно. Але наступного разу піца за твій рахунок.',
        partner: true,
      ),
    ],
  ),
  Talk(
    'd4_debate',
    'Суперечка про місто',
    'Ви сперечаєтеся, чи закривати центр для машин',
    level: 'B2',
    groups: ['society', 'discussion', 'conditionals'],
    isDialogue: true,
    [
      Say(
        'd4_debate1',
        'I think the government should close the city centre to cars.',
        'Я вважаю, що уряд має закрити центр міста для машин.',
        partner: true,
      ),
      Say(
        'd4_debate2',
        'I see your point, but what about people who work there?',
        'Я розумію твою думку, але як щодо людей, які там працюють?',
      ),
      Say(
        'd4_debate3',
        'If there were more buses, they would not need cars.',
        'Якби було більше автобусів, машини їм були б не потрібні.',
        partner: true,
      ),
      Say(
        'd4_debate4',
        'Maybe. But is there any evidence that it works?',
        'Можливо. Але чи є докази, що це працює?',
      ),
      Say(
        'd4_debate5',
        'Yes, it has already been done in many European cities.',
        'Так, це вже зробили в багатьох європейських містах.',
        partner: true,
      ),
      Say(
        'd4_debate6',
        'Fine, you have convinced me. Let us find a compromise: no cars at weekends.',
        'Гаразд, ти мене переконав. Знайдімо компроміс: без машин на вихідних.',
      ),
    ],
  ),
];

List<Talk> get allTalks => [...sentenceSets, ...dialogues];
