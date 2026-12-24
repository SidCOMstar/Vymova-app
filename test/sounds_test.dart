import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/pron_score.dart';
import 'package:repeat/src/sound_screen.dart';
import 'package:repeat/src/sounds.dart';

void main() {
  test('contrasts are well formed', () {
    final ids = <String>{};
    for (final c in soundContrasts) {
      expect(ids.add(c.id), isTrue, reason: c.id);
      expect(
        c.pairs.length,
        inInclusiveRange(isDe || isEs || isIt ? 4 : 5, 8),
        reason: c.id,
      );
      final words = <String>{};
      for (final p in c.pairs) {
        for (final w in [p.a, p.b]) {
          expect(
            w,
            matches(
              RegExp(
                isDe
                    ? r'^[A-Za-zäöüÄÖÜß]+$'
                    : isEs
                    ? r'^[A-Za-záéíóúñ]+$'
                    : isIt
                    ? r'^[A-Za-zàèéìòù]+$'
                    : r'^[a-z]+$',
              ),
            ),
            reason: w,
          );
          expect(words.add(w), isTrue, reason: '${c.id}: $w twice');
        }
        expect(minPairIpa[p.a.toLowerCase()], isNotNull, reason: p.a);
        expect(minPairIpa[p.b.toLowerCase()], isNotNull, reason: p.b);
        expect(p.aUk, isNotEmpty);
        expect(p.bUk, isNotEmpty);
      }
    }
  });

  test('drill uses every pair once', () {
    final c = soundContrasts.first;
    final items = buildDrill(c, Random(1));
    expect(items.length, c.pairs.length);
    for (final p in c.pairs) {
      expect(
        items.where((i) => {i.word, i.other}.containsAll([p.a, p.b])).length,
        1,
      );
    }
  }, skip: isFr ? 'у Vymova FR тренажера ще нема' : null);

  test('classifyPair', () {
    expect(classifyPair('ship', 'ship', 'sheep'), PairHeard.target);
    expect(classifyPair('SHEEP', 'ship', 'sheep'), PairHeard.other);
    expect(classifyPair('the ship', 'ship', 'sheep'), PairHeard.target);
    expect(classifyPair('ships', 'ship', 'sheep'), PairHeard.target);
    expect(classifyPair('', 'ship', 'sheep'), PairHeard.unclear);
    expect(classifyPair('hello', 'ship', 'sheep'), PairHeard.unclear);
    expect(classifyPair('vests', 'west', 'vest'), PairHeard.other);
    expect(const PairResult('ship', PairHeard.target).score, 100);
    expect(const PairResult('', PairHeard.target, withHint: true).score, 70);
    expect(const PairResult('sheep', PairHeard.other).score, 0);
    // Німецька: ß і ss звучать однаково, регістр не важливий.
    expect(classifyPair('Reißen.', 'reißen', 'reisen'), PairHeard.target);
    expect(classifyPair('reissen', 'reißen', 'reisen'), PairHeard.target);
    expect(classifyPair('Schön', 'schon', 'schön'), PairHeard.other);
  }, skip: isFr || isEs || isIt ? 'англійські й німецькі слова' : null);
}
