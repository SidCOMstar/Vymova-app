/// Оцінка вимови за тим, що почув розпізнавач мовлення.
///
/// Розпізнавач не знає, яке слово ми чекаємо, тож якщо він почув саме його,
/// то й носій мови, найімовірніше, зрозуміє. Порівнюємо літери з допуском:
/// розпізнавач часто додає хвостики («dog» → «doggy», «fast» → «faster»).
library;

import 'de/de_sound.dart';
import 'edition.dart';
import 'es/es_sound.dart';
import 'fr/fr_sound.dart';
import 'homophones.dart';
import 'it/it_sound.dart';

enum PronVerdict { good, close, bad }

class PronResult {
  const PronResult({
    required this.heard,
    required this.score,
    this.withHint = false,
  });

  /// Розпізнавач упізнав слово лише тоді, коли йому підказали, що чекати.
  /// Звук схожий, але ще не зовсім чіткий.
  final bool withHint;

  /// Що почув розпізнавач (порожньо, якщо нічого).
  final String heard;

  /// 0–100.
  final int score;

  PronVerdict get verdict => score >= 85
      ? PronVerdict.good
      : score >= 60
      ? PronVerdict.close
      : PronVerdict.bad;
}

/// Vymova FR, ES і IT порівнюють звуки, а не літери.
const _bySound = isFr || isEs || isIt;

List<String> splitWords(String text) => isFr
    ? frWords(text)
    : isEs
    ? esWords(text)
    : isIt
    ? itWords(text)
    : _splitLatin(text);

List<String> _splitLatin(String text) => text
    .toLowerCase()
    .replaceAll('’', "'")
    // Німецька (Vymova DE): ß і ss пишуть по-різному, звучать однаково.
    .replaceAll('ß', 'ss')
    .replaceAll(RegExp(r"[^a-zäöü' ]"), ' ')
    .split(' ')
    .map((w) => w.replaceAll(RegExp(r"^'+|'+$"), ''))
    .where((w) => w.isNotEmpty)
    .toList();

/// Слово → номери груп слів, що звучать так само (англійська). Груп буває
/// дві: read читають і як red, і як reed.
final Map<String, Set<int>> _homophones = () {
  final map = <String, Set<int>>{};
  final all = [...homophones, if (!isUsa) ...britishHomophones];
  for (var i = 0; i < all.length; i++) {
    for (final w in all[i].split(' ')) {
      (map[w] ??= {}).add(i);
    }
  }
  return map;
}();

/// Чи звучать два різні слова однаково: sea і see, mehr і Meer.
bool sameSound(String a, String b) {
  if (a == b) return true;
  if (isDe) return deSound(a) == deSound(b);
  if (!isEnglish) return false;
  final other = _homophones[b];
  return other != null && (_homophones[a]?.any(other.contains) ?? false);
}

int _levenshtein(String a, String b) {
  var prev = List<int>.generate(b.length + 1, (i) => i);
  for (var i = 1; i <= a.length; i++) {
    final cur = List<int>.filled(b.length + 1, 0)..[0] = i;
    for (var j = 1; j <= b.length; j++) {
      final cost = a[i - 1] == b[j - 1] ? 0 : 1;
      cur[j] = [
        prev[j] + 1,
        cur[j - 1] + 1,
        prev[j - 1] + cost,
      ].reduce((x, y) => x < y ? x : y);
    }
    prev = cur;
  }
  return prev[b.length];
}

/// Схожість одного слова [target] з почутим словом [heard], 0–1.
double wordSimilarity(String target, String heard) {
  if (target == heard) return 1;
  if (!_bySound && sameSound(target, heard)) return 1;
  if (target.isEmpty || heard.isEmpty) return 0;
  final base =
      1 -
      _levenshtein(target, heard) /
          (target.length > heard.length ? target.length : heard.length);
  // Порівнюємо звуки, а не літери: хвостик — уже інший звук.
  if (_bySound) return base;
  // «dog» → «doggy», «fast» → «faster»: основа слова вимовлена.
  if (target.length >= 3 && heard.startsWith(target)) {
    if (_usualTail(target, heard.substring(target.length))) {
      return base > 0.85 ? base : 0.85;
    }
    // «car» → «card», «can» → «can't»: коротке слово стало іншим.
    // Не вище за «майже».
    return 0.8;
  }
  return base;
}

/// Чи [tail] — звичний хвостик, який розпізнавач додає сам. У коротких
/// словах будь-який інший хвостик означає вже інше слово.
bool _usualTail(String target, String tail) {
  if (target.length > 4) return true;
  final doubled = tail.startsWith(target[target.length - 1]);
  final t = doubled ? tail.substring(1) : tail;
  if (const {'s', 'es', "'s", 'er', 'ers', 'ing', 'ed'}.contains(t)) {
    return true;
  }
  // «doggy», «windy», але не «they» замість «the».
  if (t == 'y' || t == 'ie') return doubled || target.length == 4;
  // Hund → Hunde, Hunden.
  return isDe && target.length == 4 && const {'e', 'en', 'n'}.contains(t);
}

/// Слова або (Vymova FR, ES і IT) їхні звукові ключі: mère і mer, vaca і baca
/// звучать однаково.
List<String> _soundWords(String text) => _bySound
    ? [
        for (final w in splitWords(text))
          isEs
              ? esSound(w)
              : isIt
              ? itSound(w)
              : frSound(w),
      ].where((k) => k.isNotEmpty).toList()
    : splitWords(text);

