import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/pron_score.dart';
import 'package:repeat/src/sounds.dart';

void main() {
  void same(String target, String heard) =>
      expect(scorePronunciation(target, heard).score, 100, reason: target);
  void different(String a, String b) =>
      expect(sameSound(a, b), isFalse, reason: '$a / $b');

  test('English words that sound the same are right', () {
    same('sea', 'see');
    same('The flower is red.', 'the flour is read');
    same('write', 'right');
    same('read', 'reed');
    different('ship', 'sheep');
    different('been', 'bin');
    different('bed', 'bad');
    different('sink', 'think');
    // Без звука r збігаються лише в британській вимові.
    expect(sameSound('caught', 'court'), !isUsa);
    different('caught', 'cot');
  }, skip: isEnglish ? null : 'лише англійська');

  test('German words that sound the same are right', () {
    same('mehr', 'Meer');
    same('seit', 'seid');
    same('das', 'dass');
    same('Rad', 'Rat');
    same('viel', 'fiel');
    same('Stadt', 'statt');
    different('stadt', 'staat');
    different('bett', 'beet');
    different('schon', 'schön');
    different('kirche', 'kirsche');
    different('offen', 'ofen');
    different('bitten', 'bieten');
  }, skip: isDe ? null : 'лише німецька');

  test('sound trainer pairs stay different', () {
    if (!isEnglish && !isDe) return;
    for (final c in soundContrasts) {
      for (final p in c.pairs) {
        final (a, b) = (p.a.toLowerCase(), p.b.toLowerCase());
        expect(classifyPair(a, a, b), PairHeard.target, reason: '$a/$b');
        expect(classifyPair(b, a, b), PairHeard.other, reason: '$a/$b');
      }
    }
  });
}
