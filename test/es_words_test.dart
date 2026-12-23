import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/words.dart';

void main() {
  test('Spanish: whole B1 in fourteen parts', () {
    expect(partsOfLevel('B1'), List.generate(14, (i) => i + 1));
    for (final part in partsOfLevel('B1')) {
      final b1 = groupsOfLevel('B1').where((g) => g.part == part);
      expect(b1.length, 16, reason: 'B1 part $part');
      expect(b1.every((g) => g.words.length == 7), isTrue);
    }
  }, skip: isEs ? null : 'лише Vymova ES');

  test('Spanish: whole B2 in eighteen parts', () {
    expect(partsOfLevel('B2'), List.generate(18, (i) => i + 1));
    for (final part in partsOfLevel('B2')) {
      final b2 = groupsOfLevel('B2').where((g) => g.part == part);
      expect(b2.length, 16, reason: 'B2 part $part');
      expect(b2.every((g) => g.words.length == 7), isTrue);
    }
  }, skip: isEs ? null : 'лише Vymova ES');
}
