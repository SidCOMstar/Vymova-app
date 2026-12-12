import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/menu_screens.dart';
import 'package:repeat/src/words.dart';

void main() {
  final words = [for (final g in groups) ...g.words];

  test('word and group ids are unique', () {
    expect(words.map((w) => w.id).toSet().length, words.length);
    expect(groups.map((g) => g.id).toSet().length, groups.length);
  });

  test('every group has a known level and a reward', () {
    for (final g in groups) {
      expect(levels.map((l) => l.id), contains(g.level), reason: g.id);
      expect(rewards.containsKey(g.id), isTrue, reason: g.id);
    }
  });

  test('levels go in order', () {
    final order = groups.map((g) => levels.indexWhere((l) => l.id == g.level));
    expect(order.toList(), [...order]..sort());
  });

  test('words are filled in', () {
    for (final w in words) {
      expect(w.ipa, matches(RegExp(r'^/.+/$')), reason: w.id);
      final stem = w.en.length > 3 ? w.en.substring(0, 3) : w.en;
      expect(w.sentence.toLowerCase(), contains(stem), reason: w.id);
      expect(w.uk.trim(), isNotEmpty);
      expect(w.sentenceUk.trim(), isNotEmpty);
    }
  });
}
