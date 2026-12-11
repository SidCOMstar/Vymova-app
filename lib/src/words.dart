/// Перші 50 слів для прототипу: 8 тематичних груп, британська вимова (IPA).
class Word {
  const Word(this.id, this.en, this.ipa, this.uk, this.sentence, this.sentenceUk,
      {this.tip});

  final String id;
  final String en;
  final String ipa;
  final String uk;
  final String sentence;
  final String sentenceUk;

  /// Підказка українською для звуку, з яким українці часто помиляються.
  final String? tip;
}

class WordGroup {
  const WordGroup(this.id, this.title, this.words);

  final String id;
  final String title;
  final List<Word> words;
}

const _th = 'th: кінчик язика між зубами, видихай без голосу. Не «с» і не «ф».';
const _thVoiced = 'th у mother/father: язик між зубами, але з голосом. Не «д» і не «з».';
const _w = 'w: губи трубочкою, як коротке «у», потім одразу голосна. Не «в».';
const _ae = 'æ: рот широко, щось середнє між «а» та «е».';
const _er = 'ɜː: довгий звук, губи не округлюй, r не вимовляється.';
const _final = 'Дзвінкий звук у кінці слова не оглушуй: dog, не «док».';
const _long = 'ː означає довгий звук: тягни його довше, ніж в українській.';
const _r = 'У британській вимові r після голосної не вимовляється: car /kɑː/.';

