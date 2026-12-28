/// Як звучить написане німецьке слово (спрощено).
///
/// Розпізнавач пише одне зі слів, що звучать однаково: mehr і Meer, seit і
/// seid, das і dass. Тож порівнюємо ще й звуки. Подвоєні приголосні лишаємо:
/// Stadt і Staat, Bett і Beet дають різні ключі.
library;

const _irregular = {'dass': 'das', 'isst': 'ist', 'man': 'mann'};

final _rules = <(RegExp, String)>[
  (RegExp('ß'), 'ss'),
  (RegExp('äu'), 'eu'),
  (RegExp('ai|ay|ey'), 'ei'),
  (RegExp('ph'), 'f'),
  (RegExp('th'), 't'),
  (RegExp('dt'), 'tt'),
  (RegExp('tz'), 'z'),
  // Довгий голосний: ie, h після голосного, подвоєння.
  (RegExp('ieh|ie|ih'), 'I'),
  (RegExp('(?<=[aeouäöü])h(?![aeiouäöü])'), ''),
  (RegExp('aa'), 'a'),
  (RegExp('ee'), 'e'),
  (RegExp('oo'), 'o'),
  // v на початку слова — «ф».
  (RegExp('^v'), 'f'),
  // Наприкінці слова дзвінкі глухнуть: Rad = Rat.
  (RegExp(r'ig$'), 'ich'),
  (RegExp(r'b$'), 'p'),
  (RegExp(r'd$'), 't'),
  (RegExp(r'g$'), 'k'),
];

/// Звуковий ключ слова (малі літери).
String deSound(String word) {
  final known = _irregular[word];
  if (known != null) return known;
  var s = word;
  for (final (from, to) in _rules) {
    s = s.replaceAll(from, to);
  }
  return s;
}
