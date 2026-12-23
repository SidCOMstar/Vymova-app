import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/it/it_sound.dart';
import 'package:repeat/src/pron_score.dart';

String _key(String s) => itWords(s).map(itSound).join();

void main() {
  test('однакові на слух слова мають однаковий ключ', () {
    for (final (a, b) in [
      ("l'uccello", 'Lucello.'),
      ('lo gnocco', 'Lognocco'),
      ('buongiorno', 'Buon giorno.'),
      ('cinque', 'Чинкве'),
      ('sei', 'Сей.'),
      ('sei', 'say'),
      ('rosso', 'Россо.'),
      ('verde', 'верде'),
      ('buongiorno', 'Буонжорно'),
      ('la casa', 'Ла каза.'),
      ('azzurro', 'Адзурро.'),
      ('la famiglia', 'la familia'),
      ('ventuno', '21'),
      ('alle otto', 'alle 8'),
    ]) {
      expect(_key(a), _key(b), reason: '$a = $b');
    }
  });

  test('різні звуки лишаються різними', () {
    for (final (a, b) in [
      ('ciao', 'cao'),
      ('chi', 'ci'),
      ('gatto', 'giatto'),
      ('pesce', 'pesche'),
      ('casa', 'cosa'),
      ('pizza', 'pisa'),
      ('la mano', 'la meno'),
      ('figlio', 'filo'),
      ('bagno', 'bano'),
    ]) {
      expect(_key(a), isNot(_key(b)), reason: '$a ≠ $b');
    }
  });

  test('числа словами', () {
    expect(itNumber(21), 'ventuno');
    expect(itNumber(38), 'trentotto');
    expect(itNumber(70), 'settanta');
    expect(itNumber(200), 'duecento');
    expect(itNumber(1000), 'mille');
    expect(itNumber(2026), 'duemilaventisei');
  });

  test('оцінка у Vymova IT порівнює звуки', () {
    expect(scorePronunciation("l'uccello", 'Лучелло.').score, 100);
    expect(scorePronunciation('la casa', 'La cosa.').score, lessThan(90));
    expect(
      scorePronunciation('il gatto', 'buongiorno').verdict,
      PronVerdict.bad,
    );
    expect(scorePronunciation('grazie', '').score, 0);
  }, skip: isIt ? null : 'лише Vymova IT');
}