const groups = <WordGroup>[
  WordGroup('animals', 'Тварини', [
    Word('cat', 'cat', '/kæt/', 'кіт', 'My cat drives a red bus.',
        'Мій кіт водить червоний автобус.', tip: _ae),
    Word('dog', 'dog', '/dɒɡ/', 'собака', 'The dog reads a book.',
        'Собака читає книжку.', tip: _final),
    Word('fish', 'fish', '/fɪʃ/', 'риба', 'A fish can not run.',
        'Риба не вміє бігати.'),
    Word('bird', 'bird', '/bɜːd/', 'птах', 'The bird sings in the park.',
        'Птах співає в парку.', tip: _er),
    Word('horse', 'horse', '/hɔːs/', 'кінь', 'A horse sleeps in my bed.',
        'Кінь спить у моєму ліжку.', tip: _long),
    Word('frog', 'frog', '/frɒɡ/', 'жаба', 'The frog drinks tea.',
        'Жаба п\'є чай.', tip: _final),
  ]),
  WordGroup('food', 'Їжа', [
    Word('bread', 'bread', '/bred/', 'хліб', 'I eat bread with cheese.',
        'Я їм хліб із сиром.', tip: _final),
    Word('milk', 'milk', '/mɪlk/', 'молоко', 'The cat drinks milk.',
        'Кіт п\'є молоко.'),
    Word('egg', 'egg', '/eɡ/', 'яйце', 'An egg sits on a chair.',
        'Яйце сидить на стільці.', tip: _final),
    Word('apple', 'apple', '/ˈæpl/', 'яблуко', 'The apple is green.',
        'Яблуко зелене.', tip: _ae),
    Word('cheese', 'cheese', '/tʃiːz/', 'сир', 'The cheese is happy.',
        'Сир щасливий.', tip: _long),
    Word('tea', 'tea', '/tiː/', 'чай', 'My dog drinks hot tea.',
        'Мій собака п\'є гарячий чай.', tip: _long),
    Word('water', 'water', '/ˈwɔːtə/', 'вода', 'The fish drinks cold water.',
        'Риба п\'є холодну воду.', tip: _w),
  ]),
  WordGroup('colours', 'Кольори', [
    Word('red', 'red', '/red/', 'червоний', 'I have a red horse.',
        'У мене червоний кінь.'),
    Word('blue', 'blue', '/bluː/', 'синій', 'The cheese is blue.',
        'Сир синій.', tip: _long),
    Word('green', 'green', '/ɡriːn/', 'зелений', 'A green frog sings.',
        'Зелена жаба співає.', tip: _long),
    Word('black', 'black', '/blæk/', 'чорний', 'The black cat eats bread.',
        'Чорний кіт їсть хліб.', tip: _ae),
    Word('white', 'white', '/waɪt/', 'білий', 'Milk is white.',
        'Молоко біле.', tip: _w),
    Word('yellow', 'yellow', '/ˈjeləʊ/', 'жовтий', 'My bus is yellow.',
        'Мій автобус жовтий.'),
  ]),
  WordGroup('home', 'Дім', [
    Word('house', 'house', '/haʊs/', 'будинок', 'A big house sits on a fish.',
        'Великий будинок сидить на рибі.'),
    Word('door', 'door', '/dɔː/', 'двері', 'The door is blue.',
        'Двері сині.', tip: _r),
    Word('window', 'window', '/ˈwɪndəʊ/', 'вікно', 'A bird looks in the window.',
        'Птах заглядає у вікно.', tip: _w),
    Word('bed', 'bed', '/bed/', 'ліжко', 'My bed is cold.',
        'Моє ліжко холодне.', tip: _final),
    Word('table', 'table', '/ˈteɪbl/', 'стіл', 'The dog sleeps on the table.',
        'Собака спить на столі.'),
    Word('chair', 'chair', '/tʃeə/', 'стілець', 'A frog sits on my chair.',
        'Жаба сидить на моєму стільці.', tip: _r),
  ]),
  WordGroup('family', 'Сім\'я', [
    Word('mother', 'mother', '/ˈmʌðə/', 'мама', 'My mother drives a fast car.',
        'Моя мама водить швидку машину.', tip: _thVoiced),
    Word('father', 'father', '/ˈfɑːðə/', 'тато', 'My father sings to the horse.',
        'Мій тато співає коневі.', tip: _thVoiced),
    Word('sister', 'sister', '/ˈsɪstə/', 'сестра', 'My sister eats a yellow egg.',
        'Моя сестра їсть жовте яйце.'),
    Word('brother', 'brother', '/ˈbrʌðə/', 'брат', 'My brother is a big frog.',
        'Мій брат — велика жаба.', tip: _thVoiced),
    Word('baby', 'baby', '/ˈbeɪbi/', 'немовля', 'The baby reads the news.',
        'Немовля читає новини.'),
    Word('friend', 'friend', '/frend/', 'друг', 'My friend is a happy dog.',
        'Мій друг — щасливий собака.', tip: _final),
  ]),
  WordGroup('actions', 'Дії', [
    Word('run', 'run', '/rʌn/', 'бігати', 'I run to the shop.',
        'Я біжу до крамниці.'),
    Word('eat', 'eat', '/iːt/', 'їсти', 'Cats eat fish.',
        'Коти їдять рибу.', tip: _long),
    Word('sleep', 'sleep', '/sliːp/', 'спати', 'I sleep on the table.',
        'Я сплю на столі.', tip: _long),
    Word('drink', 'drink', '/drɪŋk/', 'пити', 'Frogs drink green tea.',
        'Жаби п\'ють зелений чай.'),
    Word('sing', 'sing', '/sɪŋ/', 'співати', 'My father can sing.',
        'Мій тато вміє співати.',
        tip: 'ŋ: звук «н» задньою частиною язика, без «г» у кінці.'),
    Word('think', 'think', '/θɪŋk/', 'думати', 'I think the cat is a king.',
        'Я думаю, що кіт — король.', tip: _th),
    Word('read', 'read', '/riːd/', 'читати', 'The horse can read.',
        'Кінь уміє читати.', tip: _long),
  ]),
  WordGroup('city', 'Місто', [
    Word('car', 'car', '/kɑː/', 'машина', 'A cat drives my car.',
        'Кіт водить мою машину.', tip: _r),
    Word('bus', 'bus', '/bʌs/', 'автобус', 'The bus is full of frogs.',
        'Автобус повний жаб.'),
    Word('shop', 'shop', '/ʃɒp/', 'крамниця', 'The shop sells blue cheese.',
        'Крамниця продає синій сир.'),
    Word('street', 'street', '/striːt/', 'вулиця', 'A horse runs down the street.',
        'Кінь біжить вулицею.', tip: _long),
    Word('park', 'park', '/pɑːk/', 'парк', 'My brother sleeps in the park.',
        'Мій брат спить у парку.', tip: _r),
    Word('school', 'school', '/skuːl/', 'школа', 'The dog goes to school.',
        'Собака ходить до школи.', tip: _long),
  ]),
  WordGroup('describe', 'Опис', [
    Word('big', 'big', '/bɪɡ/', 'великий', 'A big fish eats my car.',
        'Велика риба їсть мою машину.', tip: _final),
    Word('small', 'small', '/smɔːl/', 'маленький', 'The horse is very small.',
        'Кінь дуже маленький.', tip: _long),
    Word('happy', 'happy', '/ˈhæpi/', 'щасливий', 'The happy egg sings.',
        'Щасливе яйце співає.', tip: _ae),
    Word('hot', 'hot', '/hɒt/', 'гарячий', 'The water is hot.',
        'Вода гаряча.'),
    Word('cold', 'cold', '/kəʊld/', 'холодний', 'My tea is cold.',
        'Мій чай холодний.'),
    Word('fast', 'fast', '/fɑːst/', 'швидкий', 'The baby is very fast.',
        'Немовля дуже швидке.', tip: _long),
  ]),
];
