import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/words.dart';

void main() {
  test('Italian: whole A2 in eight parts', () {
    expect(partsOfLevel('A2'), [1, 2, 3, 4, 5, 6, 7, 8]);
    for (final part in partsOfLevel('A2')) {
      final a2 = groupsOfLevel('A2').where((g) => g.part == part);
      expect(a2.length, 16, reason: 'A2 part $part');
      expect(a2.every((g) => g.words.length == 7), isTrue);
    }
  }, skip: isIt ? null : 'лише Vymova IT');

  test('Italian: whole B1 in fourteen parts', () {
    expect(partsOfLevel('B1'), [for (var i = 1; i <= 14; i++) i]);
    for (final part in partsOfLevel('B1')) {
      final b1 = groupsOfLevel('B1').where((g) => g.part == part);
      expect(b1.length, 16, reason: 'B1 part $part');
      expect(b1.every((g) => g.words.length == 7), isTrue);
    }
  }, skip: isIt ? null : 'лише Vymova IT');

  test('Italian: whole B2 in eighteen parts', () {
    expect(partsOfLevel('B2'), [for (var i = 1; i <= 18; i++) i]);
    for (final part in partsOfLevel('B2')) {
      final b2 = groupsOfLevel('B2').where((g) => g.part == part);
      expect(b2.length, 16, reason: 'B2 part $part');
      expect(b2.every((g) => g.words.length == 7), isTrue);
    }
  }, skip: isIt ? null : 'лише Vymova IT');
}
