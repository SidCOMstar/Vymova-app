import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/search.dart';
import 'package:repeat/src/words.dart';

Word _find(String en) =>
    [for (final g in groups) ...g.words].firstWhere((w) => w.en == en);

void main() {
  final dog = _find('dog');
  test('english and ukrainian', () {
    expect(wordMatches(dog, 'Dog'), isTrue);
    expect(wordMatches(dog, dog.uk.substring(0, 3)), isTrue);
    expect(wordMatches(dog, 'xyzq'), isFalse);
  });
  test('wrong keyboard layout', () {
    expect(searchVariants('вщп'), contains('dog'));
    expect(wordMatches(dog, 'вщп'), isTrue);
    expect(searchVariants('cj,frf'), contains('собака'));
  });
  test('empty query shows all', () => expect(wordMatches(dog, ' '), isTrue));
}
