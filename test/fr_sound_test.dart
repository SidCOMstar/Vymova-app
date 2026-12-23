import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/fr/fr_sound.dart';
import 'package:repeat/src/pron_score.dart';

String _key(String s) => frWords(s).map(frSound).join();

void main() {
  test('однакові на слух слова мають однаковий ключ', () {
    for (final (a, b) in [
      ('mère', 'mer'),
      ('vert', 'verre'),
      ('ou', 'où'),
      ('pain', 'pin'),
      ('temps', 'tant'),
      ('parler', 'parlé'),
      ('cours', 'cour'),
      ('fatigué', 'fatiguée'),
      ('eau', 'haut'),
      ('travail', 'travaille'),
      ('garçon', 'garson'),
      ('vin', 'vingt'),
      ("l'oiseau", 'loiseau'),
      ('huit heures', '8h'),
      ('soixante-dix', '70'),
      ('deux cents', '200'),
    ]) {
      expect(_key(a), _key(b), reason: '$a = $b');
    }
  });

  test('різні звуки лишаються різними', () {
    for (final (a, b) in [
      ('rue', 'roue'),
      ('vin', 'vent'),
      ('bon', 'banc'),
      ('poisson', 'poison'),
      ('jeu', 'joue'),
      ('deux', 'doux'),
      ('chat', 'chaud'),
      ('banane', 'banan'),
      ('blanc', 'blanche'),
      ('bon', 'bonne'),
      ('cent', 'son'),
    ]) {
      expect(_key(a), isNot(_key(b)), reason: '$a ≠ $b');
    }
  });

  test('числа словами', () {
    expect(frNumber(21), 'vingt et un');
    expect(frNumber(71), 'soixante et onze');
    expect(frNumber(80), 'quatre-vingts');
    expect(frNumber(99), 'quatre-vingt-dix-neuf');
    expect(frNumber(1000), 'mille');
    expect(frNumber(2026), 'deux mille vingt-six');
  });

  test('оцінка у Vymova FR порівнює звуки', () {
    expect(scorePronunciation('la mère', 'La mer.').score, 100);
    expect(scorePronunciation("l'oiseau", 'loiseau').score, 100);
    expect(scorePronunciation('la rue', 'la roue').score, lessThan(85));
    expect(scorePronunciation('le chat', 'bonjour').verdict, PronVerdict.bad);
    expect(scorePronunciation('merci', '').score, 0);
  }, skip: isFr ? null : 'лише Vymova FR');
}