/// Оцінка: наскільки почуте [heard] схоже на очікуване [target].
PronResult scorePronunciation(String target, String heard) {
  final t = _soundWords(target);
  final h = _soundWords(heard);
  if (t.isEmpty) return PronResult(heard: heard, score: 0);
  if (h.isEmpty) return const PronResult(heard: '', score: 0);
  // Ті самі звуки, лише інакше поділені на слова: «loiseau», «la mère».
  if (_bySound && t.join() == h.join()) {
    return PronResult(heard: heard.trim(), score: 100);
  }
  // Кандидати: кожне почуте слово і пари сусідніх, склеєні
  // («window» → «wind over»).
  final candidates = <String>[
    ...h,
    for (var i = 0; i + 1 < h.length; i++) '${h[i]}${h[i + 1]}',
  ];
  var total = 0.0;
  var missed = false;
  for (final tw in t) {
    var best = 0.0;
    for (final c in candidates) {
      final s = wordSimilarity(tw, c);
      if (s > best) best = s;
    }
    total += best;
    if (best < 0.6) missed = true;
  }
  var score = (total / t.length * 100).round();
  // У реченні хоч одне слово не почуто: не вище за «майже».
  if (missed && score > 84) score = 84;
  return PronResult(heard: heard.trim(), score: score);
}

/// Підказка для моделі Kroko: кожен з [texts] малими літерами і з великої
/// (модель сама пише речення з великої літери). null, якщо не вдалося.
String? toHotwords(List<String> texts, Set<String> tokens) {
  final out = <String>{};
  for (final text in texts) {
    final words = splitWords(text);
    if (words.isEmpty) return null;
    final first = words.first;
    final variants = [
      words,
      ['${first[0].toUpperCase()}${first.substring(1)}', ...words.skip(1)],
    ];
    var found = false;
    for (final v in variants) {
      final t = _toTokens(v, tokens);
      if (t == null) continue;
      found = true;
      // У реченні сильна підказка ховає помилки в окремих словах.
      out.add(words.length > 1 ? '$t :1.5' : t);
    }
    if (!found) return null;
  }
  return out.isEmpty ? null : out.join('/');
}

/// Розбиває [words] на токени моделі (BPE, «▁» на початку слова) жадібним
/// пошуком найдовшого токена. null, якщо якесь слово не вдалося розбити.
String? _toTokens(List<String> words, Set<String> tokens) {
  final out = <String>[];
  for (final w in words) {
    final word = '▁${w == 'i' ? 'I' : w}';
    var i = 0;
    while (i < word.length) {
      var j = word.length;
      while (j > i && !tokens.contains(word.substring(i, j))) {
        j--;
      }
      if (j == i) return null;
      out.add(word.substring(i, j));
      i = j;
    }
  }
  return out.join(' ');
}

/// Найкраще з двох проходів: без підказки і з підказкою очікуваного тексту.
/// Якщо слово впізнано лише з підказкою, оцінка не вища за «майже».
PronResult combineResults(PronResult plain, PronResult? hinted) {
  if (hinted == null || hinted.score <= plain.score) return plain;
  final capped = hinted.score > 84 ? 84 : hinted.score;
  if (capped <= plain.score) return plain;
  return PronResult(heard: plain.heard, score: capped, withHint: true);
}

/// Що почув розпізнавач у тренажері звуків.
enum PairHeard { target, other, unclear }

/// Чи почуто в [heard] слово [target], чи його пару [other].
/// Точний збіг важить найбільше; інакше переможець має бути
/// схожим (≥ 0,75) і помітно ближчим за суперника.
PairHeard classifyPair(String heard, String target, String other) {
  // У Vymova ES порівнюємо звуки з наголосом: vaca = «baca», але papa ≠ papá.
  // У Vymova IT важить ще й подвоєння: pala ≠ palla.
  final h = isEs
      ? splitWords(heard).map(esPairSound).toList()
      : isIt
      ? itWords(heard).map(itPairSound).toList()
      : splitWords(heard);
  final t = isEs
      ? esPairSound(target)
      : isIt
      ? itPairSound(target)
      : target.toLowerCase().replaceAll('ß', 'ss');
  final o = isEs
      ? esPairSound(other)
      : isIt
      ? itPairSound(other)
      : other.toLowerCase().replaceAll('ß', 'ss');
  if (h.contains(t)) return PairHeard.target;
  if (h.contains(o)) return PairHeard.other;
  if (!_bySound && !sameSound(t, o)) {
    if (h.any((w) => sameSound(t, w))) return PairHeard.target;
    if (h.any((w) => sameSound(o, w))) return PairHeard.other;
  }
  var st = 0.0;
  var so = 0.0;
  for (final w in h) {
    final a = wordSimilarity(t, w);
    final b = wordSimilarity(o, w);
    if (a > st) st = a;
    if (b > so) so = b;
  }
  if (st >= 0.75 && st - so >= 0.1) return PairHeard.target;
  if (so >= 0.75 && so - st >= 0.1) return PairHeard.other;
  return PairHeard.unclear;
}

/// Результат вимови слова з пари.
class PairResult {
  const PairResult(this.heard, this.verdict, {this.withHint = false});

  /// Що почув розпізнавач без підказки.
  final String heard;
  final PairHeard verdict;

  /// Розпізнавач обирав лише між двома словами пари (без підказки
  /// не почув жодного з них). Такий результат менш певний.
  final bool withHint;

  int get score => switch (verdict) {
    PairHeard.target => withHint ? 70 : 100,
    _ => 0,
  };
}
