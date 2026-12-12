/// Оцінка вимови за тим, що почув розпізнавач мовлення.
///
/// Розпізнавач не знає, яке слово ми чекаємо, тож якщо він почув саме його,
/// то й носій мови, найімовірніше, зрозуміє. Порівнюємо літери з допуском:
/// розпізнавач часто додає хвостики («dog» → «doggy», «fast» → «faster»).
library;

enum PronVerdict { good, close, bad }

class PronResult {
  const PronResult({required this.heard, required this.score});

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

List<String> splitWords(String text) => text
    .toLowerCase()
    .replaceAll('’', "'")
    .replaceAll(RegExp(r"[^a-z' ]"), ' ')
    .split(' ')
    .map((w) => w.replaceAll(RegExp(r"^'+|'+$"), ''))
    .where((w) => w.isNotEmpty)
    .toList();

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
  if (target.isEmpty || heard.isEmpty) return 0;
  final base =
      1 -
      _levenshtein(target, heard) /
          (target.length > heard.length ? target.length : heard.length);
  // «dog» → «doggy», «fast» → «faster»: основа слова вимовлена.
  if (target.length >= 3 && heard.startsWith(target)) {
    return base > 0.85 ? base : 0.85;
  }
  return base;
}

/// Оцінка: наскільки почуте [heard] схоже на очікуване [target].
PronResult scorePronunciation(String target, String heard) {
  final t = splitWords(target);
  final h = splitWords(heard);
  if (t.isEmpty) return PronResult(heard: heard, score: 0);
  if (h.isEmpty) return const PronResult(heard: '', score: 0);
  // Кандидати: кожне почуте слово і пари сусідніх, склеєні
  // («window» → «wind over»).
  final candidates = <String>[
    ...h,
    for (var i = 0; i + 1 < h.length; i++) '${h[i]}${h[i + 1]}',
  ];
  var total = 0.0;
  for (final tw in t) {
    var best = 0.0;
    for (final c in candidates) {
      final s = wordSimilarity(tw, c);
      if (s > best) best = s;
    }
    total += best;
  }
  return PronResult(
    heard: heard.trim(),
    score: (total / t.length * 100).round(),
  );
}
