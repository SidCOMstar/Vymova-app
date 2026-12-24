// Створено tools/grammar/build_grammar.py, не редагувати вручну.
// Зміст: tools/grammar/content/de.txt

import '../grammar.dart';

const deGrammar = <GrammarTopic>[
  GrammarTopic(
    id: 'sound_umlaut',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'Umlaute: ä, ö, ü',
    titleUk: 'Умлаути ä, ö, ü',
    blocks: [
      GTable([
        ['Буква', 'Як вимовити'],
        ['ä', 'відкрите «е»: Mädchen'],
        ['ö', 'кажи «е» й округли губи: schön'],
        ['ü', 'кажи «і» й округли губи: Tür'],
      ]),
      GText(
        'Крапки змінюють слово: **schon** (вже) і **schön** (гарний), **Mutter** (мати) і **Mütter** (матері).',
      ),
      GEx('Die Tür ist schon offen.', 'Двері вже відчинені.'),
      GEx('Das Mädchen ist schön.', 'Дівчинка гарна.'),
      GEx('Fünf Brötchen, bitte.', 'П\'ять булочок, будь ласка.'),
      GTip(
        'Не кажи «йу» замість **ü** і «йо» замість **ö**. Язик стоїть нерухомо, працюють лише губи.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_length',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'Lange und kurze Vokale',
    titleUk: 'Довгі й короткі голосні',
    blocks: [
      GText(
        'Довжина голосного змінює значення: **Staat** (держава) і **Stadt** (місто).',
      ),
      GTable([
        ['Довгий', 'Приклад'],
        ['подвоєний голосний', 'Tee, Boot'],
        ['голосний + h', 'fahren, Uhr'],
        ['ie', 'Liebe, vier'],
        ['перед одним приголосним', 'Name, gut'],
      ]),
      GText('Короткий — перед двома приголосними: **Mutter, kommen, Bett**.'),
      GEx('Wir fahren mit dem Boot.', 'Ми пливемо човном.'),
      GEx('Kommen Sie bitte mit.', 'Ходіть, будь ласка, з нами.'),
      GTip(
        'Після ß голосний довгий (**Straße**), перед ss — короткий (**Wasser**).',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_ch',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'ch, sch, sp, st',
    titleUk: 'Звуки ch, sch, sp, st',
    blocks: [
      GTable([
        ['Букви', 'Коли', 'Звук'],
        ['ch', 'після a, o, u, au', 'як «х»: Buch'],
        ['ch', 'після e, i, ä, ö, ü, приголосних', 'м\'яке «хь»: ich'],
        ['sch', 'завжди', '«ш»: Schule'],
        ['sp, st', 'на початку', '«шп», «шт»: Sport, Stein'],
        ['-ig', 'в кінці слова', '«іхь»: wichtig'],
      ]),
      GEx('Ich möchte ein Buch.', 'Я хочу книгу.'),
      GEx('Die Schule ist in der Bachstraße.', 'Школа на Бахштрасе.'),
      GEx('Das ist richtig und wichtig.', 'Це правильно й важливо.'),
      GTip(
        '**Ich** — не «іш». Усміхнися, притисни середину язика до піднебіння і видихни.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_consonants',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'z, s, v, w, h, r',
    titleUk: 'Інші приголосні',
    blocks: [
      GTable([
        ['Буква', 'Звук'],
        ['z', '«ц»: Zeit'],
        ['s перед голосним', '«з»: Sonne'],
        ['v', 'найчастіше «ф»: Vater'],
        ['w', '«в»: Wasser'],
        ['h', 'легкий видих, після голосного німе'],
        ['ß, ss', '«с»: heiß'],
      ]),
      GEx('Die Sonne scheint heute.', 'Сьогодні світить сонце.'),
      GEx('Mein Vater hat viel Zeit.', 'У мого тата багато часу.'),
      GText(
        '**R** перед голосним вимовляють горлом. У кінці складу воно стає коротким «а»: **Mutter, Tür, vier**.',
      ),
      GEx('Der Lehrer trinkt vier Bier.', 'Учитель п\'є чотири пива.'),
    ],
  ),
  GrammarTopic(
    id: 'sound_devoice',
    part: GrammarPart.sound,
    level: 'A2',
    title: 'Auslautverhärtung',
    titleUk: 'Оглушення в кінці слова',
    blocks: [
      GText(
        'Німецькою **b, d, g** у кінці слова й складу звучать як **p, t, k**. Українською ми так не робимо.',
      ),
      GTable([
        ['Пишемо', 'Чуємо'],
        ['gelb', 'gelp'],
        ['Hund', 'Hunt'],
        ['Tag', 'Tak'],
      ]),
      GEx('Der Hund ist gelb.', 'Собака жовтий.'),
      GEx('Guten Tag!', 'Добрий день!'),
      GText(
        'Якщо додати закінчення, дзвінкий звук повертається: Hund → **Hunde**, Tag → **Tage**.',
      ),
      GTip(
        'Перед голосним на початку слова роблять коротку паузу в горлі, тому слова не зливаються: **am | Abend**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_stress',
    part: GrammarPart.sound,
    level: 'A2',
    title: 'Wortakzent',
    titleUk: 'Наголос',
    blocks: [
      GText('Зазвичай наголос на **першому складі**: **Ar**beit, **Mor**gen.'),
      GTable([
        ['Випадок', 'Наголос'],
        ['відокремлюваний префікс', '**auf**stehen, **ein**kaufen'],
        ['be-, ge-, er-, ver-, zer-, ent-', 'be**zah**len, ver**ste**hen'],
        ['-ieren', 'stu**die**ren'],
        ['-tion, -ei, -ät', 'Na**tion**, Bäcke**rei**'],
        ['складне слово', 'на першій частині: **Haus**tür'],
      ]),
      GEx('Ich verstehe dich nicht.', 'Я тебе не розумію.'),
      GEx('Wann stehst du auf?', 'Коли ти встаєш?'),
      GEx('Er studiert in Berlin.', 'Він навчається в Берліні.'),
    ],
  ),
  GrammarTopic(
    id: 'spell_nouns',
    part: GrammarPart.spell,
    level: 'A1',
    title: 'Großschreibung',
    titleUk: 'Велика буква',
    blocks: [
      GText(
        'Усі **іменники** пишуть з великої букви, де б вони не стояли: **das Haus, die Liebe, der Tisch**.',
      ),
      GEx('Der Hund schläft im Garten.', 'Собака спить у саду.'),
      GText(
        'Ввічливе **Sie, Ihnen, Ihr** теж із великої. Прикметники й мови після них: **deutsch sprechen**, але **auf Deutsch**.',
      ),
      GEx('Haben Sie Ihren Pass?', 'Ви маєте свій паспорт?'),
      GEx('Wie heißt das auf Deutsch?', 'Як це називається німецькою?'),
      GText(
        'Дієслово чи прикметник, що став іменником, теж з великої: **das Essen, etwas Neues**.',
      ),
      GTip(
        '**ich** у середині речення пишуть з малої, на відміну від англійського I.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'spell_ss',
    part: GrammarPart.spell,
    level: 'A2',
    title: 'ß oder ss',
    titleUk: 'ß чи ss',
    blocks: [
      GTable([
        ['Після чого', 'Пишемо', 'Приклад'],
        ['довгий голосний', 'ß', 'Straße, groß'],
        ['ei, au, eu', 'ß', 'heiß, draußen'],
        ['короткий голосний', 'ss', 'Wasser, müssen'],
      ]),
      GEx('Die Straße ist sehr groß.', 'Вулиця дуже велика.'),
      GEx('Ich muss Wasser trinken.', 'Мені треба пити воду.'),
      GTip(
        'У Швейцарії ß не вживають, там завжди ss. Якщо на клавіатурі нема ß, пишуть **ss**, а замість ä, ö, ü — **ae, oe, ue**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'spell_das',
    part: GrammarPart.spell,
    level: 'B1',
    title: 'das oder dass',
    titleUk: 'das чи dass',
    blocks: [
      GText('**dass** — сполучник «що». **das** — артикль, «це» або «яке».'),
      GText(
        'Перевірка: якщо можна замінити на **dieses** чи **welches**, пиши **das**.',
      ),
      GEx('Ich weiß, dass du recht hast.', 'Я знаю, що ти маєш рацію.'),
      GEx('Das Buch, das ich lese, ist gut.', 'Книга, яку я читаю, добра.'),
    ],
  ),
  GrammarTopic(
    id: 'spell_compound',
    part: GrammarPart.spell,
    level: 'A2',
    title: 'Zusammengesetzte Wörter',
    titleUk: 'Складні слова',
    blocks: [
      GText(
        'Німецькою слова складають разом в одне довге. Рід визначає **останнє** слово.',
      ),
      GTable([
        ['Частини', 'Разом'],
        ['das Haus + die Tür', 'die Haustür'],
        ['die Hand + der Schuh', 'der Handschuh'],
        ['krank + das Haus', 'das Krankenhaus'],
        ['der Geburtstag + das Geschenk', 'das Geburtstagsgeschenk'],
      ]),
      GEx('Die Haustür ist offen.', 'Вхідні двері відчинені.'),
      GEx('Wo sind meine Handschuhe?', 'Де мої рукавички?'),
      GText(
        'Між частинами буває зв\'язка **-s-, -n-, -es-**. Читай довге слово з кінця: Kinder-arzt-praxis — кабінет дитячого лікаря.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'spell_comma',
    part: GrammarPart.spell,
    level: 'B1',
    title: 'Das Komma',
    titleUk: 'Кома',
    blocks: [
      GText(
        'Кома відділяє підрядне речення **завжди**, як і в українській: перед **dass, weil, wenn, ob, der, die, das**.',
      ),
      GEx('Ich glaube, dass es regnet.', 'Думаю, що йде дощ.'),
      GEx('Wenn du Zeit hast, komm vorbei.', 'Якщо маєш час, заходь.'),
      GText(
        'Перед **und** та **oder** коми зазвичай нема. Перед **aber** і **sondern** — є.',
      ),
      GEx('Ich bin müde, aber glücklich.', 'Я втомлений, але щасливий.'),
      GText('З **um… zu**, **ohne… zu**, **statt… zu** кома обов\'язкова.'),
    ],
  ),
  GrammarTopic(
    id: 'gram_order',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Das Verb auf Platz zwei',
    titleUk: 'Дієслово завжди друге',
    blocks: [
      GText(
        'У звичайному реченні дієслово стоїть на **другому місці**. Перше може зайняти підмет, час або місце, тоді підмет іде після дієслова.',
      ),
      GTable([
        ['1', '2', 'Далі'],
        ['Ich', 'trinke', 'morgens Kaffee.'],
        ['Morgens', 'trinke', 'ich Kaffee.'],
      ]),
      GEx('Ich gehe heute ins Kino.', 'Я сьогодні йду в кіно.'),
      GEx('Heute gehe ich ins Kino.', 'Сьогодні я йду в кіно.'),
      GText('Обставини йдуть у порядку **коли — чому — як — де**.'),
      GEx(
        'Ich fahre morgen mit dem Zug nach Berlin.',
        'Завтра я їду потягом до Берліна.',
      ),
      GTip(
        'Не кажи «Heute ich gehe». Друге місце — це другий член речення, а не друге слово: **Am nächsten Montag gehe ich…**',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_questions',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Fragen',
    titleUk: 'Питання',
    blocks: [
      GText(
        'Питання «так чи ні» починає дієслово. У питанні зі словом воно друге.',
      ),
      GTable([
        ['Слово', 'Значення'],
        ['wer, wen, wem', 'хто, кого, кому'],
        ['was', 'що'],
        ['wo, wohin, woher', 'де, куди, звідки'],
        ['wann', 'коли'],
        ['warum', 'чому'],
        ['wie, wie viel', 'як, скільки'],
      ]),
      GEx('Kommst du aus der Ukraine?', 'Ти з України?'),
      GEx('Wo wohnst du?', 'Де ти живеш?'),
      GEx('Wohin fährst du?', 'Куди ти їдеш?'),
      GTip('На заперечне питання «так, навпаки» відповідають **doch**.'),
      GEx(
        'Kommst du nicht mit? Doch, ich komme!',
        'Ти не йдеш з нами? Та ні, йду!',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_gender',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Der, die, das',
    titleUk: 'Рід іменника',
    blocks: [
      GText(
        'Рід часто не збігається з українським, тому вчи слово разом з артиклем. Закінчення підказують:',
      ),
      GTable([
        ['Рід', 'Закінчення'],
        ['der', '-er (професії), -ling, -ismus, дні, місяці'],
        ['die', '-ung, -heit, -keit, -schaft, -ion, -ei, -tät'],
        ['das', '-chen, -lein, -um, -ment (часто)'],
      ]),
      GEx('Die Zeitung liegt auf dem Tisch.', 'Газета лежить на столі.'),
      GEx('Das Mädchen heißt Anna.', 'Дівчинку звати Анна.'),
      GTip(
        '**Das Mädchen** — середнього роду, бо має -chen. Рід дає закінчення, а не зміст.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_articles',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Ein, der, kein',
    titleUk: 'Артиклі',
    blocks: [
      GText(
        '**ein, eine** — один, будь-який, вперше. **der, die, das** — конкретний. **kein, keine** — жодного, заперечення.',
      ),
      GEx('Das ist ein Hund. Der Hund ist alt.', 'Це собака. Собака старий.'),
      GEx('Ich habe keine Zeit.', 'Я не маю часу.'),
      GText('Без артикля: професії, матеріали, більшість країн і міст.'),
      GEx('Sie ist Ärztin.', 'Вона лікарка.'),
      GEx('Ich trinke gern Tee.', 'Я люблю пити чай.'),
      GTip(
        'Деякі країни мають артикль: **die Ukraine, die Schweiz, die Türkei, der Iran, die USA**. Тому кажемо **in der Ukraine** і **aus der Ukraine**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_plural',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Der Plural',
    titleUk: 'Множина',
    blocks: [
      GText('Артикль у множині завжди **die**. Є п\'ять способів:'),
      GTable([
        ['Спосіб', 'Приклад'],
        ['-e (часто з умлаутом)', 'der Tag → die Tage'],
        ['-er (часто з умлаутом)', 'das Kind → die Kinder'],
        ['-n, -en', 'die Frau → die Frauen'],
        ['без закінчення', 'der Lehrer → die Lehrer'],
        ['-s', 'das Auto → die Autos'],
      ]),
      GEx('Die Kinder spielen im Park.', 'Діти граються в парку.'),
      GEx('Ich habe zwei Autos.', 'У мене дві машини.'),
      GTip(
        'Слова на **-ung, -heit, -keit** завжди мають **-en**: Wohnung → Wohnungen.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_cases',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Die vier Fälle',
    titleUk: 'Відмінки: таблиця артиклів',
    blocks: [
      GText('Відмінок видно передусім з артикля.'),
      GTable([
        ['Відмінок', 'der', 'die', 'das', 'мн.'],
        ['Nom. хто', 'der', 'die', 'das', 'die'],
        ['Akk. кого', 'den', 'die', 'das', 'die'],
        ['Dat. кому', 'dem', 'der', 'dem', 'den'],
        ['Gen. чий', 'des', 'der', 'des', 'der'],
      ]),
      GText(
        '**Akkusativ** відрізняється лише в чоловічому роді: der → **den**, ein → **einen**.',
      ),
      GEx('Ich sehe den Mann.', 'Я бачу чоловіка.'),
      GEx('Ich gebe dem Kind einen Apfel.', 'Я даю дитині яблуко.'),
      GEx('Das ist das Auto der Frau.', 'Це машина жінки.'),
      GTip(
        'У Dativ множини іменник отримує **-n**: mit den Kindern. У Genitiv чоловічий і середній мають **-s**: des Mannes, des Autos.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_genitive',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Genitiv und von',
    titleUk: 'Родовий відмінок і von',
    blocks: [
      GText(
        'Чиє: **des Vaters, der Mutter**. З іменами — просто **-s**: Annas Buch. У розмові часто кажуть **von + Dativ**.',
      ),
      GEx('Das ist Annas Buch.', 'Це книга Анни.'),
      GEx('Das Auto meines Vaters ist rot.', 'Машина мого тата червона.'),
      GEx('Das ist ein Freund von mir.', 'Це мій друг.'),
      GText('Прийменники з Genitiv: **während, wegen, trotz, statt**.'),
      GEx(
        'Wegen des Regens bleiben wir zu Hause.',
        'Через дощ ми лишаємося вдома.',
      ),
      GTip('Апостроф у Annas Buch не ставлять, на відміну від англійської.'),
    ],
  ),
  GrammarTopic(
    id: 'gram_pronouns',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Personalpronomen',
    titleUk: 'Особові й присвійні займенники',
    blocks: [
      GTable([
        ['Хто', 'Кого', 'Кому', 'Чий'],
        ['ich', 'mich', 'mir', 'mein'],
        ['du', 'dich', 'dir', 'dein'],
        ['er', 'ihn', 'ihm', 'sein'],
        ['sie', 'sie', 'ihr', 'ihr'],
        ['es', 'es', 'ihm', 'sein'],
        ['wir', 'uns', 'uns', 'unser'],
        ['ihr', 'euch', 'euch', 'euer'],
        ['sie, Sie', 'sie, Sie', 'ihnen, Ihnen', 'ihr, Ihr'],
      ]),
      GEx('Kannst du mir helfen?', 'Можеш мені допомогти?'),
      GEx('Ich liebe dich.', 'Я кохаю тебе.'),
      GEx('Wie geht es Ihnen?', 'Як ваші справи?'),
      GTip(
        'Слово **sie** означає «вона», «вони», а **Sie** — ввічливе «ви». Розрізняй за дієсловом: sie **ist**, sie **sind**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_prep_case',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'Präpositionen mit Akkusativ und Dativ',
    titleUk: 'Прийменники з одним відмінком',
    blocks: [
      GTable([
        ['Akkusativ', 'Dativ'],
        ['für', 'mit'],
        ['ohne', 'nach'],
        ['durch', 'aus'],
        ['gegen', 'zu'],
        ['um', 'von, bei, seit'],
      ]),
      GEx('Das Geschenk ist für dich.', 'Подарунок для тебе.'),
      GEx('Ich fahre mit dem Bus zur Arbeit.', 'Я їду автобусом на роботу.'),
      GEx('Ich wohne seit einem Jahr hier.', 'Я живу тут уже рік.'),
      GText(
        'Зливаються: zu dem = **zum**, zu der = **zur**, bei dem = **beim**, von dem = **vom**.',
      ),
      GTip(
        'Куди: **nach** — міста й країни без артикля (nach Berlin), **in** — країни з артиклем (in die Ukraine), **zu** — люди й установи (zum Arzt).',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_prep_two',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'Wechselpräpositionen: wo oder wohin',
    titleUk: 'Де чи куди: in, an, auf…',
    blocks: [
      GText(
        'Дев\'ять прийменників беруть два відмінки: **in, an, auf, unter, über, vor, hinter, neben, zwischen**.',
      ),
      GTable([
        ['Питання', 'Відмінок', 'Приклад'],
        ['wohin? куди', 'Akkusativ', 'in die Schule'],
        ['wo? де', 'Dativ', 'in der Schule'],
      ]),
      GEx('Ich gehe in die Küche.', 'Я йду на кухню.'),
      GEx('Ich bin in der Küche.', 'Я на кухні.'),
      GText(
        'Пари дієслів: **legen** (класти) — **liegen** (лежати), **stellen** (ставити) — **stehen** (стояти).',
      ),
      GEx('Ich lege das Buch auf den Tisch.', 'Я кладу книгу на стіл.'),
      GEx('Das Buch liegt auf dem Tisch.', 'Книга лежить на столі.'),
    ],
  ),
  GrammarTopic(
    id: 'gram_adjectives',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Adjektivendungen',
    titleUk: 'Закінчення прикметників',
    blocks: [
      GText(
        'Після дієслова прикметник не змінюється: **Das Haus ist alt**. Перед іменником має закінчення.',
      ),
      GTable([
        ['', 'm', 'f', 'n', 'мн.'],
        ['після der: Nom.', '-e', '-e', '-e', '-en'],
        ['після der: Akk.', '-en', '-e', '-e', '-en'],
        ['після ein: Nom.', '-er', '-e', '-es', '-en'],
        ['після ein: Akk.', '-en', '-e', '-es', '-en'],
      ]),
      GText('У Dativ і Genitiv після артикля завжди **-en**.'),
      GEx('Das ist ein alter Mann.', 'Це старий чоловік.'),
      GEx('Ich kaufe das rote Kleid.', 'Я купую червону сукню.'),
      GEx(
        'Wir wohnen in einer kleinen Stadt.',
        'Ми живемо в маленькому місті.',
      ),
      GText(
        'Без артикля прикметник бере закінчення артикля: **kaltes Wasser, guter Wein**.',
      ),
      GTip(
        'Логіка: рід має бути видно один раз. Якщо його вже показав **der**, прикметник має просте -e чи -en.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_comparison',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'Komparativ und Superlativ',
    titleUk: 'Порівняння',
    blocks: [
      GTable([
        ['', 'Вищий', 'Найвищий'],
        ['schnell', 'schneller', 'am schnellsten'],
        ['alt', 'älter', 'am ältesten'],
        ['gut', 'besser', 'am besten'],
        ['viel', 'mehr', 'am meisten'],
        ['gern', 'lieber', 'am liebsten'],
      ]),
      GEx('Der Zug ist schneller als der Bus.', 'Потяг швидший за автобус.'),
      GEx('Er ist so groß wie ich.', 'Він такий самий високий, як я.'),
      GEx('Am liebsten trinke ich Kaffee.', 'Найбільше я люблю каву.'),
      GTip('«Ніж» — **als**, «як» — **wie**: größer **als**, so groß **wie**.'),
    ],
  ),
  GrammarTopic(
    id: 'gram_negation',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Nicht oder kein',
    titleUk: 'Заперечення: nicht чи kein',
    blocks: [
      GText(
        '**kein** — перед іменником з ein або без артикля. **nicht** — в усіх інших випадках.',
      ),
      GEx('Ich habe kein Auto.', 'Я не маю машини.'),
      GEx('Ich arbeite heute nicht.', 'Я сьогодні не працюю.'),
      GEx('Das ist nicht mein Hund.', 'Це не мій собака.'),
      GText(
        '**nicht** стоїть перед тим, що заперечують, або в кінці, якщо заперечують усе речення.',
      ),
      GTip(
        'Подвійного заперечення нема: «я нічого не бачу» — **Ich sehe nichts**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_modals',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Modalverben',
    titleUk: 'Модальні дієслова',
    blocks: [
      GText(
        'Модальне дієслово на другому місці, основне — в кінці, в інфінітиві.',
      ),
      GTable([
        ['', 'ich, er', 'du', 'wir, sie'],
        ['können (могти)', 'kann', 'kannst', 'können'],
        ['müssen (мусити)', 'muss', 'musst', 'müssen'],
        ['wollen (хотіти)', 'will', 'willst', 'wollen'],
        ['dürfen (мати дозвіл)', 'darf', 'darfst', 'dürfen'],
        ['sollen (бути повинним)', 'soll', 'sollst', 'sollen'],
        ['mögen (любити)', 'mag', 'magst', 'mögen'],
      ]),
      GEx('Ich kann gut schwimmen.', 'Я добре вмію плавати.'),
      GEx('Du musst heute lernen.', 'Ти мусиш сьогодні вчитися.'),
      GEx('Hier darf man nicht rauchen.', 'Тут не можна курити.'),
      GTip(
        '**Ich will** звучить різко. Ввічливо: **Ich möchte**. А **nicht müssen** означає «не обов\'язково», «не можна» — це **nicht dürfen**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_separable',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Trennbare Verben',
    titleUk: 'Відокремлювані префікси',
    blocks: [
      GText(
        'Префікс **ab-, an-, auf-, aus-, ein-, mit-, vor-, zu-, zurück-** відривається й іде в кінець речення.',
      ),
      GEx('Ich stehe um sieben auf.', 'Я встаю о сьомій.'),
      GEx('Der Zug kommt um acht an.', 'Потяг прибуває о восьмій.'),
      GText('З модальним дієсловом і в підрядному реченні слово знову разом.'),
      GEx('Ich muss früh aufstehen.', 'Мені треба рано вставати.'),
      GText('У Perfekt **-ge-** стає посередині: aufgestanden, eingekauft.'),
      GTip(
        'Префікси **be-, ge-, er-, ver-, zer-, ent-, emp-, miss-** не відриваються ніколи, і ge- в Perfekt вони не мають: **verstanden, bezahlt**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_bracket',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'Die Satzklammer',
    titleUk: 'Рамка речення',
    blocks: [
      GText(
        'Друга частина присудка стоїть у самому кінці, а решта речення всередині цієї рамки.',
      ),
      GTable([
        ['2 місце', 'Середина', 'Кінець'],
        ['habe', 'gestern ein Buch', 'gelesen'],
        ['muss', 'morgen zum Arzt', 'gehen'],
        ['rufe', 'dich später', 'an'],
      ]),
      GEx(
        'Ich habe gestern ein gutes Buch gelesen.',
        'Учора я прочитав добру книгу.',
      ),
      GEx('Ich rufe dich später an.', 'Я подзвоню тобі пізніше.'),
      GTip(
        'Дослухай німецьке речення до кінця: саме там може бути головне дієслово.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_subordinate',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'Nebensätze: weil, dass, wenn, ob',
    titleUk: 'Підрядні речення',
    blocks: [
      GText('Після цих слів дієслово йде в **самий кінець**.'),
      GTable([
        ['Сполучник', 'Значення'],
        ['weil', 'бо, тому що'],
        ['dass', 'що'],
        ['wenn', 'коли, якщо'],
        ['ob', 'чи'],
        ['obwohl', 'хоча'],
        ['damit', 'щоб'],
      ]),
      GEx(
        'Ich bleibe zu Hause, weil ich krank bin.',
        'Я лишаюся вдома, бо хворий.',
      ),
      GEx('Ich weiß nicht, ob er kommt.', 'Я не знаю, чи він прийде.'),
      GText('Якщо підрядне стоїть першим, далі одразу дієслово.'),
      GEx(
        'Wenn es regnet, bleiben wir hier.',
        'Якщо йде дощ, ми лишаємося тут.',
      ),
      GTip(
        'Після **denn, und, aber, oder, sondern** порядок звичайний: Ich bleibe hier, denn ich **bin** krank. А після **deshalb, trotzdem, dann** дієслово одразу друге.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_relative',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Relativsätze',
    titleUk: 'Означальні речення: який, яка',
    blocks: [
      GText(
        'Слово **der, die, das** узгоджується з іменником за родом, а відмінок залежить від ролі в підрядному. Дієслово в кінці.',
      ),
      GTable([
        ['', 'm', 'f', 'n', 'мн.'],
        ['Nom.', 'der', 'die', 'das', 'die'],
        ['Akk.', 'den', 'die', 'das', 'die'],
        ['Dat.', 'dem', 'der', 'dem', 'denen'],
        ['Gen.', 'dessen', 'deren', 'dessen', 'deren'],
      ]),
      GEx(
        'Der Mann, der dort steht, ist mein Chef.',
        'Чоловік, який там стоїть, — мій начальник.',
      ),
      GEx('Das ist der Film, den ich gesehen habe.', 'Це фільм, який я бачив.'),
      GEx(
        'Die Frau, mit der ich spreche, ist Ärztin.',
        'Жінка, з якою я розмовляю, лікарка.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_infinitive',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Infinitiv mit zu, um zu',
    titleUk: 'Інфінітив із zu',
    blocks: [
      GText(
        'Після більшості дієслів інфінітив має **zu**. Після модальних, а також **gehen, lassen, sehen, hören** — ні.',
      ),
      GEx('Ich habe keine Lust zu kochen.', 'Мені не хочеться готувати.'),
      GEx('Er versucht, früh aufzustehen.', 'Він намагається рано вставати.'),
      GText(
        '**um… zu** — щоб, **ohne… zu** — не зробивши, **statt… zu** — замість того щоб.',
      ),
      GEx(
        'Ich lerne Deutsch, um in Berlin zu arbeiten.',
        'Я вчу німецьку, щоб працювати в Берліні.',
      ),
      GTip(
        'Якщо «щоб» стосується іншої людини, потрібне **damit**: Ich spreche langsam, damit du mich verstehst.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_reflexive',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'Reflexive Verben',
    titleUk: 'Зворотні дієслова з sich',
    blocks: [
      GTable([
        ['Хто', 'Себе', 'Собі'],
        ['ich', 'mich', 'mir'],
        ['du', 'dich', 'dir'],
        ['er, sie, es', 'sich', 'sich'],
        ['wir', 'uns', 'uns'],
        ['ihr', 'euch', 'euch'],
        ['sie, Sie', 'sich', 'sich'],
      ]),
      GEx('Ich freue mich auf den Urlaub.', 'Я радію майбутній відпустці.'),
      GEx('Wir treffen uns um sechs.', 'Ми зустрічаємося о шостій.'),
      GText('Якщо є ще один додаток, «собі» в Dativ:'),
      GEx('Ich wasche mir die Hände.', 'Я мию руки.'),
      GTip(
        'Українське «-ся» не завжди має sich: **lernen** — вчитися, **lachen** — сміятися. І навпаки: **sich erholen** — відпочивати.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_verb_prep',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Verben mit Präpositionen',
    titleUk: 'Дієслова з прийменниками',
    blocks: [
      GTable([
        ['Дієслово', 'Значення'],
        ['warten auf + Akk.', 'чекати на'],
        ['denken an + Akk.', 'думати про'],
        ['sich interessieren für', 'цікавитися'],
        ['Angst haben vor + Dat.', 'боятися'],
        ['sprechen über + Akk.', 'говорити про'],
        ['träumen von', 'мріяти про'],
      ]),
      GEx('Ich warte auf den Bus.', 'Я чекаю на автобус.'),
      GEx('Ich interessiere mich für Musik.', 'Я цікавлюся музикою.'),
      GText(
        'Про речі питаємо з **wo(r)-**, відповідаємо з **da(r)-**: worauf, darauf.',
      ),
      GEx('Worauf wartest du?', 'На що ти чекаєш?'),
      GEx('Ich freue mich darauf.', 'Я радію цьому заздалегідь.'),
      GText('Про людей — прийменник і займенник: **Auf wen wartest du?**'),
    ],
  ),
  GrammarTopic(
    id: 'gram_n_decl',
    part: GrammarPart.gram,
    level: 'B2',
    title: 'Die n-Deklination',
    titleUk: 'Слабкі іменники на -n',
    blocks: [
      GText(
        'Деякі іменники чоловічого роду мають **-n** або **-en** в усіх відмінках, крім Nominativ: **der Junge, der Kollege, der Name, der Herr, der Student, der Nachbar, der Mensch**.',
      ),
      GEx('Ich kenne diesen Herrn.', 'Я знаю цього пана.'),
      GEx('Ich spreche mit dem Kollegen.', 'Я розмовляю з колегою.'),
      GTip(
        'Сюди належать назви людей і тварин на **-e** та чужі слова на **-ent, -ant, -ist**: der Polizist → den Polizisten.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_connectors',
    part: GrammarPart.gram,
    level: 'B2',
    title: 'Doppelkonnektoren',
    titleUk: 'Парні сполучники',
    blocks: [
      GTable([
        ['Пара', 'Значення'],
        ['sowohl… als auch', 'як…, так і'],
        ['nicht nur…, sondern auch', 'не лише…, а й'],
        ['entweder… oder', 'або… або'],
        ['weder… noch', 'ні… ні'],
        ['zwar…, aber', 'хоч і…, але'],
        ['je…, desto', 'чим…, тим'],
      ]),
      GEx(
        'Ich spreche sowohl Deutsch als auch Englisch.',
        'Я говорю і німецькою, і англійською.',
      ),
      GEx('Er trinkt weder Kaffee noch Tee.', 'Він не п\'є ні кави, ні чаю.'),
      GEx(
        'Je mehr ich lerne, desto besser verstehe ich.',
        'Чим більше я вчуся, тим краще розумію.',
      ),
      GTip(
        'Після **je** дієслово в кінці, а після **desto** + прикметник — одразу дієслово.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_overview',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'Die Zeiten',
    titleUk: 'Усі часи в одній таблиці',
    blocks: [
      GTable([
        ['Час', 'Приклад', 'Коли'],
        ['Präsens', 'ich mache', 'зараз, звичка, майбутнє'],
        ['Perfekt', 'ich habe gemacht', 'минуле в розмові'],
        ['Präteritum', 'ich machte', 'минуле в тексті'],
        ['Plusquamperfekt', 'ich hatte gemacht', 'раніше за минуле'],
        ['Futur I', 'ich werde machen', 'прогноз, намір'],
        ['Futur II', 'ich werde gemacht haben', 'буде зроблено'],
      ]),
      GText(
        'Для розмови вистачає **Präsens** і **Perfekt**, а ще war і hatte.',
      ),
      GEx('Ich mache das morgen.', 'Я зроблю це завтра.'),
      GEx('Ich habe das gestern gemacht.', 'Я зробив це вчора.'),
      GTip(
        'Окремого часу «зараз у процесі» нема. Кажуть **gerade**: Ich koche gerade.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_present',
    part: GrammarPart.verb,
    level: 'A1',
    title: 'Präsens',
    titleUk: 'Теперішній час',
    blocks: [
      GTable([
        ['Хто', 'machen', 'sein', 'haben'],
        ['ich', 'mache', 'bin', 'habe'],
        ['du', 'machst', 'bist', 'hast'],
        ['er, sie, es', 'macht', 'ist', 'hat'],
        ['wir', 'machen', 'sind', 'haben'],
        ['ihr', 'macht', 'seid', 'habt'],
        ['sie, Sie', 'machen', 'sind', 'haben'],
      ]),
      GEx('Ich bin müde und habe Hunger.', 'Я втомлений і голодний.'),
      GEx('Was machst du heute?', 'Що ти робиш сьогодні?'),
      GText('Про майбутнє теж кажуть у Präsens, якщо є слово часу:'),
      GEx('Morgen fliege ich nach Wien.', 'Завтра я лечу до Відня.'),
      GTip(
        'Якщо основа на **-t** чи **-d**, вставляють **e**: du arbeit**e**st, er arbeit**e**t.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_vowel_change',
    part: GrammarPart.verb,
    level: 'A1',
    title: 'Starke Verben im Präsens',
    titleUk: 'Зміна голосного: du fährst, er isst',
    blocks: [
      GText(
        'У сильних дієслів голосний змінюється лише для **du** та **er, sie, es**.',
      ),
      GTable([
        ['Зміна', 'ich', 'du', 'er'],
        ['a → ä', 'fahre', 'fährst', 'fährt'],
        ['e → i', 'esse', 'isst', 'isst'],
        ['e → i', 'spreche', 'sprichst', 'spricht'],
        ['e → ie', 'lese', 'liest', 'liest'],
        ['e → i', 'nehme', 'nimmst', 'nimmt'],
      ]),
      GEx('Er spricht gut Deutsch.', 'Він добре говорить німецькою.'),
      GEx('Fährst du mit dem Auto?', 'Ти їдеш машиною?'),
      GEx('Sie liest gern.', 'Вона любить читати.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_imperative',
    part: GrammarPart.verb,
    level: 'A1',
    title: 'Imperativ',
    titleUk: 'Наказовий спосіб',
    blocks: [
      GTable([
        ['Кому', 'Форма'],
        ['du', 'Komm! Warte!'],
        ['ihr', 'Kommt! Wartet!'],
        ['Sie', 'Kommen Sie! Warten Sie!'],
      ]),
      GEx('Komm bitte her!', 'Підійди сюди, будь ласка!'),
      GEx('Nehmen Sie bitte Platz.', 'Сідайте, будь ласка.'),
      GEx('Sei nicht traurig.', 'Не сумуй.'),
      GText(
        'Дієслова з e → i зберігають зміну: **Nimm! Lies! Iss!** А з a → ä — ні: **Fahr!**',
      ),
      GTip('Пом\'якшити наказ допомагає **mal** або **bitte**: Hilf mir mal.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_perfekt',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'Perfekt',
    titleUk: 'Минулий у розмові',
    blocks: [
      GText(
        '**haben** або **sein** на другому місці, **Partizip II** в кінці.',
      ),
      GTable([
        ['Тип', 'Partizip II'],
        ['слабкі: ge-…-t', 'machen → gemacht'],
        ['сильні: ge-…-en', 'trinken → getrunken'],
        ['відокремлювані', 'einkaufen → eingekauft'],
        ['be-, ver-, er-… без ge-', 'verstehen → verstanden'],
        ['-ieren без ge-', 'studieren → studiert'],
      ]),
      GEx('Ich habe viel gearbeitet.', 'Я багато працював.'),
      GEx('Hast du gut geschlafen?', 'Ти добре спав?'),
      GText(
        'З **sein** — рух і зміна стану, а також sein і bleiben: **gehen, fahren, kommen, aufstehen, einschlafen, werden**.',
      ),
      GEx('Wir sind nach Hause gegangen.', 'Ми пішли додому.'),
      GEx('Ich bin um sechs aufgestanden.', 'Я встав о шостій.'),
      GTip(
        'Українці часто кажуть «ich habe gegangen». Рух з місця на місце — завжди **sein**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_praeteritum',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'Präteritum',
    titleUk: 'Минулий у тексті',
    blocks: [
      GText(
        'У розмові так кажуть переважно про **sein, haben** і модальні. У книжках і новинах — про все.',
      ),
      GTable([
        ['Хто', 'sein', 'haben', 'können', 'machen'],
        ['ich, er', 'war', 'hatte', 'konnte', 'machte'],
        ['du', 'warst', 'hattest', 'konntest', 'machtest'],
        ['wir, sie', 'waren', 'hatten', 'konnten', 'machten'],
        ['ihr', 'wart', 'hattet', 'konntet', 'machtet'],
      ]),
      GEx('Gestern war ich krank.', 'Вчора я був хворий.'),
      GEx('Ich hatte keine Zeit.', 'У мене не було часу.'),
      GEx('Er konnte nicht kommen.', 'Він не міг прийти.'),
      GText(
        'Сильні дієслова змінюють корінь: **gehen → ging, kommen → kam, sehen → sah**.',
      ),
      GTip(
        '«Коли» про один раз у минулому — **als**, про повторне — **wenn**.',
      ),
      GEx(
        'Als ich klein war, wohnten wir in Odesa.',
        'Коли я був малим, ми жили в Одесі.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_plusquam',
    part: GrammarPart.verb,
    level: 'B1',
    title: 'Plusquamperfekt',
    titleUk: 'Минуле перед минулим',
    blocks: [
      GText(
        '**hatte** або **war** + Partizip II. Дія сталася раніше за іншу минулу. Часто з **nachdem**.',
      ),
      GEx(
        'Nachdem ich gegessen hatte, ging ich schlafen.',
        'Після того як я поїв, я пішов спати.',
      ),
      GEx('Der Zug war schon abgefahren.', 'Потяг уже поїхав.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_futur',
    part: GrammarPart.verb,
    level: 'B1',
    title: 'Futur und werden',
    titleUk: 'Майбутній час і werden',
    blocks: [
      GText(
        '**werden + інфінітив** у кінці. Частіше це прогноз, обіцянка чи припущення.',
      ),
      GEx('Ich werde dir helfen.', 'Я тобі допоможу.'),
      GEx('Er wird wohl zu Hause sein.', 'Він, мабуть, удома.'),
      GTable([
        ['Роль werden', 'Приклад'],
        ['ставати', 'Es wird kalt.'],
        ['майбутній', 'Ich werde kommen.'],
        ['пасив', 'Es wird gebaut.'],
      ]),
      GEx('Es wird kalt.', 'Стає холодно.'),
      GTip('**Ich will** — це «я хочу», а не майбутній час.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_konjunktiv',
    part: GrammarPart.verb,
    level: 'B1',
    title: 'Konjunktiv II',
    titleUk: 'Умовний спосіб: я б…',
    blocks: [
      GText('**würde + інфінітив**, а для найчастіших дієслів своя форма.'),
      GTable([
        ['Дієслово', 'Форма'],
        ['sein', 'wäre'],
        ['haben', 'hätte'],
        ['können', 'könnte'],
        ['müssen', 'müsste'],
        ['інші', 'würde machen'],
      ]),
      GEx(
        'Ich würde gern nach Spanien fahren.',
        'Я б охоче поїхав до Іспанії.',
      ),
      GEx(
        'Wenn ich Zeit hätte, würde ich kommen.',
        'Якби я мав час, я б прийшов.',
      ),
      GEx('Könnten Sie mir bitte helfen?', 'Чи не могли б ви мені допомогти?'),
      GText('Про минуле: **hätte** або **wäre** + Partizip II.'),
      GEx(
        'Wenn ich das gewusst hätte, wäre ich gekommen.',
        'Якби я це знав, я б прийшов.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_passive',
    part: GrammarPart.verb,
    level: 'B1',
    title: 'Das Passiv',
    titleUk: 'Пасив',
    blocks: [
      GText(
        '**werden + Partizip II** — процес, **sein + Partizip II** — готовий стан. Виконавець — через **von**.',
      ),
      GTable([
        ['Час', 'Приклад'],
        ['Präsens', 'Das Haus wird gebaut.'],
        ['Präteritum', 'Das Haus wurde gebaut.'],
        ['Perfekt', 'Das Haus ist gebaut worden.'],
      ]),
      GEx('Hier wird Deutsch gesprochen.', 'Тут говорять німецькою.'),
      GEx('Das Haus wurde 1900 gebaut.', 'Будинок збудували 1900 року.'),
      GEx('Die Tür ist geschlossen.', 'Двері зачинені.'),
      GTip(
        'Замість пасиву в розмові часто кажуть **man**: Man spricht hier Deutsch.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_konj_eins',
    part: GrammarPart.verb,
    level: 'B2',
    title: 'Konjunktiv I',
    titleUk: 'Непряма мова в новинах',
    blocks: [
      GText(
        'У новинах так показують, що це чужі слова: **er sei, er habe, er komme**.',
      ),
      GEx(
        'Der Minister sagt, er sei zufrieden.',
        'Міністр каже, що він задоволений.',
      ),
      GEx('Sie sagte, sie habe keine Zeit.', 'Вона сказала, що не має часу.'),
      GText('У розмові кажуть просто: Er sagt, dass er zufrieden ist.'),
      GTip(
        'Якщо форма збігається зі звичайною, беруть Konjunktiv II: sie **hätten**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_du_sie',
    part: GrammarPart.nuance,
    level: 'A1',
    title: 'du oder Sie',
    titleUk: 'Ти чи ви',
    blocks: [
      GText(
        '**du** — друзі, родина, діти, часто молодь і колеги. **Sie** — незнайомі, установи, старші. На «ти» переходять після пропозиції, зазвичай від старшого.',
      ),
      GEx('Wie heißen Sie?', 'Як вас звати?'),
      GEx('Wollen wir uns duzen?', 'Перейдемо на «ти»?'),
      GText(
        'До незнайомих: **Herr** чи **Frau** + прізвище: Guten Tag, Frau Müller.',
      ),
      GTip('Слова «Fräulein» зараз не вживають.'),
    ],
  ),
  GrammarTopic(
    id: 'nuance_particles',
    part: GrammarPart.nuance,
    level: 'B1',
    title: 'Modalpartikeln: doch, mal, ja, halt',
    titleUk: 'Маленькі слова живої мови',
    blocks: [
      GText('Вони не мають прямого перекладу, але передають ставлення.'),
      GTable([
        ['Слово', 'Відтінок'],
        ['doch', 'заклик, «ж»: Komm doch!'],
        ['mal', 'пом\'якшує: Schau mal!'],
        ['ja', 'відоме обом, подив'],
        ['denn', 'цікавість у питанні'],
        ['halt, eben', '«так уже є»'],
      ]),
      GEx('Komm doch mit!', 'Ходи ж з нами!'),
      GEx('Schau mal!', 'Глянь-но!'),
      GEx('Was machst du denn da?', 'А що це ти там робиш?'),
      GEx('Das ist ja toll!', 'Та це ж чудово!'),
    ],
  ),
  GrammarTopic(
    id: 'nuance_time',
    part: GrammarPart.nuance,
    level: 'A1',
    title: 'Uhrzeit und Zahlen',
    titleUk: 'Час і числа',
    blocks: [
      GText(
        'Числа 21–99 читають **навпаки**: спершу одиниці. 25 — **fünfundzwanzig**, «п\'ять-і-двадцять».',
      ),
      GEx('Ich bin fünfundzwanzig Jahre alt.', 'Мені двадцять п\'ять років.'),
      GTable([
        ['Час', 'Кажуть'],
        ['8:15', 'Viertel nach acht'],
        ['8:30', 'halb neun'],
        ['8:45', 'Viertel vor neun'],
      ]),
      GEx('Es ist halb neun.', 'Пів на дев\'яту.'),
      GText('Дні: **am** Montag, місяці: **im** Juli, години: **um** acht.'),
      GTip(
        '**Halb neun** — це 8:30, а не 9:30. Логіка та сама, що в українському «пів на дев\'яту».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_false_friends',
    part: GrammarPart.nuance,
    level: 'B1',
    title: 'Falsche Freunde',
    titleUk: 'Оманливі слова',
    blocks: [
      GTable([
        ['Слово', 'Насправді', 'А це слово —'],
        ['der Termin', 'призначена зустріч', 'термін = die Frist'],
        ['das Magazin', 'журнал, склад', 'магазин = der Laden'],
        ['sympathisch', 'приємний (про вдачу)', 'гарний = hübsch'],
        [
          'der Akademiker',
          'людина з вищою освітою',
          'академік = das Akademiemitglied',
        ],
        ['bekommen', 'отримати', 'ставати = werden'],
      ]),
      GEx(
        'Ich habe morgen einen Termin beim Arzt.',
        'Завтра я записаний до лікаря.',
      ),
      GEx('Ich bekomme viele Briefe.', 'Я отримую багато листів.'),
      GText(
        'Для тих, хто знає англійську: **das Gift** — отрута, **also** — отже, **wer** — хто, **wo** — де.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_mistakes',
    part: GrammarPart.nuance,
    level: 'A2',
    title: 'Typische Fehler',
    titleUk: 'Типові помилки українців',
    blocks: [
      GTable([
        ['Неправильно', 'Правильно'],
        ['Ich bin 30 Jahre.', 'Ich bin 30 Jahre alt.'],
        ['Ich habe gegangen.', 'Ich bin gegangen.'],
        ['Heute ich arbeite.', 'Heute arbeite ich.'],
        ['Ich warte dich.', 'Ich warte auf dich.'],
        ['in Ukraine', 'in der Ukraine'],
        ['Ich bin kalt.', 'Mir ist kalt.'],
        ['Es gibt ein Mann.', 'Es gibt einen Mann.'],
      ]),
      GEx('Mir ist kalt.', 'Мені холодно.'),
      GEx('Ich warte auf dich.', 'Я чекаю на тебе.'),
      GEx('Es gibt hier einen Supermarkt.', 'Тут є супермаркет.'),
      GTip(
        '**Ich bin kalt** означає «я холодна людина», а **Ich bin heiß** має зовсім інший, інтимний зміст. Кажи **Mir ist kalt**, **Mir ist heiß**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_regions',
    part: GrammarPart.nuance,
    level: 'B2',
    title: 'Deutschland, Österreich, Schweiz',
    titleUk: 'Німецька в різних країнах',
    blocks: [
      GTable([
        ['Німеччина', 'Австрія', 'Швейцарія'],
        ['Guten Tag', 'Grüß Gott, Servus', 'Grüezi'],
        ['das Brötchen', 'die Semmel', 'das Brötli'],
        ['die Kartoffel', 'der Erdapfel', 'die Kartoffel'],
        ['Januar', 'Jänner', 'Januar'],
        ['das Fahrrad', 'das Fahrrad', 'das Velo'],
      ]),
      GText(
        'Усюди розуміють **Hochdeutsch**, його вчить цей застосунок. На півдні й у Швейцарії вдома говорять діалектами, які спершу важко зрозуміти.',
      ),
      GEx(
        'Können Sie bitte Hochdeutsch sprechen?',
        'Чи не могли б ви говорити літературною німецькою?',
      ),
    ],
  ),
];
