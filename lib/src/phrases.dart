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
];

List<Talk> get allTalks => [...sentenceSets, ...dialogues];
