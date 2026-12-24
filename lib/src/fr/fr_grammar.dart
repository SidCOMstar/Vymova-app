// Створено tools/grammar/build_grammar.py, не редагувати вручну.
// Зміст: tools/grammar/content/fr.txt

import '../grammar.dart';

const frGrammar = <GrammarTopic>[
  GrammarTopic(
    id: 'sound_nasal',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'Les voyelles nasales',
    titleUk: 'Носові голосні',
    blocks: [
      GText(
        'Повітря йде і через рот, і через ніс. Самої **n** чи **m** не чути.',
      ),
      GTable([
        ['Звук', 'Букви', 'Приклад'],
        ['ɑ̃', 'an, am, en, em', 'enfant, temps'],
        ['ɔ̃', 'on, om', 'bon, nom'],
        ['ɛ̃', 'in, im, ain, ein, un', 'vin, pain, un'],
      ]),
      GEx('Un bon vin blanc.', 'Добре біле вино.'),
      GEx('Mon enfant mange du pain.', 'Моя дитина їсть хліб.'),
      GTip(
        'Перед голосним або подвоєною n, m носового звука нема: **bon** (носове), але **bonne** (звичайне «о» і чітке n).',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_u_ou',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'u, ou, eu',
    titleUk: 'Звуки u, ou, eu',
    blocks: [
      GTable([
        ['Букви', 'Як вимовити'],
        ['ou', 'наше «у»: vous'],
        ['u', 'кажи «і» й округли губи: tu'],
        ['eu, œu', 'кажи «е» й округли губи: deux, sœur'],
      ]),
      GText(
        'Різниця змінює слово: **tu** (ти) і **tout** (усе), **rue** (вулиця) і **roue** (колесо).',
      ),
      GEx('Tu as vu la rue ?', 'Ти бачив вулицю?'),
      GEx('Vous avez deux sœurs.', 'У вас дві сестри.'),
      GTip(
        'Не кажи «йу» замість **u**: язик залишається, як для «і», рухаються лише губи.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_r',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'Le r français',
    titleUk: 'Французьке r',
    blocks: [
      GText(
        '**R** вимовляють у горлі, задньою частиною язика, трохи схоже на м\'яке «г» чи «х». Кінчик язика лежить унизу.',
      ),
      GEx('Merci, au revoir !', 'Дякую, до побачення!'),
      GEx('Je regarde Paris.', 'Я дивлюся на Париж.'),
      GTip(
        'Українське «р» усі зрозуміють, але акцент буде сильний. Почни з «х» і додай голос.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_silent',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'Les lettres muettes',
    titleUk: 'Німі букви',
    blocks: [
      GText(
        'Кінцеві приголосні зазвичай **не читають**: peti**t**, gran**d**, vou**s**, pri**x**. Кінцеве **e** теж німе, але приголосний перед ним чути: petit**e**.',
      ),
      GText(
        'Часто читають **c, r, f, l** у кінці: sac, mer, neuf, sel. Виняток — **-er** у дієсловах: parler звучить «parlé».',
      ),
      GEx('Il est petit, elle est petite.', 'Він малий, вона мала.'),
      GEx('Les enfants parlent.', 'Діти розмовляють.'),
      GText('**H** не вимовляють ніколи: hôtel, homme.'),
      GTip(
        'Закінчення **-ent** у дієсловах німе: **ils parlent** звучить так само, як **il parle**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_liaison',
    part: GrammarPart.sound,
    level: 'A2',
    title: 'La liaison',
    titleUk: 'Зв\'язування слів',
    blocks: [
      GText('Німий приголосний оживає перед голосним наступного слова.'),
      GTable([
        ['Пишемо', 'Чуємо'],
        ['les amis', 'lez-ami'],
        ['un enfant', 'un-nenfant'],
        ['vous avez', 'vouz-avez'],
        ['petit ami', 'peti-tami'],
      ]),
      GEx('Les amis sont arrivés.', 'Друзі приїхали.'),
      GEx('Vous avez un enfant ?', 'У вас є дитина?'),
      GText('**S** і **x** звучать як «з», **d** — як «т»: grand homme.'),
      GTip(
        'Після **et** зв\'язування не роблять ніколи. Також перед **h aspiré**: les | héros, les | haricots.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'sound_letters',
    part: GrammarPart.sound,
    level: 'A1',
    title: 'Combinaisons de lettres',
    titleUk: 'Буквосполучення',
    blocks: [
      GTable([
        ['Букви', 'Звук', 'Приклад'],
        ['au, eau, o', '«о»', 'eau, beau'],
        ['ai, ei, è, ê', '«е»', 'lait, neige'],
        ['oi', '«уа»', 'trois'],
        ['ch', '«ш»', 'chat'],
        ['gn', '«нь»', 'montagne'],
        ['ill', '«й»', 'fille, famille'],
        ['qu', '«к»', 'qui'],
        ['ph', '«ф»', 'photo'],
      ]),
      GEx('Trois chats boivent du lait.', 'Троє котів п\'ють молоко.'),
      GEx('Ma fille aime la montagne.', 'Моя донька любить гори.'),
      GText(
        '**C** перед e, i, y — «с», інакше «к». **G** перед e, i, y — «ж», інакше «ґ». **S** між голосними — «з».',
      ),
      GTip('**Ville, mille, tranquille** читають із «л», а не «й».'),
    ],
  ),
  GrammarTopic(
    id: 'sound_stress',
    part: GrammarPart.sound,
    level: 'A2',
    title: 'L\'accent et le rythme',
    titleUk: 'Наголос і ритм',
    blocks: [
      GText(
        'Наголос завжди на **останньому складі**, але не слова, а цілої групи слів. Усі інші склади рівні.',
      ),
      GEx('Je voudrais un café.', 'Я хотів би каву.'),
      GEx('Je voudrais un café avec du sucre.', 'Я хотів би каву з цукром.'),
      GText('У першому реченні сильне **café**, у другому вже **sucre**.'),
      GText('Питання без перестановки слів чути лише за голосом, що зростає:'),
      GEx('Tu viens ?', 'Ти йдеш?'),
    ],
  ),
  GrammarTopic(
    id: 'spell_accents',
    part: GrammarPart.spell,
    level: 'A1',
    title: 'Les accents',
    titleUk: 'Діакритичні знаки',
    blocks: [
      GTable([
        ['Знак', 'Приклад', 'Роль'],
        ['é', 'été', 'закрите «е»'],
        ['è, ê', 'mère, fête', 'відкрите «е»'],
        ['ç', 'français', '«с» перед a, o, u'],
        ['ë, ï', 'Noël', 'букви читаємо окремо'],
        ['ô, î, û, â', 'hôtel', 'часто слід давньої s'],
      ]),
      GText(
        'Знак розрізняє слова: **a** (має) і **à** (до, в), **ou** (або) і **où** (де), **sur** (на) і **sûr** (впевнений).',
      ),
      GEx('Où est ma mère ?', 'Де моя мати?'),
      GEx('Il a une maison à Paris.', 'У нього є дім у Парижі.'),
      GTip(
        'Пропущений знак — це помилка, а не дрібниця: **mangé** (з\'їдений) і **mange** (їсть) звучать по-різному.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'spell_elision',
    part: GrammarPart.spell,
    level: 'A1',
    title: 'L\'élision',
    titleUk: 'Апостроф: l\'ami, j\'aime',
    blocks: [
      GText(
        'Перед голосним або німим h слова **le, la, je, me, te, se, ne, de, que** втрачають голосний.',
      ),
      GTable([
        ['Окремо', 'Разом'],
        ['le + ami', 'l\'ami'],
        ['je + aime', 'j\'aime'],
        ['ne + est', 'n\'est'],
        ['que + il', 'qu\'il'],
        ['si + il', 's\'il'],
      ]),
      GEx('J\'aime l\'été.', 'Я люблю літо.'),
      GEx('Ce n\'est pas l\'hôtel.', 'Це не готель.'),
      GTip(
        '**Si** скорочують лише перед il, ils: **s\'il**, але **si elle**. Слово **la** перед жіночим іменником теж стає l\': **l\'école**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'spell_homophones',
    part: GrammarPart.spell,
    level: 'A2',
    title: 'Les homophones',
    titleUk: 'Звучать однаково, пишуться по-різному',
    blocks: [
      GTable([
        ['Слово', 'Перевірка чи значення'],
        ['a', 'має (= avait)'],
        ['à', 'прийменник «до, в»'],
        ['et', 'і'],
        ['est', 'є (= était)'],
        ['son', 'його, її'],
        ['sont', 'вони є'],
        ['ces', 'ці'],
        ['ses', 'його, її (мн.)'],
        ['ce', 'цей'],
        ['se', 'себе, -ся'],
      ]),
      GEx('Il est grand et il a faim.', 'Він високий і хоче їсти.'),
      GEx('Ses amis sont à Lyon.', 'Його друзі в Ліоні.'),
      GTip(
        'Дуже часта плутанина: **-er** (інфінітив), **-é** (дієприкметник), **-ez** (ви). Перевір дієсловом vendre: якщо підходить vendre, пиши -er.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'spell_punctuation',
    part: GrammarPart.spell,
    level: 'A2',
    title: 'La ponctuation et les majuscules',
    titleUk: 'Розділові знаки й велика буква',
    blocks: [
      GText(
        'Перед **? ! : ;** французи ставлять пробіл. Лапки мають вигляд **« … »**.',
      ),
      GEx('Comment ça va ?', 'Як справи?'),
      GText(
        'Дні, місяці й мови пишуть з малої букви: **lundi, juillet, le français**. Людину певної національності — з великої: **un Français**.',
      ),
      GEx('Je parle français le lundi.', 'По понеділках я говорю французькою.'),
      GText('Кому перед **que** не ставлять: Je pense que tu as raison.'),
    ],
  ),
  GrammarTopic(
    id: 'gram_gender',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Le genre des noms',
    titleUk: 'Рід іменника',
    blocks: [
      GText(
        'Є лише чоловічий і жіночий рід. Вчи слово з артиклем, бо рід часто не такий, як в українській.',
      ),
      GTable([
        ['Рід', 'Закінчення'],
        ['чоловічий', '-age, -ment, -eau, -isme, -oir'],
        ['жіночий', '-tion, -té, -ette, -ure, -ence, -ie'],
      ]),
      GEx('Le voyage est long.', 'Подорож довга.'),
      GEx('La maison est grande.', 'Будинок великий.'),
      GTip(
        'Винятки: **la plage, la page, l\'image** — жіночі, хоч і на -age. **Le problème, le système** — чоловічі.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_articles',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Les articles',
    titleUk: 'Артиклі',
    blocks: [
      GTable([
        ['', 'Чол.', 'Жін.', 'Множина'],
        ['означений', 'le, l\'', 'la, l\'', 'les'],
        ['неозначений', 'un', 'une', 'des'],
        ['частковий', 'du, de l\'', 'de la, de l\'', 'des'],
      ]),
      GText(
        '**le, la** — конкретне або загалом усе. **un, une** — один із багатьох. **du, de la** — трохи незлічуваного.',
      ),
      GEx('J\'aime le café.', 'Я люблю каву (загалом).'),
      GEx('Je bois du café.', 'Я п\'ю каву (якусь кількість).'),
      GEx('Il y a une pomme sur la table.', 'На столі яблуко.'),
      GTip(
        'Після заперечення і слів кількості лишається **de**: pas **de** pain, beaucoup **de** gens, un kilo **de** pommes.',
      ),
      GEx('Je n\'ai pas de voiture.', 'Я не маю машини.'),
      GText(
        'З прийменниками зливаються: à + le = **au**, à + les = **aux**, de + le = **du**, de + les = **des**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_plural',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Le pluriel',
    titleUk: 'Множина',
    blocks: [
      GText(
        'Зазвичай пишуть **-s**, але його не чути. Множину чути з артикля: **le → les**.',
      ),
      GTable([
        ['Правило', 'Приклад'],
        ['+ s', 'le livre → les livres'],
        ['-s, -x, -z без змін', 'le prix → les prix'],
        ['-eau, -eu + x', 'le bateau → les bateaux'],
        ['-al → -aux', 'le cheval → les chevaux'],
      ]),
      GEx('Les livres sont chers.', 'Книжки дорогі.'),
      GEx('J\'ai vu des chevaux.', 'Я бачив коней.'),
      GTip('Особливі: **un œil → des yeux**, **monsieur → messieurs**.'),
    ],
  ),
  GrammarTopic(
    id: 'gram_adjectives',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'L\'adjectif',
    titleUk: 'Прикметник',
    blocks: [
      GText(
        'Узгоджується з іменником: жіночий рід **+ e**, множина **+ s**. Зазвичай стоїть **після** іменника.',
      ),
      GEx('une voiture rouge', 'червона машина'),
      GEx('Elle porte une robe verte.', 'На ній зелена сукня.'),
      GText(
        'Перед іменником стоять короткі часті слова: **beau, bon, petit, grand, jeune, vieux, nouveau, joli, mauvais**.',
      ),
      GEx('C\'est une petite ville.', 'Це маленьке місто.'),
      GTable([
        ['Чол.', 'Перед голосним', 'Жін.'],
        ['beau', 'bel', 'belle'],
        ['nouveau', 'nouvel', 'nouvelle'],
        ['vieux', 'vieil', 'vieille'],
      ]),
      GTip(
        'Місце змінює зміст: **un ancien hôpital** (колишня лікарня), **un hôpital ancien** (старовинна лікарня).',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_possessive',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Mon, ma, mes',
    titleUk: 'Мій, моя, мої',
    blocks: [
      GTable([
        ['Хто', 'Чол.', 'Жін.', 'Мн.'],
        ['я', 'mon', 'ma', 'mes'],
        ['ти', 'ton', 'ta', 'tes'],
        ['він, вона', 'son', 'sa', 'ses'],
        ['ми', 'notre', 'notre', 'nos'],
        ['ви', 'votre', 'votre', 'vos'],
        ['вони', 'leur', 'leur', 'leurs'],
      ]),
      GEx('Ma sœur et mon frère.', 'Моя сестра і мій брат.'),
      GEx('C\'est leur maison.', 'Це їхній будинок.'),
      GTip(
        'Слово узгоджується з **річчю**, а не власником: **son livre** — і «його», і «її книга». Перед голосним у жіночому роді — **mon amie**, а не «ma amie».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_questions',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'Poser une question',
    titleUk: 'Питання',
    blocks: [
      GText('Те саме питання можна поставити трьома способами.'),
      GTable([
        ['Стиль', 'Приклад'],
        ['розмовний', 'Tu parles français ?'],
        ['нейтральний', 'Est-ce que tu parles français ?'],
        ['офіційний', 'Parles-tu français ?'],
      ]),
      GEx('Est-ce que vous avez une table ?', 'У вас є столик?'),
      GEx('Où habites-tu ?', 'Де ти живеш?'),
      GEx('Qu\'est-ce que c\'est ?', 'Що це?'),
      GText(
        'Слова: **qui** хто, **que** що, **où** де, **quand** коли, **pourquoi** чому, **comment** як, **combien** скільки, **quel** який.',
      ),
      GTip('«Так» на заперечне питання — **si**: Tu ne viens pas ? **Si !**'),
    ],
  ),
  GrammarTopic(
    id: 'gram_negation',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'La négation',
    titleUk: 'Заперечення',
    blocks: [
      GText('Заперечення має дві частини навколо дієслова: **ne… pas**.'),
      GTable([
        ['Форма', 'Значення'],
        ['ne… pas', 'не'],
        ['ne… jamais', 'ніколи'],
        ['ne… rien', 'нічого'],
        ['ne… plus', 'більше не'],
        ['ne… personne', 'нікого'],
        ['ne… que', 'лише'],
      ]),
      GEx('Je ne comprends pas.', 'Я не розумію.'),
      GEx('Il ne mange jamais de viande.', 'Він ніколи не їсть м\'яса.'),
      GEx('Je n\'ai rien vu.', 'Я нічого не бачив.'),
      GTip(
        'У розмові **ne** часто зникає: «Je sais pas». Писати так варто лише друзям.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_cest',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'C\'est ou il est',
    titleUk: 'C\'est чи il est',
    blocks: [
      GText(
        '**C\'est** + артикль чи ім\'я. **Il est, elle est** + прикметник або професія без артикля.',
      ),
      GEx('C\'est un bon médecin.', 'Це добрий лікар.'),
      GEx('Il est médecin.', 'Він лікар.'),
      GEx('C\'est beau !', 'Це гарно!'),
      GText('**Il y a** — «є, існує»:'),
      GEx('Il y a un café ici ?', 'Тут є кафе?'),
      GEx('Je suis arrivé il y a deux jours.', 'Я приїхав два дні тому.'),
    ],
  ),
  GrammarTopic(
    id: 'gram_places',
    part: GrammarPart.gram,
    level: 'A1',
    title: 'À, en, au, chez',
    titleUk: 'Прийменники місця',
    blocks: [
      GTable([
        ['Де, куди', 'Прийменник', 'Приклад'],
        ['місто', 'à', 'à Paris'],
        ['країна жіночого роду', 'en', 'en Ukraine'],
        ['країна чоловічого роду', 'au', 'au Canada'],
        ['країна в множині', 'aux', 'aux États-Unis'],
        ['в людини', 'chez', 'chez le médecin'],
      ]),
      GEx('J\'habite en Ukraine, à Kyiv.', 'Я живу в Україні, у Києві.'),
      GEx('Je vais chez le médecin.', 'Я йду до лікаря.'),
      GText(
        'Звідки: **de** Paris, **de** France, **du** Canada, **des** États-Unis.',
      ),
      GTip(
        '«Де» і «куди» французькою однакові: **je suis à Paris, je vais à Paris**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_pronouns',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'Les pronoms compléments',
    titleUk: 'Займенники: його, йому',
    blocks: [
      GText('Стоять **перед** дієсловом.'),
      GTable([
        ['Хто', 'Кого', 'Кому', 'З прийм.'],
        ['je', 'me', 'me', 'moi'],
        ['tu', 'te', 'te', 'toi'],
        ['il', 'le', 'lui', 'lui'],
        ['elle', 'la', 'lui', 'elle'],
        ['nous', 'nous', 'nous', 'nous'],
        ['vous', 'vous', 'vous', 'vous'],
        ['ils, elles', 'les', 'leur', 'eux, elles'],
      ]),
      GEx('Je le connais.', 'Я його знаю.'),
      GEx('Je lui téléphone.', 'Я телефоную йому.'),
      GEx('Viens avec moi.', 'Ходи зі мною.'),
      GText(
        'Якщо займенників два: **me, te, nous, vous → le, la, les → lui, leur**.',
      ),
      GEx('Il me le donne.', 'Він дає мені це.'),
      GTip(
        'У ствердному наказі займенник іде після: **Regarde-moi ! Donne-le-lui !**',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_y_en',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'Les pronoms y et en',
    titleUk: 'Займенники y та en',
    blocks: [
      GText(
        '**y** заміняє місце або à + річ. **en** заміняє de + річ або кількість.',
      ),
      GEx(
        'Tu vas à Paris ? Oui, j\'y vais.',
        'Ти їдеш до Парижа? Так, їду (туди).',
      ),
      GEx('Tu veux du café ? Oui, j\'en veux.', 'Хочеш кави? Так, хочу.'),
      GEx('J\'en ai trois.', 'У мене таких три.'),
      GTip(
        'Навіть якщо українською слово можна пропустити, французькою **y** чи **en** потрібні: не «j\'ai trois», а **j\'en ai trois**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_comparison',
    part: GrammarPart.gram,
    level: 'A2',
    title: 'La comparaison',
    titleUk: 'Порівняння',
    blocks: [
      GTable([
        ['Форма', 'Значення'],
        ['plus… que', 'більш… ніж'],
        ['moins… que', 'менш… ніж'],
        ['aussi… que', 'такий самий… як'],
        ['le plus, la plus', 'най-'],
      ]),
      GText(
        'Особливі: bon → **meilleur**, bien → **mieux**, mauvais → **pire**.',
      ),
      GEx('Paris est plus grand que Lyon.', 'Париж більший за Ліон.'),
      GEx('Elle est aussi grande que moi.', 'Вона такого самого зросту, як я.'),
      GEx(
        'C\'est le meilleur restaurant de la ville.',
        'Це найкращий ресторан міста.',
      ),
      GTip(
        '**Meilleur** — до іменника (кращий), **mieux** — до дієслова (краще): Tu chantes **mieux**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_relative',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Qui, que, dont, où',
    titleUk: 'Який: qui, que, dont, où',
    blocks: [
      GTable([
        ['Слово', 'Коли'],
        ['qui', 'підмет: далі дієслово'],
        ['que', 'додаток: далі підмет'],
        ['où', 'місце або час'],
        ['dont', 'замість de + …'],
      ]),
      GEx(
        'L\'homme qui parle est mon père.',
        'Чоловік, який говорить, — мій батько.',
      ),
      GEx('Le film que j\'ai vu est bon.', 'Фільм, який я бачив, добрий.'),
      GEx('La ville où je suis né.', 'Місто, де я народився.'),
      GEx('Le livre dont je parle.', 'Книга, про яку я говорю.'),
      GTip(
        '**Qui** ніколи не скорочують, а **que** перед голосним стає **qu\'**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'gram_connectors',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Les mots de liaison',
    titleUk: 'Слова-зв\'язки',
    blocks: [
      GTable([
        ['Слово', 'Значення'],
        ['parce que, car', 'бо'],
        ['donc, alors', 'отже'],
        ['mais, pourtant', 'але, однак'],
        ['si', 'якщо'],
        ['quand, pendant que', 'коли, поки'],
        ['bien que + subjonctif', 'хоча'],
        ['grâce à, à cause de', 'завдяки, через'],
      ]),
      GEx(
        'Je reste ici parce que je suis fatigué.',
        'Я лишаюся тут, бо втомлений.',
      ),
      GEx(
        'Il pleut, donc je prends un parapluie.',
        'Іде дощ, тож я беру парасольку.',
      ),
      GEx('Grâce à toi, j\'ai compris.', 'Завдяки тобі я зрозумів.'),
    ],
  ),
  GrammarTopic(
    id: 'gram_reported',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'Le discours indirect',
    titleUk: 'Непряма мова',
    blocks: [
      GText(
        '«Що» — **que**, «чи» — **si**. Якщо «сказав» у минулому, час зсувається.',
      ),
      GTable([
        ['Пряма', 'Після il a dit que'],
        ['présent', 'imparfait'],
        ['passé composé', 'plus-que-parfait'],
        ['futur', 'conditionnel'],
      ]),
      GEx('Il dit qu\'il est malade.', 'Він каже, що хворий.'),
      GEx('Elle a dit qu\'elle viendrait.', 'Вона сказала, що прийде.'),
      GEx('Je ne sais pas s\'il est là.', 'Я не знаю, чи він тут.'),
      GTip('«Що» в питанні стає **ce que**: Dis-moi **ce que** tu veux.'),
    ],
  ),
  GrammarTopic(
    id: 'gram_passive',
    part: GrammarPart.gram,
    level: 'B1',
    title: 'La voix passive',
    titleUk: 'Пасив',
    blocks: [
      GText(
        '**être + participe passé**, виконавець через **par**. Дієприкметник узгоджується з підметом.',
      ),
      GEx('Le pont a été construit en 1900.', 'Міст збудували 1900 року.'),
      GEx('La lettre est écrite par ma mère.', 'Лист написала моя мама.'),
      GTip(
        'У розмові пасиву уникають, кажуть **on**: On a construit le pont. Або зворотне дієслово: **Ça se mange froid** — «це їдять холодним».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_overview',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'Les temps',
    titleUk: 'Усі часи в одній таблиці',
    blocks: [
      GTable([
        ['Час', 'Приклад', 'Коли'],
        ['présent', 'je parle', 'зараз, звичка'],
        ['passé composé', 'j\'ai parlé', 'завершена дія'],
        ['imparfait', 'je parlais', 'тло, звичка в минулому'],
        ['plus-que-parfait', 'j\'avais parlé', 'раніше за минуле'],
        ['futur proche', 'je vais parler', 'найближче майбутнє'],
        ['futur simple', 'je parlerai', 'майбутнє'],
        ['conditionnel', 'je parlerais', 'я б говорив'],
        ['subjonctif', 'que je parle', 'бажання, потреба'],
      ]),
      GText(
        'Для щоденної розмови вистачає présent, passé composé, imparfait і futur proche.',
      ),
      GEx('Je parle avec Anna.', 'Я розмовляю з Анною.'),
      GEx('J\'ai parlé avec Anna hier.', 'Я розмовляв з Анною вчора.'),
      GEx('Je vais parler avec Anna demain.', 'Я поговорю з Анною завтра.'),
      GTip(
        'У книжках є ще **passé simple** (il parla). Його треба впізнавати, але в розмові не вживають.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_present',
    part: GrammarPart.verb,
    level: 'A1',
    title: 'Le présent',
    titleUk: 'Теперішній час',
    blocks: [
      GText('Три групи дієслів:'),
      GTable([
        ['Хто', 'parler', 'finir', 'vendre'],
        ['je', 'parle', 'finis', 'vends'],
        ['tu', 'parles', 'finis', 'vends'],
        ['il, elle, on', 'parle', 'finit', 'vend'],
        ['nous', 'parlons', 'finissons', 'vendons'],
        ['vous', 'parlez', 'finissez', 'vendez'],
        ['ils, elles', 'parlent', 'finissent', 'vendent'],
      ]),
      GEx('Nous parlons français.', 'Ми говоримо французькою.'),
      GEx('Vous finissez à quelle heure ?', 'О котрій ви закінчуєте?'),
      GEx('Je travaille en ce moment.', 'Я зараз працюю.'),
      GText(
        '«Саме зараз у процесі» — **être en train de**: Je suis en train de manger.',
      ),
      GTip(
        'Займенник обов\'язковий: не «parle», а **je parle**. Адже parle, parles, parlent звучать однаково.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_irregular',
    part: GrammarPart.verb,
    level: 'A1',
    title: 'Être, avoir, aller, faire',
    titleUk: 'Найважливіші неправильні дієслова',
    blocks: [
      GTable([
        ['Хто', 'être', 'avoir', 'aller', 'faire'],
        ['je', 'suis', 'ai', 'vais', 'fais'],
        ['tu', 'es', 'as', 'vas', 'fais'],
        ['il', 'est', 'a', 'va', 'fait'],
        ['nous', 'sommes', 'avons', 'allons', 'faisons'],
        ['vous', 'êtes', 'avez', 'allez', 'faites'],
        ['ils', 'sont', 'ont', 'vont', 'font'],
      ]),
      GEx(
        'Je suis ukrainien et j\'ai trente ans.',
        'Я українець, мені тридцять років.',
      ),
      GEx('Ils font du sport.', 'Вони займаються спортом.'),
      GText(
        'Також вивчи: **pouvoir** (je peux), **vouloir** (je veux), **devoir** (je dois), **savoir** (je sais), **venir** (je viens), **prendre** (je prends).',
      ),
      GEx('Je ne peux pas venir.', 'Я не можу прийти.'),
      GTip(
        'З **avoir** кажуть вік, голод, спрагу, холод, страх: **j\'ai faim, j\'ai froid, j\'ai peur**, а не «je suis faim».',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_reflexive',
    part: GrammarPart.verb,
    level: 'A1',
    title: 'Les verbes pronominaux',
    titleUk: 'Дієслова з se',
    blocks: [
      GTable([
        ['Хто', 'se lever'],
        ['je', 'me lève'],
        ['tu', 'te lèves'],
        ['il, elle, on', 'se lève'],
        ['nous', 'nous levons'],
        ['vous', 'vous levez'],
        ['ils, elles', 'se lèvent'],
      ]),
      GEx('Je me lève à sept heures.', 'Я встаю о сьомій.'),
      GEx('Comment tu t\'appelles ?', 'Як тебе звати?'),
      GEx('Ils se connaissent bien.', 'Вони добре знайомі.'),
      GTip('У минулому часі завжди з **être**: Je me **suis** levé tôt.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_imperative',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'L\'impératif',
    titleUk: 'Наказовий спосіб',
    blocks: [
      GText(
        'Беремо форму présent без займенника: **tu, nous, vous**. У дієслів на -er форма tu втрачає **-s**.',
      ),
      GTable([
        ['Кому', 'Форма'],
        ['ти', 'Parle !'],
        ['нумо', 'Parlons !'],
        ['ви', 'Parlez !'],
      ]),
      GEx('Écoute-moi !', 'Послухай мене!'),
      GEx('Allons-y !', 'Ходімо!'),
      GEx('Ne parlez pas si vite.', 'Не говоріть так швидко.'),
      GText('Особливі: être → **sois, soyez**, avoir → **aie, ayez**.'),
      GEx('Soyez les bienvenus.', 'Ласкаво просимо.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_passe_compose',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'Le passé composé',
    titleUk: 'Минулий завершений',
    blocks: [
      GText('**avoir** або **être** у présent + **participe passé**.'),
      GTable([
        ['Група', 'Participe passé'],
        ['-er', 'parler → parlé'],
        ['-ir', 'finir → fini'],
        ['-re', 'vendre → vendu'],
        [
          'особливі',
          'faire → fait, voir → vu, prendre → pris, mettre → mis, être → été, avoir → eu',
        ],
      ]),
      GEx('J\'ai mangé une pomme.', 'Я з\'їв яблуко.'),
      GEx('Nous avons vu ce film.', 'Ми бачили цей фільм.'),
      GText(
        'З **être** — зворотні дієслова і рух чи зміна стану: **aller, venir, arriver, partir, entrer, sortir, monter, descendre, naître, mourir, rester, tomber**.',
      ),
      GEx('Il est parti hier.', 'Він поїхав учора.'),
      GEx('Elle est née en juillet.', 'Вона народилася в липні.'),
      GTip(
        'З être дієприкметник узгоджують з підметом: elle est parti**e**, ils sont parti**s**. З avoir — ні, хіба що додаток стоїть попереду: la lettre que j\'ai écrit**e**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_imparfait',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'L\'imparfait',
    titleUk: 'Минулий незавершений',
    blocks: [
      GText(
        'Корінь від форми **nous** + **-ais, -ais, -ait, -ions, -iez, -aient**. Виняток — être: **j\'étais**.',
      ),
      GTable([
        ['', 'Imparfait', 'Passé composé'],
        ['Що', 'тло, опис, звичка', 'подія, результат'],
        ['Підказки', 'toujours, souvent', 'hier, soudain'],
      ]),
      GEx(
        'Quand j\'étais petit, j\'habitais à Odessa.',
        'Коли я був малим, я жив в Одесі.',
      ),
      GEx('Je dormais quand tu as appelé.', 'Я спав, коли ти подзвонив.'),
      GEx('Il faisait froid.', 'Було холодно.'),
      GTip(
        'Проста підказка: «робив» (процес, звичка) — imparfait, «зробив» — passé composé.',
      ),
      GText(
        'Пропозиція: **Si on allait au cinéma ?** — «а може, підемо в кіно?»',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_plusque',
    part: GrammarPart.verb,
    level: 'B1',
    title: 'Le plus-que-parfait',
    titleUk: 'Минуле перед минулим',
    blocks: [
      GText('**avoir** або **être** в imparfait + participe passé.'),
      GEx('Le train était déjà parti.', 'Потяг уже пішов.'),
      GEx('J\'avais oublié mes clés.', 'Я забув (перед тим) ключі.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_futur',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'Le futur',
    titleUk: 'Майбутній час',
    blocks: [
      GTable([
        ['Форма', 'Як утворити', 'Коли'],
        ['futur proche', 'aller + інфінітив', 'план, скоро'],
        [
          'futur simple',
          'інфінітив + -ai, -as, -a, -ons, -ez, -ont',
          'прогноз, обіцянка',
        ],
      ]),
      GEx('Je vais acheter du pain.', 'Я куплю хліба.'),
      GEx('Demain, il fera beau.', 'Завтра буде гарна погода.'),
      GEx('Je t\'appellerai ce soir.', 'Я подзвоню тобі ввечері.'),
      GText(
        'Особливі корені: être → **ser-**, avoir → **aur-**, aller → **ir-**, faire → **fer-**, venir → **viendr-**, pouvoir → **pourr-**.',
      ),
      GTip(
        'Після **quand** про майбутнє — futur: Quand je **serai** grand. А після **si** — лише présent.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_conditionnel',
    part: GrammarPart.verb,
    level: 'B1',
    title: 'Le conditionnel',
    titleUk: 'Умовний спосіб: я б…',
    blocks: [
      GText(
        'Корінь майбутнього + закінчення imparfait: **je parlerais, je serais, j\'aurais**.',
      ),
      GEx(
        'Je voudrais une baguette, s\'il vous plaît.',
        'Мені, будь ласка, багет.',
      ),
      GEx('Tu devrais dormir.', 'Тобі варто поспати.'),
      GTable([
        ['Умова', 'Si +', 'Головна частина'],
        ['реальна', 'présent', 'futur'],
        ['нереальна зараз', 'imparfait', 'conditionnel'],
        ['нереальна в минулому', 'plus-que-parfait', 'conditionnel passé'],
      ]),
      GEx('Si j\'ai le temps, je viendrai.', 'Якщо матиму час, я прийду.'),
      GEx(
        'Si j\'avais le temps, je viendrais.',
        'Якби я мав час, я б прийшов.',
      ),
      GEx('Si j\'avais su, je serais venu.', 'Якби я знав, я б прийшов.'),
      GTip(
        'Після **si** умовного ніколи не ставлять: не «si j\'aurais», а **si j\'avais**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_subjonctif',
    part: GrammarPart.verb,
    level: 'B1',
    title: 'Le subjonctif',
    titleUk: 'Умовно-бажальний спосіб',
    blocks: [
      GText(
        'Потрібен після **que**, коли йдеться про бажання, потребу, почуття, сумнів. Корінь від форми **ils** + **-e, -es, -e, -ions, -iez, -ent**.',
      ),
      GTable([
        ['Дієслово', 'Форма'],
        ['être', 'que je sois'],
        ['avoir', 'que j\'aie'],
        ['aller', 'que j\'aille'],
        ['faire', 'que je fasse'],
        ['pouvoir', 'que je puisse'],
      ]),
      GEx('Il faut que tu viennes.', 'Треба, щоб ти прийшов.'),
      GEx('Je veux que tu sois heureux.', 'Я хочу, щоб ти був щасливий.'),
      GEx('Je suis content que vous soyez là.', 'Я радий, що ви тут.'),
      GTip(
        'Після **je pense que, je sais que, j\'espère que** — звичайний час. Але **je ne pense pas que** зазвичай веде subjonctif.',
      ),
      GText('Якщо підмет той самий, беруть інфінітив: Je veux **partir**.'),
    ],
  ),
  GrammarTopic(
    id: 'verb_gerondif',
    part: GrammarPart.verb,
    level: 'B2',
    title: 'Le gérondif',
    titleUk: 'Роблячи: en + -ant',
    blocks: [
      GText(
        'Корінь від форми **nous** + **-ant**, перед ним **en**: одночасність або спосіб.',
      ),
      GEx('Il mange en regardant la télé.', 'Він їсть, дивлячись телевізор.'),
      GEx(
        'C\'est en parlant qu\'on apprend.',
        'Вчишся саме тоді, коли говориш.',
      ),
      GText(
        'Особливі: être → **étant**, avoir → **ayant**, savoir → **sachant**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'verb_recent',
    part: GrammarPart.verb,
    level: 'A2',
    title: 'Venir de, être sur le point de',
    titleUk: 'Щойно і ось-ось',
    blocks: [
      GText(
        '**venir de + інфінітив** — щойно зробив. **être sur le point de** — ось-ось зробить.',
      ),
      GEx('Je viens de manger.', 'Я щойно поїв.'),
      GEx('Le train est sur le point de partir.', 'Потяг ось-ось відійде.'),
      GText('Скільки триває: **depuis** з теперішнім часом.'),
      GEx('J\'apprends le français depuis un an.', 'Я вчу французьку вже рік.'),
      GTip(
        'Не кажи «j\'ai appris depuis un an»: якщо дія триває, потрібен **présent**.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_tu_vous',
    part: GrammarPart.nuance,
    level: 'A1',
    title: 'Tu ou vous',
    titleUk: 'Ти чи ви',
    blocks: [
      GText(
        '**vous** — незнайомі, продавці, старші, робота. **tu** — друзі, родина, діти. Перейти на «ти» пропонують.',
      ),
      GEx(
        'Bonjour madame, vous allez bien ?',
        'Добрий день, пані, як ваші справи?',
      ),
      GEx('On peut se tutoyer ?', 'Можемо перейти на «ти»?'),
      GTip(
        'Заходячи до крамниці, завжди скажи **Bonjour**. Без вітання прохання звучить грубо.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_on',
    part: GrammarPart.nuance,
    level: 'A1',
    title: 'On',
    titleUk: 'Слово on: ми, люди',
    blocks: [
      GText(
        'У розмові **on** зазвичай означає «ми», а дієслово має форму він/вона. Ще on — «люди, хтось».',
      ),
      GEx('On va au marché ?', 'Підемо на ринок?'),
      GEx(
        'En France, on mange beaucoup de fromage.',
        'У Франції їдять багато сиру.',
      ),
      GEx('On m\'a dit que tu étais malade.', 'Мені сказали, що ти хворів.'),
    ],
  ),
  GrammarTopic(
    id: 'nuance_numbers',
    part: GrammarPart.nuance,
    level: 'A1',
    title: 'Les nombres 70 à 99',
    titleUk: 'Дивні числа 70–99',
    blocks: [
      GTable([
        ['Число', 'Французькою', 'Дослівно'],
        ['70', 'soixante-dix', '60 + 10'],
        ['75', 'soixante-quinze', '60 + 15'],
        ['80', 'quatre-vingts', '4 × 20'],
        ['90', 'quatre-vingt-dix', '4 × 20 + 10'],
        ['99', 'quatre-vingt-dix-neuf', '4 × 20 + 19'],
      ]),
      GEx(
        'Ma grand-mère a quatre-vingt-douze ans.',
        'Моїй бабусі дев\'яносто два роки.',
      ),
      GEx('Ça coûte soixante-quinze euros.', 'Це коштує сімдесят п\'ять євро.'),
      GTip(
        'У Бельгії і Швейцарії кажуть простіше: **septante** (70), **nonante** (90).',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_spoken',
    part: GrammarPart.nuance,
    level: 'B1',
    title: 'Le français parlé',
    titleUk: 'Жива розмовна мова',
    blocks: [
      GTable([
        ['Пишуть', 'Кажуть'],
        ['je ne sais pas', 'j\'sais pas, chais pas'],
        ['tu as', 't\'as'],
        ['il y a', 'y a'],
        ['cela', 'ça'],
        ['nous allons', 'on va'],
      ]),
      GEx('Ça marche !', 'Домовилися!'),
      GEx('C\'est pas grave.', 'Нічого страшного.'),
      GEx('T\'as faim ?', 'Ти голодний?'),
      GTip(
        'Слова-паузи **euh, ben, bah, bon, du coup** нічого не означають, їх можна пропускати повз вуха.',
      ),
    ],
  ),
  GrammarTopic(
    id: 'nuance_false_friends',
    part: GrammarPart.nuance,
    level: 'B1',
    title: 'Les faux amis',
    titleUk: 'Оманливі слова',
    blocks: [
      GTable([
        ['Слово', 'Насправді', 'А це слово —'],
        ['le magazine', 'журнал', 'магазин = le magasin'],
        ['la figure', 'обличчя', 'фігура (тіла) = la silhouette'],
        ['le cabinet', 'кабінет лікаря, юриста', 'робочий кабінет = le bureau'],
        ['le costume', 'чоловічий костюм', 'жіночий = le tailleur'],
        ['sympathique', 'приємний (про вдачу)', 'гарний = joli, beau'],
        ['actuellement', 'зараз', 'актуальний = d\'actualité'],
        ['la librairie', 'книгарня', 'бібліотека = la bibliothèque'],
      ]),
      GEx('J\'achète un livre à la librairie.', 'Я купую книгу в книгарні.'),
      GEx('Il est très sympathique.', 'Він дуже приємний.'),
    ],
  ),
  GrammarTopic(
    id: 'nuance_savoir',
    part: GrammarPart.nuance,
    level: 'B1',
    title: 'Savoir ou connaître, etc.',
    titleUk: 'Схожі дієслова',
    blocks: [
      GTable([
        ['Дієслово', 'Коли'],
        ['savoir', 'знати факт, уміти'],
        ['connaître', 'знати людину, місце'],
        ['pouvoir', 'могти зараз'],
        ['parler, dire', 'говорити, сказати'],
        ['apporter, amener', 'принести річ, привести людину'],
        ['visiter, rendre visite à', 'місце, людину'],
      ]),
      GEx('Je sais nager.', 'Я вмію плавати.'),
      GEx('Je connais bien cette ville.', 'Я добре знаю це місто.'),
      GEx('J\'ai rendu visite à ma tante.', 'Я відвідав тітку.'),
    ],
  ),
  GrammarTopic(
    id: 'nuance_mistakes',
    part: GrammarPart.nuance,
    level: 'A2',
    title: 'Erreurs typiques',
    titleUk: 'Типові помилки українців',
    blocks: [
      GTable([
        ['Неправильно', 'Правильно'],
        ['Je suis 30 ans.', 'J\'ai 30 ans.'],
        ['Je suis froid.', 'J\'ai froid.'],
        ['J\'ai allé.', 'Je suis allé.'],
        ['J\'attends pour toi.', 'Je t\'attends.'],
        ['Je téléphone Anna.', 'Je téléphone à Anna.'],
        ['beaucoup des gens', 'beaucoup de gens'],
        ['Je veux que tu viens.', 'Je veux que tu viennes.'],
      ]),
      GEx('Je t\'attends devant la gare.', 'Я чекаю тебе перед вокзалом.'),
      GEx('Je téléphone à Anna.', 'Я телефоную Анні.'),
      GEx('Tu me manques.', 'Я за тобою сумую.'),
      GTip(
        '**Tu me manques** дослівно «ти мені бракуєш». Підмет тут — той, за ким сумують.',
      ),
    ],
  ),
];
