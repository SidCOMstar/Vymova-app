/// Як звучить написане італійське слово (спрощено).
///
/// Розпізнавач Vymova IT багатомовний: слово з акцентом він може записати
/// кирилицею («чинкве») або по-англійськи («say»). Тому порівнюємо не
/// літери, а звуки: обидва записи дають той самий ключ, що й «cinque», «sei».
///
/// Подвоєні приголосні в ключі одинарні: розпізнавач часто їх губить
/// (l'uccello → «lucello»). Довжину користувач порівнює на слух.
///
/// Позначки: C — «ч», J — «дж», S — «ш», z — «ц» і «дз».
library;

const _irregular = {
  'say': 'sei',
  'mail': 'meil',
  'email': 'imeil',
  'password': 'pasuord',
  'puzzle': 'pazl',
  'пазл': 'pazl',
  'ho': 'o',
  'ha': 'a',
  'hai': 'ai',
  'hanno': 'ano',
};

const _cyrillic = {
  'а': 'a', 'б': 'b', 'в': 'v', 'г': 'g', 'ґ': 'g', 'д': 'd', 'е': 'e', //
  'є': 'e', 'э': 'e', 'ж': 'J', 'з': 's', 'и': 'i', 'і': 'i', 'ї': 'i',
  'й': 'i', 'ы': 'i', 'к': 'k', 'л': 'l', 'м': 'm', 'н': 'n', 'о': 'o',
  'ё': 'io', 'п': 'p', 'р': 'r', 'с': 's', 'т': 't', 'у': 'u', 'ў': 'u',
  'ф': 'f', 'х': 'k', 'ц': 'z', 'ч': 'C', 'ш': 'S', 'щ': 'S', 'ь': '',
  'ъ': '', 'ю': 'iu', 'я': 'ia',
};

final _rules = <(RegExp, String)>[
  (RegExp('[àáâ]'), 'a'),
  (RegExp('[èéêë]'), 'e'),
  (RegExp('[ìíî]'), 'i'),
  (RegExp('[òóô]'), 'o'),
  (RegExp('[ùúû]'), 'u'),
  (RegExp('sci(?=[aou])|sc(?=[ei])|sh'), 'S'),
  (RegExp('c?ci(?=[aou])|c?c(?=[ei])'), 'C'),
  (RegExp('g?gi(?=[aou])|g?g(?=[ei])'), 'J'),
  (RegExp('gli(?=[aeou])'), 'li'),
  (RegExp(r'gli$'), 'li'),
  (RegExp('gn(?=i)'), 'n'),
  (RegExp('gn'), 'ni'),
  (RegExp('ch|ck|[cq]'), 'k'),
  // qu: «чинкве» чи «чинкуе» — те саме, що й cinque.
  (RegExp('k+u(?=[aeio])'), 'kv'),
  (RegExp('x'), 'ks'),
  (RegExp('j|y'), 'i'),
  (RegExp('w'), 'u'),
  (RegExp('h'), ''),
];

/// Довгі «чч» і «ддж»: у звичайному ключі вони зливаються з короткими.
final _longRules = <(RegExp, String)>[
  (RegExp('cci(?=[aou])|cc(?=[ei])'), 'CC'),
  (RegExp('ggi(?=[aou])|gg(?=[ei])'), 'JJ'),
];

/// Звуковий ключ слова [word] (малі літери, без апострофів).
String itSound(String word) =>
    _soundKey(word).replaceAllMapped(RegExp(r'(.)\1+'), (m) => m[1]!);

/// Ключ для тренажера звуків: тут важать подвоєння (pala ≠ palla) і наголос
/// на останньому складі (papa ≠ papà), яких [itSound] навмисно не бачить.
String itPairSound(String word) {
  final w = word.toLowerCase();
  final stressed = RegExp(r'[àèéìòù]$').hasMatch(w);
  return _soundKey(w, long: true) + (stressed ? "'" : '');
}

String _soundKey(String word, {bool long = false}) {
  final known = _irregular[word];
  if (known != null) return known;
  var w = word.replaceAll('дз', 'z').replaceAll('дж', 'J');
  w = w.split('').map((c) => _cyrillic[c] ?? c).join();
  for (final (from, to) in [if (long) ..._longRules, ..._rules]) {
    w = w.replaceAll(from, to);
  }
  return w;
}

/// Слова італійського тексту малими літерами. Апостроф не розділяє слово
/// («l'acqua» — одне ціле), числа цифрами стають словами.
List<String> itWords(String text) => text
    .toLowerCase()
    .replaceAll(RegExp("['’]"), '')
    .replaceAllMapped(
      RegExp(r'\d{1,4}'),
      (m) => ' ${itNumber(int.parse(m[0]!))} ',
    )
    .replaceAll(RegExp('[^a-zàáâèéêëìíîòóôùúûа-яёєіїґў]'), ' ')
    .split(' ')
    .where((w) => w.isNotEmpty)
    .toList();

const _small = [
  'zero', 'uno', 'due', 'tre', 'quattro', 'cinque', 'sei', 'sette', //
  'otto', 'nove', 'dieci', 'undici', 'dodici', 'tredici', 'quattordici',
  'quindici', 'sedici', 'diciassette', 'diciotto', 'diciannove',
];
const _tens = [
  'venti', 'trenta', 'quaranta', 'cinquanta', 'sessanta', 'settanta', //
  'ottanta', 'novanta',
];

/// Число від 0 до 9999 словами: 21 — ventuno, 2026 — duemilaventisei.
String itNumber(int n) {
  if (n < 20) return _small[n];
  if (n < 100) {
    final tens = _tens[n ~/ 10 - 2];
    final rest = n % 10;
    if (rest == 0) return tens;
    // ventuno, ventotto: остання голосна десятків випадає.
    final head = rest == 1 || rest == 8
        ? tens.substring(0, tens.length - 1)
        : tens;
    return '$head${_small[rest]}';
  }
  if (n < 1000) {
    final head = n ~/ 100 == 1 ? 'cento' : '${_small[n ~/ 100]}cento';
    return n % 100 == 0 ? head : '$head${itNumber(n % 100)}';
  }
  final head = n ~/ 1000 == 1 ? 'mille' : '${_small[n ~/ 1000]}mila';
  return n % 1000 == 0 ? head : '$head${itNumber(n % 1000)}';
}
