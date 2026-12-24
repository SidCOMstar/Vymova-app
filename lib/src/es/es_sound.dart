/// Звукові ключі іспанських слів (Vymova ES) для перевірки вимови.
///
/// Розпізнавач пише слово літерами, а b і v, ll і y та німе h на слух не
/// відрізнити: vaca і «baca» — той самий звук. Тому порівнюємо звуки.
/// z і s тут теж однакові: розпізнавач плутає їх навіть у носіїв мови
/// (caza → «casa»), тож не каратимемо за те, чого він не чує надійно.
library;

const _accents = {'á': 'a', 'é': 'e', 'í': 'i', 'ó': 'o', 'ú': 'u'};

final _rules = <(RegExp, String)>[
  // «Scáner», «Clackson»: так розпізнавач пише escáner і claxon.
  (RegExp('^s(?=[ckpt])'), 'es'),
  (RegExp('ck'), 'k'),
  (RegExp('ch'), 'C'),
  (RegExp('h'), ''),
  (RegExp('ll'), 'y'),
  (RegExp('qu(?=[ei])'), 'k'),
  (RegExp('gu(?=[ei])'), 'G'),
  (RegExp('g(?=[ei])'), 'j'),
  (RegExp('c(?=[ei])'), 's'),
  (RegExp('ü'), 'u'),
  (RegExp('[cq]'), 'k'),
  (RegExp('z'), 's'),
  (RegExp('x'), 'ks'),
  (RegExp('v'), 'b'),
  (RegExp(r'y$'), 'i'),
];

/// Ключ одного слова: як воно звучить. rr лишається довгим: pero ≠ perro.
String esSound(String word) {
  var w = word;
  _accents.forEach((from, to) => w = w.replaceAll(from, to));
  for (final (from, to) in _rules) {
    w = w.replaceAll(from, to);
  }
  return w.replaceAll('G', 'g').replaceAll('ss', 's').replaceAll('nn', 'n');
}

/// Ключ слова для тренажера звуків: як [esSound], але видно й наголос на
/// останньому складі: hablo ≠ habló.
String esPairSound(String word) {
  final w = word.toLowerCase();
  final last = RegExp(r'[áéíóú][ns]?$').hasMatch(w);
  return esSound(w) + (last ? "'" : '');
}

/// Скорочення, якими розпізнавач записує цілі слова: сказано «profesor»,
/// а написано «Prof.».
const _short = {
  'prof': 'profesor',
  'profra': 'profesora',
  'dr': 'doctor',
  'dra': 'doctora',
  'sr': 'señor',
  'sra': 'señora',
  'ud': 'usted',
  'uds': 'ustedes',
  'km': 'kilómetro',
  'arq': 'arquitecto',
  'router': 'rúter',
  'ticket': 'tique',
  'confidential': 'confidencial',
};

/// Те саме, але скорочення видно лише з сусідніх слів: «El No.» — це
/// el número, «La doctor guería» — la droguería.
final _shortPhrases = <(RegExp, String)>[
  (RegExp(r'\bel no\.'), 'el número '),
  (RegExp(r'\bdoctor guer'), 'droguer'),
];

/// Слова іспанського тексту малими літерами; числа цифрами стають словами:
/// розпізнавач може написати «8» замість «ocho».
List<String> esWords(String text) => _shortPhrases
    .fold(text.toLowerCase(), (t, p) => t.replaceAll(p.$1, p.$2))
    .replaceAllMapped(
      RegExp(r'\d{1,4}'),
      (m) => ' ${esNumber(int.parse(m[0]!))} ',
    )
    .replaceAll(RegExp('[^a-záéíóúüñ]'), ' ')
    .split(' ')
    .where((w) => w.isNotEmpty)
    .map((w) => _short[w] ?? w)
    .toList();

const _small = [
  'cero', 'uno', 'dos', 'tres', 'cuatro', 'cinco', 'seis', 'siete', 'ocho', //
  'nueve', 'diez', 'once', 'doce', 'trece', 'catorce', 'quince', 'dieciséis',
  'diecisiete', 'dieciocho', 'diecinueve', 'veinte', 'veintiuno',
  'veintidós', 'veintitrés', 'veinticuatro', 'veinticinco', 'veintiséis',
  'veintisiete', 'veintiocho', 'veintinueve',
];
const _tens = [
  'treinta', 'cuarenta', 'cincuenta', 'sesenta', 'setenta', 'ochenta', //
  'noventa',
];
const _hundreds = [
  'ciento', 'doscientos', 'trescientos', 'cuatrocientos', 'quinientos', //
  'seiscientos', 'setecientos', 'ochocientos', 'novecientos',
];

/// Число від 0 до 9999 словами.
String esNumber(int n) {
  if (n < 30) return _small[n];
  if (n < 100) {
    final tens = _tens[n ~/ 10 - 3];
    return n % 10 == 0 ? tens : '$tens y ${_small[n % 10]}';
  }
  if (n == 100) return 'cien';
  final (unit, head) = n < 1000
      ? (100, _hundreds[n ~/ 100 - 1])
      : (1000, n < 2000 ? 'mil' : '${esNumber(n ~/ 1000)} mil');
  return n % unit == 0 ? head : '$head ${esNumber(n % unit)}';
}
