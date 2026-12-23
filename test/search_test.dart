import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/search.dart';
import 'package:repeat/src/words.dart';

Word _find(String en) =>
    [for (final g in groups) ...g.words].firstWhere((w) => w.en == en);

void main() {
  if (isDe) {
    test('німецька: слово з артиклем і без, умлаути', () {
      final katze = _find('die Katze');
      expect(wordMatches(katze, 'Katze'), isTrue);
      expect(wordMatches(katze, 'кішк'), isTrue);
      expect(wordMatches(_find('schön'), 'schön'), isTrue);
    });
    return;
  }
  if (isFr) {
    test('французька: слово з артиклем і без, значки необов\'язкові', () {
      final ecole = _find("l'école");
      expect(wordMatches(ecole, 'école'), isTrue);
      expect(wordMatches(ecole, 'ecole'), isTrue);
      expect(wordMatches(ecole, 'школ'), isTrue);
      expect(wordMatches(ecole, 'xyzq'), isFalse);
    });
    return;
  }
  if (isEs) {
    test('іспанська: слово з артиклем і без, значки необов\'язкові', () {
      final bird = _find('el pájaro');
      expect(wordMatches(bird, 'pájaro'), isTrue);
      expect(wordMatches(bird, 'pajaro'), isTrue);
      expect(wordMatches(bird, 'птах'), isTrue);
      expect(wordMatches(bird, 'xyzq'), isFalse);
      expect(wordMatches(_find('el niño'), 'nino'), isTrue);
    });
    return;
  }
  if (isIt) {
    test('італійська: слово з артиклем і без, значки необов\'язкові', () {
      final citta = _find('la città');
      expect(wordMatches(citta, 'città'), isTrue);
      expect(wordMatches(citta, 'citta'), isTrue);
      expect(wordMatches(citta, 'міст'), isTrue);
      expect(wordMatches(citta, 'xyzq'), isFalse);
    });
    return;
  }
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
