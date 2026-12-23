/// Як звучить написане французьке слово (спрощено).
///
/// У французькій багато слів пишуться по-різному, а звучать однаково:
/// mère і mer, ou і où, vert і verre. Розпізнавач пише будь-яке з них, тож
/// порівнюємо не літери, а звуки. Справжні помилки лишаються помітними:
/// rue і roue, vin і vent дають різні ключі.
///
/// Позначки: S — «ш», Z — «ж», N — «нь», U — «у» (ou), Y — «ü» (u),
/// O — eu/œu, 1 — in, 2 — an, 3 — on (носові).
library;

const _irregular = {
  'est': 'e',
  'et': 'e',
  'es': 'e',
  'les': 'le',
  'des': 'de',
  'mes': 'me',
  'tes': 'te',
  'ses': 'se',
  'ces': 'se',
  'femme': 'fam',
  'six': 'sis',
  'dix': 'dis',
  'sept': 'set',
  'huit': 'Yit',
  'fils': 'fis',
  'ville': 'vil',
  'mille': 'mil',
  'bus': 'bYs',
  'ours': 'Urs',
  'mars': 'mars',
  'tennis': 'tenis',
  'mer': 'mer',
  'cher': 'Ser',
  'hier': 'ier',
  'hiver': 'iver',
  'fer': 'fer',
  'ver': 'ver',
  'super': 'sYper',
  'hamster': 'amster',
  'oignon': 'oN3',
  'monsieur': 'mOsiO',
  'gentil': 'Z2ti',
  'examen': 'egzam1',
  'mail': 'mel',
  'vingt': 'v1',
  'doigt': 'dwa',
  'doigts': 'dwa',
  'tee': 'ti',
  'shirt': 'SOrt',
  'pull': 'pYl',
  'papi': 'papi',
  'août': 'Ut',
};

final _rules = <(RegExp, String)>[
  (RegExp('œu|oeu|œ|oe(?=il)'), 'O'),
  (RegExp('^h|(?<=[^cpt])h'), ''),
  (RegExp('tion'), 'si3'),
  (RegExp('ph'), 'f'),
  (RegExp('th'), 't'),
  (RegExp('ch'), 'S'),
  (RegExp('gn'), 'N'),
  // c і g: м'які перед e, i, y. Тверде g поки G, щоб не змішати.
  (RegExp('sc(?=[eiyéèê])'), 's'),
  (RegExp('cc(?=[eiyéèê])'), 'ks'),
  (RegExp('c(?=[eiyéèê])|ç'), 's'),
  (RegExp('qu|[cq]'), 'k'),
  (RegExp('gu(?=[eiyéèê])'), 'G'),
  (RegExp('ge(?=[aou])|g(?=[eiyéèê])|j'), 'Z'),
  (RegExp('eaux?|aux?'), 'o'),
  (RegExp('oin(?![aeiouyéèê])'), 'w1'),
  (RegExp('oy(?=[aeiouéèê])'), 'waJ'),
  (RegExp('o[iîy]'), 'wa'),
  (RegExp('(euil|ueil|Oil)l?'), 'OJ'),
  (RegExp('o[uùû]'), 'U'),
  (RegExp(r'ail(l|$)'), 'aJ'),
  (RegExp(r'eil(l|$)'), 'eJ'),
  (RegExp('(?<=[Uu])ill'), 'J'),
  (RegExp('ill'), 'iJ'),
  (RegExp('ay(?=[aeiouéèê])'), 'eJ'),
  (RegExp('(?<=[ié])en(?![aeiouyéèênm])'), '1'),
  (RegExp('(ain|aim|ein|in|im|yn|ym|un|um)(?![aeiouyéèêwUOnm])'), '1'),
  (RegExp('(an|am|en|em)(?![aeiouyéèêwUOnm])'), '2'),
  (RegExp('(on|om)(?![aeiouyéèêwUOnm])'), '3'),
  (RegExp('a[iî]|ei|[éèêë]'), 'e'),
  (RegExp('e[uû]'), 'O'),
  (RegExp('(?<=[aeiouyUYO])s(?=[aeiouyUYO123])'), 'z'),
  (RegExp('[uùûü]'), 'Y'),
  (RegExp('[âà]'), 'a'),
  (RegExp('[ôö]'), 'o'),
  (RegExp('[îïyJ]'), 'i'),
  (RegExp('G'), 'g'),
  (RegExp('x'), 'ks'),
];

