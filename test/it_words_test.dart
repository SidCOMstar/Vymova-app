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
}
