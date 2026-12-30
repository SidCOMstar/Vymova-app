import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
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

  test('parts go in order inside a level', () {
    for (final l in levels) {
      final parts = groupsOfLevel(l.id).map((g) => g.part).toList();
      expect(parts, [...parts]..sort(), reason: l.id);
      expect(partsOfLevel(l.id).first, 1, reason: l.id);
    }
    expect(partsOfLevel('A1'), [1, 2, 3, 4, 5]);
    for (final part in [2, 3, 4, 5]) {
      final a1 = groupsOfLevel('A1').where((g) => g.part == part);
      // Числа 2, Числа 3 і порядкові злито в одну тему на початку A1.
      expect(a1.length, part == 4 ? 16 : 15, reason: 'A1 part $part');
      expect(a1.every((g) => g.words.length == 7), isTrue);
    }
    expect(partsOfLevel('A2'), [1, 2, 3, 4, 5, 6, 7, 8]);
    for (final part in [2, 3, 4, 5, 6, 7, 8]) {
      final a2 = groupsOfLevel('A2').where((g) => g.part == part);
      expect(a2.length, 16, reason: 'A2 part $part');
      expect(a2.every((g) => g.words.length == 7), isTrue);
    }
    expect(partsOfLevel('B1'), [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]);
    for (final part in [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]) {
      final b1 = groupsOfLevel('B1').where((g) => g.part == part);
      expect(b1.length, 16, reason: 'B1 part $part');
      expect(b1.every((g) => g.words.length == 7), isTrue);
    }
    expect(partsOfLevel('B2'), [for (var i = 1; i <= 18; i++) i]);
    for (final part in [for (var i = 2; i <= 18; i++) i]) {
      final b2 = groupsOfLevel('B2').where((g) => g.part == part);
      expect(b2.length, 16, reason: 'B2 part $part');
      expect(b2.every((g) => g.words.length == 7), isTrue);
    }
  }, skip: !isEnglish ? 'лише англійські видання' : null);

  test('French: whole A1 in five parts, A2 in eight, B1 in fourteen, B2 in 18', () {
    expect(partsOfLevel('A1'), [1, 2, 3, 4, 5]);
    expect(partsOfLevel('A2'), [1, 2, 3, 4, 5, 6, 7, 8]);
    expect(groupsOfLevel('0').length, 8);
    expect(groupsOfLevel('A2').length, 128);
    expect(groupsOfLevel('A2').every((g) => g.words.length == 7), isTrue);
    expect(partsOfLevel('B1'), [for (var i = 1; i <= 14; i++) i]);
    for (var part = 1; part <= 14; part++) {
      final b1 = groupsOfLevel('B1').where((g) => g.part == part);
      expect(b1.length, 16, reason: 'B1 part $part');
      expect(b1.every((g) => g.words.length == 7), isTrue);
    }
    expect(partsOfLevel('B2'), [for (var i = 1; i <= 18; i++) i]);
    for (var part = 1; part <= 18; part++) {
      final b2 = groupsOfLevel('B2').where((g) => g.part == part);
      expect(b2.length, 16, reason: 'B2 part $part');
      expect(b2.every((g) => g.words.length == 7), isTrue);
    }
    expect(words.length, greaterThan(5000));
    for (final w in words) {
      // l' і les не показують рід, тож він має бути вказаний.
      if (w.en.startsWith("l'") && w.id != 'eleve') {
        expect(w.gender, isNotNull, reason: w.id);
      }
    }
  }, skip: isFr ? null : 'лише Vymova FR');

  test('Spanish: whole A1 in five parts', () {
    expect(partsOfLevel('A1'), [1, 2, 3, 4, 5]);
    expect(groupsOfLevel('0').length, 8);
    expect(words.length, greaterThan(600));
    for (final w in words) {
      if (RegExp('^(el|la|los|las) ').hasMatch(w.en)) {
        expect(w.gender, isNotNull, reason: w.id);
      }
    }
    // el перед наголошеним a — це жіночий рід.
    for (final id in ['agua', 'hambre', 'aula', 'agua_mineral']) {
      expect(words.firstWhere((w) => w.id == id).gender, 'f', reason: id);
    }
  }, skip: isEs ? null : 'лише Vymova ES');

  test('Spanish: whole A2 in eight parts', () {
    expect(partsOfLevel('A2'), [1, 2, 3, 4, 5, 6, 7, 8]);
    for (var part = 1; part <= 8; part++) {
      final a2 = groupsOfLevel('A2').where((g) => g.part == part);
      expect(a2.length, 16, reason: 'A2 part $part');
      expect(a2.every((g) => g.words.length == 7), isTrue);
    }
    for (final id in ['aguila', 'ala']) {
      expect(words.firstWhere((w) => w.id == id).gender, 'f', reason: id);
    }
  }, skip: isEs ? null : 'лише Vymova ES');

  test('Italian: whole A1 in five parts', () {
    expect(partsOfLevel('A1'), [1, 2, 3, 4, 5]);
    expect(groupsOfLevel('0').length, 8);
    expect(words.length, greaterThan(600));
    for (final w in words) {
      // l' не показує рід, тож він має бути вказаний.
      if (w.en.startsWith("l'")) {
        expect(w.gender, isNotNull, reason: w.id);
      }
    }
  }, skip: isIt ? null : 'лише Vymova IT');

  test('words are filled in', () {
    for (final w in words) {
      expect(w.ipa, matches(RegExp(r'^/.+/$')), reason: w.id);
      // У німецькій артикль не обов'язково стоїть у реченні: die Katze →
      // «Meine Katze…».
      final en = w.en.toLowerCase().replaceFirst(
        RegExp(
          "^(der |die |das |le |la |les |l'|il |lo |i |gli |un |se |s'(?!il)|el |los |las )",
        ),
        '',
      );
      final stem = en.length > 3 ? en.substring(0, 3) : en;
      expect(w.sentence.toLowerCase(), contains(stem), reason: w.id);
      expect(w.uk.trim(), isNotEmpty);
      expect(w.sentenceUk.trim(), isNotEmpty);
    }
  });

  test('sentence and its translation are not mixed up', () {
    final cyrillic = RegExp('[а-яіїєґ]', caseSensitive: false);
    for (final w in words) {
      expect(w.sentence, isNot(contains(cyrillic)), reason: w.id);
      expect(w.sentenceUk, contains(cyrillic), reason: w.id);
    }
  });
}
