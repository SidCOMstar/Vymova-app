// Створено tools/grammar/build_grammar.py, не редагувати вручну.
// Зміст: tools/grammar/content/en.txt

import 'edition.dart';
import 'grammar.dart';

const enGrammar = <GrammarTopic>[
  GrammarTopic(
    id: 'sound_stress',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'Word stress and the schwa',
    titleUk: 'Наголос і ненаголошені голосні',
    blocks: [
      GText(
        'Наголос в англійській не позначають на письмі, тому вчи його разом зі словом. У словнику він стоїть у транскрипції перед складом: **ˈ**.',
      ),
      GText(
        'Ненаголошені голосні слабшають до короткого нечіткого звука **ə** (шва). Це найчастіший звук мови: **a**bout, teach**er**, probl**e**m.',
      ),
      GTable([
        ['Слово', 'Звучить'],
        ['about', 'əˈbaʊt'],
        if (!isUsa) ['banana', 'bəˈnɑːnə'],
        if (isUsa) ['banana', 'bəˈnænə'],
        if (!isUsa) ['problem', 'ˈprɒbləm'],
        if (isUsa) ['problem', 'ˈprɑːbləm'],
      ]),
      GEx('about', 'про, приблизно'),
      GEx('The banana is on the table.', 'Банан на столі.'),
      GTip(
        'Не вимовляй кожну букву однаково чітко. Якщо ненаголошені склади короткі й тихі, тебе розуміють легше.',
      ),
      GText(
        'Іноді наголос змінює частину мови: **ˈrecord** (запис) і **reˈcord** (записувати), **ˈpresent** (подарунок) і **preˈsent** (представляти).',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_th',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'Sounds: th, w, v, h, ng',
    titleUk: 'Звуки, яких нема в українській',
    blocks: [
      GText(
        '**th** вимовляють із кінчиком язика між зубами. Глухий **θ**: think, three. Дзвінкий **ð**: this, mother.',
      ),
      GText(
        '**w** — губи трубочкою, як коротке «у»: we, water. **v** — верхні зуби торкаються нижньої губи: very.',
      ),
      GText(
        '**h** — лише легкий видих, без хрипу: house. **ng** (**ŋ**) — «н» задньою частиною язика, без «г» у кінці: sing.',
      ),
      GEx('I think this is their mother.', 'Думаю, це їхня мама.'),
      GEx('We have very warm weather.', 'У нас дуже тепла погода.'),
      GEx('She is singing a long song.', 'Вона співає довгу пісню.'),
      GTip(
        'Якщо сказати «сінк» замість think, вийде інше слово: **sink** (раковина). Потренуй пари в «Тренажері звуків».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_vowels',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'Long and short vowels',
    titleUk: 'Довгі й короткі голосні',
    blocks: [
      GText('Довжина й якість голосного змінюють значення слова.'),
      GTable([
        ['Короткий', 'Довгий'],
        ['ship (корабель)', 'sheep (вівця)'],
        ['full (повний)', 'fool (дурень)'],
        ['live (жити)', 'leave (їхати геть)'],
      ]),
      GEx('The sheep is on the ship.', 'Вівця на кораблі.'),
      GEx('I live here, but I want to leave.', 'Я живу тут, але хочу поїхати.'),
      GText(
        'Короткі голосні не просто коротші, вони ще й розслабленіші: у **ship** звук між «і» та «и».',
      ),
      GTip(
        'Дзвінкий приголосний у кінці не оглушуй: **bad** (поганий) і **bat** (кажан) — різні слова, а голосний перед дзвінким трохи довший.',
      ),
    ],
  ),
  if (!isUsa)
    GrammarTopic(
      id: 'sound_r',
      part: GrammarPart.sound,
      level: 'A2',
      title: 'The British R',
      titleUk: 'Британське R',
      blocks: [
        GText(
          'У британській вимові **r** звучить лише перед голосним. Після голосного його не чути, а голосний стає довшим.',
        ),
        GTable([
          ['Слово', 'Звучить'],
          ['red', 'red'],
          ['car', 'kɑː'],
          ['work', 'wɜːk'],
        ]),
        GEx('My car is red.', 'Моя машина червона.'),
        GEx('I work in the park.', 'Я працюю в парку.'),
        GText(
          'Якщо наступне слово починається з голосного, **r** повертається: **far away** звучить разом, з чутним r.',
        ),
        GEx('It is not far away.', 'Це недалеко.'),
        GTip(
          'Англійське r не тремтить, як українське «р». Кінчик язика піднятий, але нічого не торкається.',
        ),
      ],
    ),
  if (isUsa)
    GrammarTopic(
      id: 'sound_r',
      part: GrammarPart.sound,
      level: 'A2',
      title: 'The American R and flap T',
      titleUk: 'Американські R і T',
      blocks: [
        GText(
          'В американській вимові **r** чути завжди, також після голосного: **car**, **work**, **teacher**. Язик не тремтить і нічого не торкається.',
        ),
        GEx('My car is red.', 'Моя машина червона.'),
        GEx('I work in the park.', 'Я працюю в парку.'),
        GText(
          'Між голосними **t** перетворюється на швидкий дзвінкий звук, схожий на коротке «д»: **water**, **better**, **city**.',
        ),
        GEx('I need some water.', 'Мені потрібна вода.'),
        GEx('This city is getting better.', 'Це місто стає кращим.'),
        GTip(
          'Через це **writer** і **rider** звучать майже однаково. Зрозуміти допомагає речення.',
        ),
      ],
    ),
  GrammarTopic(
    id: 'sound_silent',
    part: GrammarPart.sound,
    level: 'A2',
    title: 'Silent letters',
    titleUk: 'Німі букви',
    blocks: [
      GText('Багато букв пишуть, але не вимовляють.'),
      GTable([
        ['Букви', 'Приклади'],
        ['k перед n', 'know, knife, knee'],
        ['w перед r', 'write, wrong'],
        ['b після m', 'climb, thumb'],
        ['gh', 'night, daughter, though'],
        ['l', 'walk, talk, half'],
        ['t', 'listen, castle'],
      ]),
      GEx('I know the answer.', 'Я знаю відповідь.'),
      GEx(
        'Listen and write the right word.',
        'Слухай і напиши правильне слово.',
      ),
      GEx('Did you climb at night?', 'Ви лізли вночі?'),
    ],
  ),
  GrammarTopic(
    id: 'sound_endings',
    part: GrammarPart.sound,
    level: 'A2',
    title: 'Endings -s and -ed',
    titleUk: 'Як читати закінчення -s і -ed',
    blocks: [
      GTable([
        ['Закінчення', 'Після чого', 'Приклад'],
        ['-s [s]', 'глухі', 'cats, works'],
        ['-s [z]', 'дзвінкі й голосні', 'dogs, plays'],
        ['-es [ɪz]', 's, z, sh, ch, x', 'boxes, watches'],
        ['-ed [t]', 'глухі', 'worked, washed'],
        ['-ed [d]', 'дзвінкі й голосні', 'played, lived'],
        ['-ed [ɪd]', 't, d', 'wanted, needed'],
      ]),
      if (!isUsa)
        GEx(
          'She watches films and plays games.',
          'Вона дивиться фільми і грає в ігри.',
        ),
      if (isUsa)
        GEx(
          'She watches movies and plays games.',
          'Вона дивиться фільми і грає в ігри.',
        ),
      GEx(
        'I worked, played and wanted to sleep.',
        'Я працював, грав і хотів спати.',
      ),
      GTip(
        'Окремий склад «ід» чути лише після t і d. **Worked** — це один склад, [t] у кінці, а не «воркед».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_linking',
    part: GrammarPart.sound,
    level: 'B1',
    title: 'Linking and weak forms',
    titleUk: 'Зв\'язне мовлення',
    blocks: [
      GText(
        'У живій мові слова зливаються. Кінцевий приголосний переходить до наступного голосного: **an apple** звучить як «ə-næpl».',
      ),
      GText(
        'Службові слова мають слабку форму: **can** kən, **to** tə, **and** ən, **of** əv.',
      ),
      GEx('I can do it.', 'Я можу це зробити.'),
      GEx('A cup of tea and an apple.', 'Чашка чаю і яблуко.'),
      GTip(
        '**Can** слабке, а **can\'t** завжди сильне. Саме за силою, а не за «т» у кінці, їх розрізняють на слух.',
      ),
      GEx(
        'I can swim, but I can\'t dive.',
        'Я вмію плавати, але не вмію пірнати.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_intonation',
    part: GrammarPart.sound,
    level: 'A2',
    title: 'Intonation',
    titleUk: 'Інтонація',
    blocks: [
      GText(
        'Голос **спадає** у ствердженнях і в питаннях зі словами what, where, why. Голос **зростає** в питаннях, на які відповідають «так» чи «ні».',
      ),
      GEx('Where do you live?', 'Де ти живеш?'),
      GEx('Do you live here?', 'Ти живеш тут?'),
      GText(
        'Найважливіше слово речення вимовляють сильніше. Від цього змінюється зміст.',
      ),
      GEx('I didn\'t say he stole it.', 'Я не казав, що він це вкрав.'),
      GTip(
        'Рівна інтонація українською звучить нейтрально, а носію мови може здатися нудьгою чи невдоволенням. У проханнях і подяках більше грай голосом.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'spell_plural',
    part: GrammarPart.spell,
    level: 'A1',
    title: 'Spelling the plural',
    titleUk: 'Правопис множини',
    blocks: [
      GTable([
        ['Правило', 'Приклад'],
        ['звичайно + s', 'book → books'],
        ['s, x, z, ch, sh + es', 'box → boxes'],
        ['приголосний + y → ies', 'city → cities'],
        ['голосний + y + s', 'day → days'],
        ['f, fe → ves', 'knife → knives'],
        ['деякі на o + es', 'tomato → tomatoes'],
      ]),
      GText(
        'Є неправильні форми, їх треба запам\'ятати: **man → men**, **woman → women**, **child → children**, **foot → feet**, **tooth → teeth**, **mouse → mice**, **person → people**. Слова **sheep** і **fish** не змінюються.',
      ),
      GEx('Two boxes and three knives.', 'Дві коробки і три ножі.'),
      GEx('The children have small feet.', 'У дітей маленькі ноги.'),
    ],
  ),
  GrammarTopic(
    id: 'spell_capitals',
    part: GrammarPart.spell,
    level: 'A1',
    title: 'Capital letters',
    titleUk: 'Велика буква',
    blocks: [
      GText('Англійською з великої букви пишуть більше слів, ніж українською:'),
      GTable([
        ['Що', 'Приклад'],
        ['я (завжди)', 'I'],
        ['дні та місяці', 'Monday, July'],
        ['мови й національності', 'English, Ukrainian'],
        ['свята', 'Christmas'],
        ['посада перед ім\'ям', 'Doctor Smith'],
      ]),
      GEx('On Monday I speak English.', 'У понеділок я говорю англійською.'),
      GEx('My birthday is in July.', 'Мій день народження в липні.'),
      GTip('Пори року пишуть з малої: **spring**, **winter**.'),
    ],
  ),
  GrammarTopic(
    id: 'spell_double',
    part: GrammarPart.spell,
    level: 'A2',
    title: 'Doubling and dropping letters',
    titleUk: 'Подвоєння й випадання букв',
    blocks: [
      GTable([
        ['Правило', 'Приклад'],
        ['короткий наголошений склад: подвоюємо', 'stop → stopping, stopped'],
        ['німе e випадає перед -ing', 'make → making'],
        ['приголосний + y → ied, але ying', 'study → studied, studying'],
        ['ie → ying', 'lie → lying'],
        ['прикметник: те саме', 'big → bigger'],
      ]),
      GEx('He stopped running.', 'Він перестав бігти.'),
      GEx(
        'She studied while I was making tea.',
        'Вона вчилася, поки я робив чай.',
      ),
      GTip(
        'Якщо наголос не на останньому складі, букву не подвоюють: **open → opening**, **visit → visited**.',
      ),
      if (!isUsa)
        GText(
          'Британський виняток — кінцеве **l**: travel → **travelling**. Американці пишуть traveling.',
        ),
      if (isUsa)
        GText(
          'Американці не подвоюють **l** у ненаголошеному складі: travel → **traveling**. Британці пишуть travelling.',
        ),
    ],
  ),
  GrammarTopic(
    id: 'spell_apostrophe',
    part: GrammarPart.spell,
    level: 'A2',
    title: 'The apostrophe',
    titleUk: 'Апостроф',
    blocks: [
      GText(
        'Апостроф має дві роботи: показує **пропущені букви** (don\'t = do not) і **чиє** це (Anna\'s car).',
      ),
      GTable([
        ['Чиє', 'Приклад'],
        ['один власник', 'my brother\'s room'],
        ['множина на -s', 'my parents\' house'],
        ['множина без -s', 'the children\'s toys'],
      ]),
      GEx('It\'s my sister\'s phone.', 'Це телефон моєї сестри.'),
      GEx('The dog wants its ball.', 'Собака хоче свій м\'яч.'),
      GTip(
        '**It\'s** = it is. **Its** = його, її. У множині апостроф не ставлять: two cats, а не two cat\'s.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'spell_homophones',
    part: GrammarPart.spell,
    level: 'A2',
    title: 'Sound the same, spelled differently',
    titleUk: 'Звучать однаково, пишуться по-різному',
    blocks: [
      GTable([
        ['Слово', 'Значення'],
        ['their', 'їхній'],
        ['there', 'там'],
        ['they\'re', 'вони є'],
        ['your', 'твій'],
        ['you\'re', 'ти є'],
        ['to', 'до'],
        ['too', 'також, занадто'],
        ['two', 'два'],
      ]),
      GEx('They\'re there with their dog.', 'Вони там зі своєю собакою.'),
      GEx(
        'You\'re right, your car is too small.',
        'Ти маєш рацію, твоя машина замала.',
      ),
      GEx('Two friends want to come too.', 'Двоє друзів теж хочуть прийти.'),
    ],
  ),
  GrammarTopic(
    id: 'spell_ie',
    part: GrammarPart.spell,
    level: 'B1',
    title: 'ie or ei, and silent e',
    titleUk: 'ie чи ei та німе e',
    blocks: [
      GText(
        'Шкільне правило: **i перед e, але не після c**, коли звук довгий «і»: bel**ie**ve, p**ie**ce, але rec**ei**ve, c**ei**ling. Винятки: **seize**, **weird**, **protein**.',
      ),
      GText(
        'Німе **e** в кінці робить голосний таким, як в алфавіті: hat → **hate**, bit → **bite**, not → **note**.',
      ),
      GEx(
        'I believe you will receive a letter.',
        'Вірю, що ти отримаєш листа.',
      ),
      GEx('I hate this hat.', 'Я ненавиджу цей капелюх.'),
    ],
  ),
  GrammarTopic(
    id: 'spell_comma',
    part: GrammarPart.spell,
    level: 'B1',
    title: 'Commas',
    titleUk: 'Кома',
    blocks: [
      GText('Англійською ком менше, ніж українською.'),
      GTable([
        ['Де', 'Приклад'],
        ['після підрядного на початку', 'If it rains, we stay.'],
        ['підрядне в кінці: без коми', 'We stay if it rains.'],
        ['перед that: без коми', 'I know that he is here.'],
        ['додаткова інформація', 'My son, who is five, sings.'],
      ]),
      GEx('I know that you are right.', 'Я знаю, що ти маєш рацію.'),
      GEx('If you want, we can go.', 'Якщо хочеш, можемо піти.'),
      GTip(
        'Українці часто ставлять кому перед **that** і **because**. Англійською її там не ставлять.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'spell_uk_us',
    part: GrammarPart.spell,
    level: 'B1',
    title: 'British and American spelling',
    titleUk: 'Британський і американський правопис',
    blocks: [
      GTable([
        ['Британський', 'Американський'],
        ['colour, favourite', 'color, favorite'],
        ['centre, theatre', 'center, theater'],
        ['organise (і organize)', 'organize'],
        ['travelling', 'traveling'],
        ['defence', 'defense'],
        ['programme (передача)', 'program'],
        ['grey', 'gray'],
      ]),
      if (!isUsa)
        GText(
          'Цей застосунок вчить британського правопису. Обидва правильні, але в одному тексті тримайся одного.',
        ),
      if (isUsa)
        GText(
          'Цей застосунок вчить американського правопису. Обидва правильні, але в одному тексті тримайся одного.',
        ),
      if (!isUsa)
        GEx('Grey is my favourite colour.', 'Сірий — мій улюблений колір.'),
      if (isUsa)
        GEx('Gray is my favorite color.', 'Сірий — мій улюблений колір.'),
      GText(
        'Дати теж різні: 5 липня британець пише **05/07**, а американець **07/05**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_order',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Word order',
    titleUk: 'Порядок слів',
    blocks: [
      GText(
        'В англійській майже нема відмінків, тому роль слова показує його місце: **хто + дія + що + де + коли**.',
      ),
      GTable([
        ['Хто', 'Дія', 'Що', 'Де, коли'],
        ['I', 'drink', 'coffee', 'at home'],
        ['Anna', 'reads', 'books', 'in the evening'],
      ]),
      GEx(
        'I drink coffee at home in the morning.',
        'Я п\'ю каву вдома вранці.',
      ),
      GEx('The dog sees the cat.', 'Собака бачить кота.'),
      GEx('The cat sees the dog.', 'Кіт бачить собаку.'),
      GText(
        'Прикметник стоїть перед іменником і не змінюється: **a big house, big houses**.',
      ),
      GTip(
        'Підмет обов\'язковий завжди. «Холодно» — це **It is cold**, а не «Is cold».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_be',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'The verb to be',
    titleUk: 'Дієслово to be',
    blocks: [
      GText(
        'Українською кажемо «я вдома», а англійською дієслово «бути» потрібне завжди.',
      ),
      GTable([
        ['Хто', 'Теперішній', 'Минулий'],
        ['I', 'am', 'was'],
        ['he, she, it', 'is', 'was'],
        ['we, you, they', 'are', 'were'],
      ]),
      GEx('I am at home.', 'Я вдома.'),
      GEx('She is a doctor.', 'Вона лікарка.'),
      GEx('We were tired yesterday.', 'Ми вчора були втомлені.'),
      GText('Для питання міняємо місцями, для заперечення додаємо **not**.'),
      GEx('Are you ready?', 'Ти готовий?'),
      GEx('He is not here.', 'Його тут нема.'),
      GTip('Вік теж із to be: **I am thirty**, а не «I have thirty».'),
    ],
  ),
  GrammarTopic(
    id: 'gram_articles',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Articles a, an, the',
    titleUk: 'Артиклі a, an, the',
    blocks: [
      GText(
        '**a / an** — один із багатьох, згадуємо вперше. **the** — саме той, про який обоє знають. Без артикля — загалом про все чи про незлічуване.',
      ),
      GTable([
        ['Артикль', 'Коли', 'Приклад'],
        ['a', 'перед приголосним звуком', 'a dog, a university'],
        ['an', 'перед голосним звуком', 'an apple, an hour'],
        ['the', 'відоме, єдине', 'the sun, the door'],
        ['—', 'загалом', 'I like music.'],
      ]),
      GEx(
        'I saw a dog. The dog was black.',
        'Я побачив собаку. Собака був чорний.',
      ),
      GEx('Close the door, please.', 'Зачини двері, будь ласка.'),
      GEx('I like music and coffee.', 'Я люблю музику й каву.'),
      GEx('She is an engineer.', 'Вона інженерка.'),
      GTip(
        'Важить звук, а не буква: **an hour** (h німе), але **a university** (починається зі звука «й»).',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_articles_geo',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Articles with names and places',
    titleUk: 'Артиклі з назвами і місцями',
    blocks: [
      GTable([
        ['Без артикля', 'З the'],
        ['країни: Ukraine, France', 'the UK, the USA, the Netherlands'],
        ['міста: Kyiv, London', 'річки, моря: the Dnipro, the Black Sea'],
        ['окремі гори, озера: Hoverla', 'гірські ланцюги: the Carpathians'],
      ]),
      GEx(
        'Ukraine is bigger than the UK.',
        'Україна більша за Велику Британію.',
      ),
      GEx('The Dnipro flows through Kyiv.', 'Дніпро тече через Київ.'),
      GText(
        'Без артикля: **at home, at work, at school, in bed, by car, for breakfast**.',
      ),
      GTip(
        'Правильно **Ukraine**, без the. Форма «the Ukraine» застаріла й для багатьох образлива.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_countable',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Much, many, some, any',
    titleUk: 'Злічуване й незлічуване',
    blocks: [
      GTable([
        ['', 'Злічуване', 'Незлічуване'],
        ['багато', 'many books', 'much time'],
        ['мало', 'few friends', 'little money'],
        ['багато (будь-що)', 'a lot of books', 'a lot of time'],
        ['скільки?', 'How many?', 'How much?'],
      ]),
      GText(
        '**Some** — у ствердженнях і пропозиціях, **any** — у питаннях і запереченнях.',
      ),
      GEx('How much time do we have?', 'Скільки в нас часу?'),
      GEx(
        'I have some milk, but I don\'t have any eggs.',
        'У мене є молоко, але нема яєць.',
      ),
      GEx('Would you like some tea?', 'Хочеш чаю?'),
      GTip(
        'Незлічувані англійською: **advice, information, news, money, furniture, luggage, work**. Не кажуть «informations», а **The news is good** має однину.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_pronouns',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Pronouns',
    titleUk: 'Займенники',
    blocks: [
      GTable([
        ['Хто', 'Кого, кому', 'Чий', 'Окремо'],
        ['I', 'me', 'my', 'mine'],
        ['you', 'you', 'your', 'yours'],
        ['he', 'him', 'his', 'his'],
        ['she', 'her', 'her', 'hers'],
        ['we', 'us', 'our', 'ours'],
        ['they', 'them', 'their', 'theirs'],
      ]),
      GEx('Give me your phone, please.', 'Дай мені свій телефон, будь ласка.'),
      GEx('This bag is hers, not mine.', 'Ця сумка її, а не моя.'),
      GTip(
        'Українського «свій» нема: кажемо **my, your, his**. **I love my job** — «я люблю свою роботу». Речі й тварини — **it**, а не he чи she.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_there',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'There is, there are',
    titleUk: 'There is і there are',
    blocks: [
      GText(
        'Коли повідомляємо, що щось десь є, починаємо з **there is** (один) або **there are** (багато).',
      ),
      GEx('There is a cat under the table.', 'Під столом кіт.'),
      if (!isUsa)
        GEx('There are three rooms in the flat.', 'У квартирі три кімнати.'),
      if (isUsa)
        GEx(
          'There are three rooms in the apartment.',
          'У квартирі три кімнати.',
        ),
      GEx('Is there a bank near here?', 'Тут поруч є банк?'),
      GTip(
        'Порівняй: **There is a book on the table** (що є на столі) і **The book is on the table** (де книга).',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_questions',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Questions and negatives',
    titleUk: 'Питання і заперечення',
    blocks: [
      GText(
        'Звичайним дієсловам для питання й заперечення потрібен помічник **do, does, did**. Саме дієслово тоді в початковій формі.',
      ),
      GTable([
        ['', 'Теперішній', 'Минулий'],
        ['+', 'She works.', 'She worked.'],
        ['?', 'Does she work?', 'Did she work?'],
        ['−', 'She doesn\'t work.', 'She didn\'t work.'],
      ]),
      GEx('Do you like fish?', 'Ти любиш рибу?'),
      GEx('Where does he work?', 'Де він працює?'),
      GEx('I didn\'t see you.', 'Я тебе не бачив.'),
      GText('Коли питаємо, **хто** робить дію, помічник не потрібен.'),
      GEx('Who lives here?', 'Хто тут живе?'),
      GTip(
        'Подвійного заперечення нема: «я нічого не знаю» — **I don\'t know anything** або **I know nothing**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_prepositions',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'At, in, on',
    titleUk: 'Прийменники at, in, on',
    blocks: [
      GTable([
        ['', 'Час', 'Місце'],
        ['at', 'at 5 o\'clock, at night', 'at the station, at home'],
        if (!isUsa) ['on', 'on Monday, on 5 May', 'on the table, on the wall'],
        if (isUsa) ['on', 'on Monday, on May 5', 'on the table, on the wall'],
        ['in', 'in July, in 2026, in the morning', 'in the room, in Kyiv'],
      ]),
      GEx('The meeting is on Monday at ten.', 'Зустріч у понеділок о десятій.'),
      GEx('I was born in July in Lviv.', 'Я народився в липні у Львові.'),
      GEx('She is at work.', 'Вона на роботі.'),
      GText('Рух: **to** — куди (go to work), але **go home** без to.'),
      GTip(
        'Не перекладай прийменник дослівно: **listen to** music, **wait for** a bus, **depend on** you, **afraid of** dogs.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_comparison',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'Comparison',
    titleUk: 'Порівняння',
    blocks: [
      GTable([
        ['Прикметник', 'Вищий', 'Найвищий'],
        ['короткий: cheap', 'cheaper', 'the cheapest'],
        ['на -y: easy', 'easier', 'the easiest'],
        ['довгий: expensive', 'more expensive', 'the most expensive'],
        ['good', 'better', 'the best'],
        ['bad', 'worse', 'the worst'],
        ['far', 'further', 'the furthest'],
      ]),
      GEx(
        'This phone is cheaper than that one.',
        'Цей телефон дешевший за той.',
      ),
      GEx('It is the best day of my life.', 'Це найкращий день у моєму житті.'),
      GEx(
        'He is as tall as his father.',
        'Він такий самий високий, як батько.',
      ),
      GTip(
        '«Ніж» — це **than**, а не «that». Не поєднуй двох способів: **better**, а не «more better».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_adverbs',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'Adverbs',
    titleUk: 'Прислівники',
    blocks: [
      GText(
        'Прислівник зазвичай має **-ly**: quick → **quickly**, easy → **easily**. Винятки: good → **well**, fast → **fast**, hard → **hard**.',
      ),
      GEx('She speaks English well.', 'Вона добре говорить англійською.'),
      GEx('He works hard.', 'Він тяжко працює.'),
      GText(
        'Слова частоти стоять перед дієсловом, але після to be: **always, usually, often, sometimes, never**.',
      ),
      GEx('I usually get up at seven.', 'Я зазвичай встаю о сьомій.'),
      GEx('She is always busy.', 'Вона завжди зайнята.'),
      GTip(
        '**Hardly** не означає «тяжко»: це «майже не». **I hardly know him** — «я його майже не знаю».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_modals',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'Modal verbs',
    titleUk: 'Модальні дієслова',
    blocks: [
      GText(
        'Після них іде дієслово без to. Закінчення -s вони не мають, а do їм не потрібен.',
      ),
      GTable([
        ['Слово', 'Значення'],
        ['can, could', 'вміти, могти'],
        ['must', 'мусити (так вирішив я)'],
        ['have to', 'доводиться (такі обставини)'],
        ['should', 'варто, слід'],
        ['may, might', 'можливо'],
      ]),
      GEx('Can you help me?', 'Можеш мені допомогти?'),
      GEx('You should see a doctor.', 'Тобі варто піти до лікаря.'),
      GEx('I have to work on Saturday.', 'Мені доводиться працювати в суботу.'),
      GEx('It might rain.', 'Може піти дощ.'),
      GTip(
        '**Mustn\'t** — заборонено, **don\'t have to** — не обов\'язково. Різниця велика!',
      ),
      GEx('You mustn\'t smoke here.', 'Тут не можна курити.'),
      GEx('You don\'t have to come.', 'Ти не мусиш приходити.'),
    ],
  ),
  GrammarTopic(
    id: 'gram_modals_past',
    part: GrammarPart.gram,
    level: 'B2',
    title: 'Modals about the past',
    titleUk: 'Припущення й жаль про минуле',
    blocks: [
      GText('Модальне дієслово + **have** + третя форма.'),
      GTable([
        ['Форма', 'Значення'],
        ['must have done', 'мабуть, зробив'],
        ['can\'t have done', 'не міг зробити'],
        ['might have done', 'можливо, зробив'],
        ['should have done', 'треба було зробити'],
      ]),
      GEx('He must have forgotten.', 'Він, мабуть, забув.'),
      GEx('You should have told me.', 'Треба було мені сказати.'),
      GEx('She can\'t have seen us.', 'Вона не могла нас бачити.'),
      GTip(
        'У мовленні have слабне до «əv», тому чуємо «should-əv». Писати «should of» неправильно.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_gerund',
    part: GrammarPart.gram,
    level: 'B1',
    title: '-ing or to?',
    titleUk: 'Дієслово після дієслова: -ing чи to',
    blocks: [
      GTable([
        ['Після них -ing', 'Після них to'],
        ['enjoy, finish, avoid', 'want, decide, hope'],
        ['mind, suggest, keep', 'need, learn, agree'],
        ['усі прийменники', 'promise, plan, refuse'],
      ]),
      GEx('I enjoy cooking.', 'Мені подобається готувати.'),
      GEx('I want to learn English.', 'Я хочу вивчити англійську.'),
      GEx('Thank you for helping me.', 'Дякую, що допоміг.'),
      GText('Інколи змінюється значення:'),
      GEx('I stopped smoking.', 'Я кинув курити.'),
      GEx('I stopped to smoke.', 'Я зупинився, щоб покурити.'),
      GTip(
        'Після **look forward to** теж -ing, бо to тут прийменник: **I look forward to seeing you**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_want_sb',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'I want you to help',
    titleUk: 'Хочу, щоб ти допоміг',
    blocks: [
      GText(
        'Українське «хочу, щоб він…» англійською будують без that: **want + кого + to + дія**.',
      ),
      GEx('I want you to help me.', 'Я хочу, щоб ти мені допоміг.'),
      GEx('She asked him to wait.', 'Вона попросила його зачекати.'),
      GText('Після **make** (змусити) і **let** (дозволити) частки to нема.'),
      GEx('Let me think.', 'Дай мені подумати.'),
      GEx('He made me laugh.', 'Він мене розсмішив.'),
      GTip('Не кажуть «I want that you help me».'),
    ],
  ),
  GrammarTopic(
    id: 'gram_conditionals',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Conditionals',
    titleUk: 'Умовні речення з if',
    blocks: [
      GTable([
        ['Тип', 'If…', 'Головна частина'],
        ['0: завжди так', 'present', 'present'],
        ['1: реальне майбутнє', 'present', 'will'],
        ['2: нереальне зараз', 'past', 'would'],
        ['3: нереальне минуле', 'past perfect', 'would have + 3 форма'],
      ]),
      GEx('If you heat ice, it melts.', 'Якщо нагріти лід, він тане.'),
      GEx(
        'If it rains, we will stay at home.',
        'Якщо піде дощ, ми залишимося вдома.',
      ),
      GEx(
        'If I had more time, I would travel.',
        'Якби я мав більше часу, я б подорожував.',
      ),
      GEx(
        'If I had known, I would have called.',
        'Якби я знав, я б подзвонив.',
      ),
      GTip(
        'Після **if** не ставлять will: «if it rains», а не «if it will rain». Те саме після **when, before, after, until**, коли йдеться про майбутнє.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_wish',
    part: GrammarPart.gram,
    level: 'B2',
    title: 'I wish, if only',
    titleUk: 'Шкода, що…: I wish',
    blocks: [
      GText('Час зсувається на крок назад.'),
      GTable([
        ['Про що шкодуємо', 'Після wish'],
        ['теперішнє', 'past simple'],
        ['минуле', 'past perfect'],
        ['чужа звичка дратує', 'would'],
      ]),
      GEx('I wish I spoke French.', 'Шкода, що я не говорю французькою.'),
      GEx('I wish I had bought it.', 'Шкода, що я цього не купив.'),
      GEx('I wish you would listen.', 'От якби ти слухав.'),
      GTip(
        'Для всіх осіб можна **were**: **I wish I were taller**. У розмові часто кажуть і was.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_passive',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'The passive',
    titleUk: 'Пасив',
    blocks: [
      GText(
        'Коли важлива дія, а не хто її зробив: **to be + третя форма**. Виконавця додають через **by**.',
      ),
      GTable([
        ['Час', 'Приклад'],
        ['теперішній', 'It is made in Ukraine.'],
        ['минулий', 'It was made in 2020.'],
        ['майбутній', 'It will be made soon.'],
        ['present perfect', 'It has been made.'],
      ]),
      GEx('This house was built in 1900.', 'Цей будинок збудували 1900 року.'),
      GEx('English is spoken here.', 'Тут говорять англійською.'),
      GEx('The book was written by a doctor.', 'Книгу написав лікар.'),
      GTip('Українське «мені сказали» — це пасив: **I was told**.'),
      GText('Якщо хтось робить послугу для тебе: **have something done**.'),
      GEx('I had my hair cut.', 'Мене підстригли.'),
    ],
  ),
  GrammarTopic(
    id: 'gram_reported',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Reported speech',
    titleUk: 'Непряма мова',
    blocks: [
      GText('Якщо «сказав» у минулому, час зазвичай зсувається на крок назад.'),
      GTable([
        ['Пряма мова', 'Непряма'],
        ['I am tired.', 'He said he was tired.'],
        ['I will call.', 'She said she would call.'],
        ['I saw it.', 'He said he had seen it.'],
      ]),
      GEx('She said she was busy.', 'Вона сказала, що зайнята.'),
      GEx('He told me he would come.', 'Він сказав мені, що прийде.'),
      GText(
        'У непрямому питанні порядок слів як у ствердженні, без do. «Чи» — **if**.',
      ),
      GEx('He asked where I lived.', 'Він запитав, де я живу.'),
      GEx('She asked if I was ready.', 'Вона запитала, чи я готовий.'),
      GTip(
        '**Say** без адресата, **tell** з адресатом: said, але **told me**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_relative',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Who, which, that, whose',
    titleUk: 'Підрядні з who, which, that',
    blocks: [
      GTable([
        ['Слово', 'Про кого, про що'],
        ['who, that', 'люди'],
        ['which, that', 'речі'],
        ['whose', 'чий'],
        ['where', 'місце'],
      ]),
      GEx(
        'The man who called is my boss.',
        'Чоловік, який дзвонив, — мій начальник.',
      ),
      GEx('This is the book that I bought.', 'Це книга, яку я купив.'),
      GEx('This is the book I bought.', 'Це книга, яку я купив.'),
      GText(
        'Якщо після слова-зв\'язки є підмет (I bought), **that** можна пропустити.',
      ),
      GTip(
        'У частині між комами (додаткова інформація) that не вживають, лише who або which.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_tags',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Question tags',
    titleUk: '…, правда ж?',
    blocks: [
      GText('Ствердження + заперечний хвостик, заперечення + стверджувальний.'),
      GEx('It is cold, isn\'t it?', 'Холодно, правда ж?'),
      GEx('You don\'t smoke, do you?', 'Ти ж не куриш?'),
      GEx('She can swim, can\'t she?', 'Вона вміє плавати, правда?'),
      GText(
        'Якщо голос спадає, просто шукаємо згоди. Якщо зростає, справді питаємо.',
      ),
      GTip('Для **I am** хвостик **aren\'t I**: I\'m late, aren\'t I?'),
    ],
  ),
  GrammarTopic(
    id: 'gram_inversion',
    part: GrammarPart.gram,
    level: 'B2',
    title: 'Emphasis and inversion',
    titleUk: 'Підсилення й інверсія',
    blocks: [
      GText(
        'Якщо речення починає заперечне слово, далі порядок як у питанні. Це формальний або емоційний стиль.',
      ),
      GEx(
        'Never have I seen such a mess.',
        'Ніколи я не бачив такого безладу.',
      ),
      GEx(
        'Not only did he come late, but he also forgot the tickets.',
        'Він не лише запізнився, а ще й забув квитки.',
      ),
      GText('Щоб виділити частину речення: **It is… that** або **What…**.'),
      GEx('It was Anna who found the key.', 'Саме Анна знайшла ключ.'),
      if (!isUsa)
        GEx('What I need is a holiday.', 'Що мені треба, то це відпустка.'),
      if (isUsa)
        GEx('What I need is a vacation.', 'Що мені треба, то це відпустка.'),
      GText('Підсилення дієслова через **do**:'),
      GEx('I do like your idea.', 'Мені справді подобається твоя ідея.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_overview',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'The twelve tenses',
    titleUk: 'Усі часи в одній таблиці',
    blocks: [
      GText(
        'Час відповідає на два питання: **коли** (теперішнє, минуле, майбутнє) і **як** (факт, процес, результат).',
      ),
      GTable([
        ['', 'Минуле', 'Теперішнє', 'Майбутнє'],
        ['Simple (факт)', 'I worked', 'I work', 'I will work'],
        [
          'Continuous (процес)',
          'I was working',
          'I am working',
          'I will be working',
        ],
        [
          'Perfect (результат)',
          'I had worked',
          'I have worked',
          'I will have worked',
        ],
        [
          'Perfect Continuous (тривало до)',
          'I had been working',
          'I have been working',
          'I will have been working',
        ],
      ]),
      GText(
        'Для щоденної розмови вистачає п\'яти: present simple, present continuous, past simple, present perfect і will або going to.',
      ),
      GEx('I work here.', 'Я працюю тут.'),
      GEx('I am working now.', 'Я зараз працюю.'),
      GEx('I worked yesterday.', 'Я працював учора.'),
      GEx('I have worked here for five years.', 'Я працюю тут п\'ять років.'),
      GEx('I will work tomorrow.', 'Я працюватиму завтра.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_present_simple',
    part: GrammarPart.verb,
    level: 'A1',
    title: 'Present simple',
    titleUk: 'Звичайний теперішній',
    blocks: [
      GText('Звички, факти, розклад. Для he, she, it додаємо **-s**.'),
      GTable([
        ['Хто', 'Форма'],
        ['I, you, we, they', 'work'],
        ['he, she, it', 'works'],
      ]),
      GEx('I drink tea every morning.', 'Я п\'ю чай щоранку.'),
      GEx('She works in a bank.', 'Вона працює в банку.'),
      GEx('The train leaves at six.', 'Потяг відходить о шостій.'),
      GText('Слова-підказки: **always, usually, every day, on Mondays**.'),
      GTip(
        'Найчастіша помилка — забути **-s**: **he likes**, **she has**, **it goes**. Але в питанні -s бере на себе does: **Does he like…?**',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_present_cont',
    part: GrammarPart.verb,
    level: 'A1',
    title: 'Present continuous',
    titleUk: 'Теперішній тривалий',
    blocks: [
      GText(
        '**am, is, are + -ing**: дія відбувається зараз або тимчасово. Також домовленість на найближче майбутнє.',
      ),
      GEx('I am cooking dinner now.', 'Я зараз готую вечерю.'),
      GEx(
        'She is staying with friends this week.',
        'Цього тижня вона живе в друзів.',
      ),
      GEx('We are meeting at five.', 'Ми зустрічаємося о п\'ятій.'),
      GText('Слова-підказки: **now, at the moment, today, this week**.'),
      GTip(
        'Дієслова стану не вживають у тривалій формі: **know, want, like, need, believe, understand**. Правильно **I want**, а не «I am wanting».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_past_simple',
    part: GrammarPart.verb,
    level: 'A1',
    title: 'Past simple',
    titleUk: 'Звичайний минулий',
    blocks: [
      GText(
        'Завершена дія в минулому, часто з відомим часом. Правильні дієслова мають **-ed**, неправильні треба вчити.',
      ),
      GTable([
        ['Дієслово', 'Минуле', 'Третя форма'],
        ['go', 'went', 'gone'],
        ['see', 'saw', 'seen'],
        ['do', 'did', 'done'],
        ['have', 'had', 'had'],
        ['take', 'took', 'taken'],
        ['come', 'came', 'come'],
        ['buy', 'bought', 'bought'],
        ['write', 'wrote', 'written'],
      ]),
      GEx('I went to Kyiv last week.', 'Минулого тижня я їздив до Києва.'),
      GEx('She called me yesterday.', 'Вона подзвонила мені вчора.'),
      GText('Слова-підказки: **yesterday, last week, two days ago, in 2020**.'),
      GTip(
        'Після **did** дієслово в початковій формі: **Did you go?**, а не «Did you went?».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_past_cont',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'Past continuous',
    titleUk: 'Минулий тривалий',
    blocks: [
      GText(
        '**was, were + -ing**: процес у певний момент минулого. Часто він тло, а коротка подія в past simple його перериває.',
      ),
      GEx('At eight I was having dinner.', 'О восьмій я вечеряв.'),
      GEx('I was sleeping when you called.', 'Я спав, коли ти подзвонив.'),
      GEx(
        'While she was reading, he was cooking.',
        'Поки вона читала, він готував.',
      ),
      GTip(
        '**When I came, she cooked** означає, що вона почала готувати після мого приходу. **She was cooking** — вже готувала.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_future',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'Will, going to, present continuous',
    titleUk: 'Три способи сказати про майбутнє',
    blocks: [
      GTable([
        ['Форма', 'Коли'],
        ['will', 'рішення щойно, обіцянка, прогноз'],
        ['be going to', 'намір, або вже є ознаки'],
        ['present continuous', 'домовлено, є час і місце'],
      ]),
      GEx('I\'m tired. I will take a taxi.', 'Я втомився. Візьму таксі.'),
      GEx('I am going to learn German.', 'Я збираюся вчити німецьку.'),
      GEx(
        'Look at the clouds, it is going to rain.',
        'Поглянь на хмари, буде дощ.',
      ),
      GEx('I am seeing the doctor on Friday.', 'У п\'ятницю я йду до лікаря.'),
      GTip('Розклад — у present simple: **The bus leaves at nine**.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_used_to',
    part: GrammarPart.verb,
    level: 'B1',
    title: 'Used to, be used to',
    titleUk: 'Раніше бувало і звик',
    blocks: [
      GText(
        '**used to + дієслово** — раніше було часто, а тепер ні. **be used to + -ing** — звичний до чогось.',
      ),
      GEx('I used to smoke.', 'Раніше я курив.'),
      GEx('Did you use to live here?', 'Ти раніше тут жив?'),
      GEx('I am used to getting up early.', 'Я звик рано вставати.'),
      GEx('You will get used to it.', 'Ти до цього звикнеш.'),
      GText(
        'Про повторювані дії в минулому можна й **would**: **Every summer we would go to the sea**.',
      ),
      GTip(
        'Would не годиться для станів: **I used to have a dog**, а не «I would have a dog».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_present_perfect',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'Present perfect',
    titleUk: 'Теперішній доконаний',
    blocks: [
      GText(
        '**have, has + третя форма**: минуле, важливе зараз. Коли саме, не кажемо.',
      ),
      GTable([
        ['Коли вживаємо', 'Підказки'],
        ['результат зараз', 'just, already, yet'],
        ['досвід у житті', 'ever, never'],
        ['почалося й досі триває', 'for, since'],
      ]),
      GEx('I have lost my keys.', 'Я загубив ключі.'),
      GEx('Have you ever been to London?', 'Ти колись бував у Лондоні?'),
      GEx('I have lived here since 2020.', 'Я живу тут з 2020 року.'),
      GEx('She hasn\'t finished yet.', 'Вона ще не закінчила.'),
      GTip(
        '**For** — скільки часу (for two years), **since** — з якого моменту (since Monday). «Я живу тут два роки» — **I have lived here for two years**, а не «I live».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_perfect_or_past',
    part: GrammarPart.verb,
    level: 'B1',
    title: 'Present perfect or past simple?',
    titleUk: 'Present perfect чи past simple',
    blocks: [
      GText(
        'Питання просте: чи названо закінчений час? Якщо так, то **past simple**.',
      ),
      GTable([
        ['Past simple', 'Present perfect'],
        [
          'yesterday, last year, in 2020, ago',
          'today, this week, ever, yet, just',
        ],
        ['When did you…?', 'Have you ever…?'],
      ]),
      if (!isUsa) GEx('I have seen this film.', 'Я бачив цей фільм.'),
      if (isUsa) GEx('I have seen this movie.', 'Я бачив цей фільм.'),
      GEx('I saw it last week.', 'Я бачив його минулого тижня.'),
      GTip('Не кажуть «I have seen him yesterday».'),
      if (!isUsa)
        GText(
          'Британці з just і already вживають present perfect, а американці часто past simple: I just ate.',
        ),
      if (isUsa)
        GText(
          'Американці з just, already і yet часто вживають past simple, а британці — present perfect: I have just eaten.',
        ),
      if (isUsa) GEx('I just ate.', 'Я щойно поїв.'),
      if (!isUsa) GEx('I have just eaten.', 'Я щойно поїв.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_perfect_cont',
    part: GrammarPart.verb,
    level: 'B1',
    title: 'Present perfect continuous',
    titleUk: 'Тривало й досі триває',
    blocks: [
      GText(
        '**have been + -ing**: дія почалася раніше й триває дотепер або щойно скінчилася й видно сліди. Наголос на тривалості.',
      ),
      GEx('I have been waiting for an hour.', 'Я чекаю вже годину.'),
      GEx('It has been raining all day.', 'Дощ іде цілий день.'),
      GEx(
        'You look tired. Have you been working?',
        'У тебе втомлений вигляд. Ти працював?',
      ),
      GText(
        'Порівняй: **I have read the book** (дочитав) і **I have been reading the book** (читаю останнім часом).',
      ),
      GTip(
        'З **know, be, have** (мати) кажуть просту форму: **I have known her for years**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_past_perfect',
    part: GrammarPart.verb,
    level: 'B1',
    title: 'Past perfect',
    titleUk: 'Минуле перед минулим',
    blocks: [
      GText('**had + третя форма**: дія сталася раніше за іншу минулу дію.'),
      GEx(
        'The train had left when I arrived.',
        'Коли я приїхав, потяг уже пішов.',
      ),
      GEx('I was hungry because I hadn\'t eaten.', 'Я був голодний, бо не їв.'),
      GText('Тривалість до певного моменту — **had been + -ing**.'),
      GEx(
        'She had been working for ten hours.',
        'Вона на той час працювала десять годин.',
      ),
      GTip(
        'Якщо порядок і так зрозумілий (after, before), вистачає past simple.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_future_perfect',
    part: GrammarPart.verb,
    level: 'B2',
    title: 'Future continuous and perfect',
    titleUk: 'Майбутній тривалий і доконаний',
    blocks: [
      GText(
        '**will be + -ing** — процес у певний момент майбутнього. **will have + третя форма** — буде зроблено до певного часу.',
      ),
      GEx(
        'This time tomorrow I will be flying to Rome.',
        'Завтра в цей час я летітиму до Рима.',
      ),
      GEx('I will have finished by six.', 'До шостої я закінчу.'),
      GText('Ввічливе запитання про плани теж із will be:'),
      GEx(
        'Will you be using the car tonight?',
        'Тобі потрібна буде машина ввечері?',
      ),
      GTip(
        '**By six** — до шостої (не пізніше), **until six** — весь час аж до шостої.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_contractions',
    part: GrammarPart.nuance,
    level: 'A1',
    title: 'Contractions',
    titleUk: 'Скорочення',
    blocks: [
      GText('У розмові скорочують майже завжди, в офіційних текстах — ні.'),
      GTable([
        ['Повна форма', 'Скорочена'],
        ['I am', 'I\'m'],
        ['he is, he has', 'he\'s'],
        ['we will', 'we\'ll'],
        ['I would, I had', 'I\'d'],
        ['do not', 'don\'t'],
        ['will not', 'won\'t'],
      ]),
      GEx('I\'m sorry, I don\'t know.', 'Вибач, я не знаю.'),
      GEx('He won\'t come.', 'Він не прийде.'),
      GText(
        'Розмовні **gonna** (going to), **wanna** (want to), **gotta** (have got to) чути часто, але писати їх варто лише друзям.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_polite',
    part: GrammarPart.nuance,
    level: 'A2',
    title: 'Politeness',
    titleUk: 'Ввічливість',
    blocks: [
      GText(
        'Прямий наказ звучить грубо навіть із please. Прохання роблять питанням, а незгоду пом\'якшують.',
      ),
      GTable([
        ['Прямо', 'Ввічливо'],
        ['Give me water.', 'Could I have some water?'],
        ['I want…', 'I\'d like…'],
        ['You are wrong.', 'I\'m not sure about that.'],
      ]),
      GEx('Could you help me, please?', 'Не могли б ви мені допомогти?'),
      GEx('I\'d like a coffee, please.', 'Мені каву, будь ласка.'),
      GEx('I\'m afraid I can\'t come.', 'На жаль, я не зможу прийти.'),
      GText(
        '**You** — це і «ти», і «ви». Повагу показують слова, а не займенник.',
      ),
      GTip(
        '**How are you?** — це вітання. Відповідають коротко: **Fine, thanks. And you?**',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_phrasal',
    part: GrammarPart.nuance,
    level: 'B1',
    title: 'Phrasal verbs',
    titleUk: 'Фразові дієслова',
    blocks: [
      GText('Маленьке слово після дієслова повністю змінює значення.'),
      GTable([
        ['Дієслово', 'Значення'],
        ['look for', 'шукати'],
        ['look after', 'доглядати'],
        ['give up', 'здатися, кинути'],
        ['turn on, turn off', 'увімкнути, вимкнути'],
        ['find out', 'дізнатися'],
        ['put off', 'відкласти'],
      ]),
      GEx('I am looking for my glasses.', 'Я шукаю окуляри.'),
      GEx('Don\'t give up!', 'Не здавайся!'),
      GEx('Turn the light off.', 'Вимкни світло.'),
      GTip(
        'Займенник стоїть посередині: **turn it off**, а не «turn off it». Але look for, look after не розривають: **look for it**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_make_do',
    part: GrammarPart.nuance,
    level: 'A2',
    title: 'Make or do, say or tell',
    titleUk: 'Make чи do, say чи tell',
    blocks: [
      GTable([
        ['make (створити)', 'do (виконати)'],
        ['make a cake', 'do homework'],
        ['make a mistake', 'do the dishes'],
        ['make a decision', 'do sport'],
        if (!isUsa) ['make money', 'do a favour'],
        if (isUsa) ['make money', 'do a favor'],
      ]),
      GEx('I made a mistake.', 'Я зробив помилку.'),
      GEx('Can you do the dishes?', 'Можеш помити посуд?'),
      GText(
        'Інші сталі сполуки: **take a photo**, **have breakfast**, **pay attention**.',
      ),
      GEx('She told me the truth.', 'Вона сказала мені правду.'),
    ],
  ),
  GrammarTopic(
    id: 'nuance_false_friends',
    part: GrammarPart.nuance,
    level: 'B1',
    title: 'False friends',
    titleUk: 'Оманливі слова',
    blocks: [
      GText('Схожі на українські, але означають інше.'),
      GTable([
        ['Слово', 'Насправді', 'А це слово —'],
        ['magazine', 'журнал', 'магазин = shop'],
        ['accurate', 'точний', 'акуратний = tidy'],
        ['actually', 'насправді', 'актуальний = relevant'],
        ['fabric', 'тканина', 'фабрика = factory'],
        ['sympathetic', 'співчутливий', 'симпатичний = nice'],
        ['intelligent', 'розумний', 'інтелігентний = cultured'],
        ['receipt', 'чек', 'рецепт = recipe'],
      ]),
      GEx('I bought a magazine in the shop.', 'Я купив журнал у магазині.'),
      GEx('Actually, I am from Ukraine.', 'Насправді я з України.'),
    ],
  ),
  GrammarTopic(
    id: 'nuance_uk_us',
    part: GrammarPart.nuance,
    level: 'B1',
    title: 'British and American words',
    titleUk: 'Британські й американські слова',
    blocks: [
      GTable([
        ['Британія', 'США', 'Українською'],
        ['flat', 'apartment', 'квартира'],
        ['lift', 'elevator', 'ліфт'],
        ['holiday', 'vacation', 'відпустка'],
        ['petrol', 'gas', 'бензин'],
        ['chips', 'fries', 'картопля фрі'],
        ['crisps', 'chips', 'чипси'],
        ['trousers', 'pants', 'штани'],
        ['pavement', 'sidewalk', 'тротуар'],
        ['autumn', 'fall', 'осінь'],
      ]),
      if (!isUsa) GEx('Our flat has no lift.', 'У нашій квартирі нема ліфта.'),
      if (isUsa)
        GEx(
          'Our apartment building has no elevator.',
          'У нашому будинку нема ліфта.',
        ),
      if (!isUsa)
        GEx('I left my trousers at the hotel.', 'Я залишив штани в готелі.'),
      if (isUsa)
        GEx('I left my pants at the hotel.', 'Я залишив штани в готелі.'),
      GTip(
        '**Pants** у Британії — це білизна, а **first floor** у Британії — другий поверх, у США — перший.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_mistakes',
    part: GrammarPart.nuance,
    level: 'A2',
    title: 'Typical mistakes of Ukrainians',
    titleUk: 'Типові помилки українців',
    blocks: [
      GTable([
        ['Неправильно', 'Правильно'],
        ['I very like it.', 'I like it very much.'],
        ['I am agree.', 'I agree.'],
        ['It depends from you.', 'It depends on you.'],
        ['He is married with Olha.', 'He is married to Olha.'],
        ['How it is called?', 'What is it called?'],
        ['I feel myself good.', 'I feel good.'],
        ['in the last week', 'last week'],
      ]),
      GEx('I like it very much.', 'Мені це дуже подобається.'),
      GEx('I agree with you.', 'Я з тобою згоден.'),
      GEx('What is it called in English?', 'Як це називається англійською?'),
      GEx('I feel good today.', 'Я сьогодні добре почуваюся.'),
    ],
  ),
];
