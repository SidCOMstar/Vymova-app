import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/it/it_sound.dart';
import 'package:repeat/src/pron_score.dart';
import 'package:repeat/src/reading.dart';
import 'package:repeat/src/sounds.dart';

void main() {
  test('Italian: tokenize and lookup', () {
    final t = tokenize("C'è un po' di rumore. È già così!");
    expect(t.where((x) => x.isWord).map((x) => x.text), [
      "C'è",
      'un',
      'po',
      'di',
      'rumore',
      'È',
      'già',
      'così',
    ]);
    expect(lookupWord("l'acqua")?.word, "l'acqua");
    expect(lookupWord("nell'app")?.word, "l'app");
    expect(lookupWord('minuti')?.word, 'il minuto');
    expect(lookupWord('lettere')?.word, 'la lettera');
    expect(lookupWord('nuova')?.word, 'nuovo');
    expect(lookupWord('È')?.uk, contains('є'));
  }, skip: isIt ? null : 'лише Vymova IT');

  test('Italian: pairs differ by length, sound and stress', () {
    expect(itPairSound('palla'), isNot(itPairSound('pala')));
    expect(itPairSound('faccia'), isNot(itPairSound('fascia')));
    // Звичайна перевірка слів подвоєнь і далі не вимагає.
    expect(itSound('palla'), itSound('pala'));
    expect(itSound('faccia'), itSound('facia'));
    expect(classifyPair('Palla.', 'pala', 'palla'), PairHeard.other);
    expect(classifyPair('Papà.', 'papà', 'papa'), PairHeard.target);
    expect(classifyPair('Papa.', 'papà', 'papa'), PairHeard.other);
    expect(classifyPair('чена', 'cena', 'scena'), PairHeard.target);
    expect(classifyPair('', 'pala', 'palla'), PairHeard.unclear);
    expect(minPairAsset('papà'), isNot(minPairAsset('papa')));
    for (final c in soundContrasts) {
      for (final p in c.pairs) {
        expect(classifyPair(p.a, p.a, p.b), PairHeard.target, reason: p.a);
        expect(classifyPair(p.b, p.a, p.b), PairHeard.other, reason: p.b);
      }
    }
  }, skip: isIt ? null : 'лише Vymova IT');
}
