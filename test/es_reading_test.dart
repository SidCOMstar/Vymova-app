import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/pron_score.dart';
import 'package:repeat/src/reading.dart';
import 'package:repeat/src/sounds.dart';

void main() {
  test('Spanish: tokenize and lookup', () {
    final t = tokenize('¿No puede venir? ¡Estáis invitados!');
    expect(t.where((x) => x.isWord).map((x) => x.text), [
      'No',
      'puede',
      'venir',
      'Estáis',
      'invitados',
    ]);
    expect(lookupWord('archivos')?.word, 'el archivo');
    expect(lookupWord('veces')?.word, 'la vez');
    expect(lookupWord('nueva')?.word, 'nuevo');
    expect(lookupWord('grabaciones')?.word, 'la grabación');
  }, skip: isEs ? null : 'лише Vymova ES');

  test('Spanish: pairs differ by sound and stress', () {
    expect(classifyPair('Perro.', 'pero', 'perro'), PairHeard.other);
    expect(classifyPair('Papá.', 'papá', 'papa'), PairHeard.target);
    expect(classifyPair('Papa.', 'papá', 'papa'), PairHeard.other);
    expect(classifyPair('Baca.', 'vaca', 'vaga'), PairHeard.target);
    expect(classifyPair('Casa.', 'caza', 'cata'), PairHeard.target);
    expect(classifyPair('', 'pero', 'perro'), PairHeard.unclear);
    expect(minPairAsset('papá'), isNot(minPairAsset('papa')));
    for (final c in soundContrasts) {
      for (final p in c.pairs) {
        expect(classifyPair(p.a, p.a, p.b), PairHeard.target, reason: p.a);
        expect(classifyPair(p.b, p.a, p.b), PairHeard.other, reason: p.b);
      }
    }
  }, skip: isEs ? null : 'лише Vymova ES');
}