/// Звуковий ключ слова [word] (малі літери, без апострофів).
String frSound(String word) {
  final known = _irregular[word];
  if (known != null) return known;
  var w = word;
  // Кінець слова: -er, -ez, -é звучать однаково; німі e та приголосні.
  if (w.length > 3 && RegExp(r'(er|ez)s?$').hasMatch(w)) {
    w = w.replaceFirst(RegExp(r'(er|ez)s?$'), 'é');
  } else if (w == 'nez' || w == 'chez') {
    w = w.replaceFirst('ez', 'é');
  } else if (w.length > 2 && RegExp(r'[^éiu]es?$').hasMatch(w)) {
    w = w.replaceFirst(RegExp(r'es?$'), '');
    // rouge, place: м'яке g/c лишається м'яким і без e.
    w = w.replaceFirst(RegExp(r'g$'), 'j').replaceFirst(RegExp(r'c$'), 'ç');
    // rose, onze: одне s після голосної звучить як «з».
    w = w.replaceFirst(RegExp(r'(?<=[aeiouyéèêœûôâî])s$'), 'z');
    // banane, pomme: голосна не носова, бо «н»/«м» звучить.
    if (RegExp(r'[nm]$').hasMatch(w)) {
      final last = w[w.length - 1];
      w = '${w.replaceFirst(RegExp(r'[nm]+$'), '')}_$last';
    } else if (RegExp('(ill|eil|ail)\$').hasMatch(w)) {
      w = '${w}_';
    }
  } else {
    if (w.length > 2 && RegExp(r'[éiu]es?$').hasMatch(w)) {
      w = w.replaceFirst(RegExp(r'es?$'), '');
    }
    if (w.length > 2) w = w.replaceFirst(RegExp(r'[tdpsxz]+$'), '');
    w = w.replaceFirst(RegExp(r'nc$'), 'n'); // blanc, banc
  }
  for (final (from, to) in _rules) {
    w = w.replaceAll(from, to);
  }
  w = w.replaceAll('_', '');
  // Подвоєні приголосні звучать як одна.
  return w.replaceAllMapped(RegExp(r'(.)\1+'), (m) => m[1]!);
}

/// Слова французького тексту малими літерами. Апостроф не розділяє слово
/// («l'eau» — одне ціле), дефіс розділяє, числа цифрами стають словами:
/// розпізнавач може написати «8h» замість «huit heures».
List<String> frWords(String text) => text
    .toLowerCase()
    .replaceAll(RegExp("['’]"), '')
    .replaceAll(RegExp(r'\bt-shirt'), 'tee-shirt')
    .replaceAllMapped(
      RegExp(r'(\d+) ?h(?:eures?)?(?![a-zéè])'),
      (m) => ' ${m[1]} heures ',
    )
    .replaceAllMapped(
      RegExp(r'\d{1,4}'),
      (m) => ' ${frNumber(int.parse(m[0]!))} ',
    )
    .replaceAll(RegExp('[^a-zàâçéèêëîïôœùûü]'), ' ')
    .split(' ')
    .where((w) => w.isNotEmpty)
    .toList();

const _small = [
  'zéro', 'un', 'deux', 'trois', 'quatre', 'cinq', 'six', 'sept', 'huit', //
  'neuf', 'dix', 'onze', 'douze', 'treize', 'quatorze', 'quinze', 'seize',
  'dix-sept', 'dix-huit', 'dix-neuf',
];
const _tens = ['vingt', 'trente', 'quarante', 'cinquante', 'soixante'];

/// Число від 0 до 9999 словами, як у Франції (70 — soixante-dix).
String frNumber(int n) {
  if (n < 20) return _small[n];
  if (n < 70) {
    final tens = _tens[n ~/ 10 - 2];
    final rest = n % 10;
    if (rest == 0) return tens;
    return rest == 1 ? '$tens et un' : '$tens-${_small[rest]}';
  }
  if (n == 71) return 'soixante et onze';
  if (n < 80) return 'soixante-${_small[n - 60]}';
  if (n < 100) {
    return n == 80 ? 'quatre-vingts' : 'quatre-vingt-${_small[n - 80]}';
  }
  final (unit, name) = n < 1000 ? (100, 'cent') : (1000, 'mille');
  final head = n ~/ unit == 1 ? name : '${frNumber(n ~/ unit)} $name';
  return n % unit == 0 ? head : '$head ${frNumber(n % unit)}';
}
