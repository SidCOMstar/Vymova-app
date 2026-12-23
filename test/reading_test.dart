import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/reading.dart';
import 'package:repeat/src/words.dart';

void main() {
  test('every word of every text has a translation', () {
    final missing = <String>{
      for (final t in readTexts)
        for (final l in t.lines)
          for (final tok in tokenize(l.en))
            if (tok.isWord && lookupWord(tok.text) == null) tok.text,
    };
    expect(missing, isEmpty);
  });

  test('ids are unique and levels exist', () {
    final ids = [
      for (final t in readTexts) ...[t.id, for (final l in t.lines) l.id],
    ];
    expect(ids.toSet().length, ids.length);
    for (final t in readTexts) {
      expect(levels.any((l) => l.id == t.level), isTrue, reason: t.id);
      for (final l in t.lines) {
        expect(l.id.startsWith('${t.id}_'), isTrue, reason: l.id);
      }
    }
    final gloss = [for (final g in readingGlossary) g.en.toLowerCase()];
    expect(gloss.toSet().length, gloss.length);
  });

  test('quiz answers point at an option', () {
    for (final t in readTexts) {
      expect(t.quiz, isNotEmpty, reason: t.id);
      for (final q in t.quiz) {
        expect(q.answer, inInclusiveRange(0, q.options.length - 1));
      }
    }
  });

  test('tokenize keeps punctuation apart', () {
    final t = tokenize('Oops! Something went wrong.');
    expect(t.map((x) => x.text), [
      'Oops',
      '!',
      'Something',
      'went',
      'wrong',
      '.',
    ]);
    expect(t.where((x) => x.isWord).length, 4);
  }, skip: !isEnglish ? 'лише англійські видання' : null);

  test('lookup finds base forms', () {
    expect(lookupWord('files')?.word, 'file');
    expect(lookupWord('Added')?.word, 'add');
    expect(lookupWord('using')?.word, 'use');
    expect(lookupWord('Wi-Fi')?.word, 'Wi-Fi');
    expect(lookupWord('xyzzy'), isNull);
  }, skip: !isEnglish ? 'лише англійські видання' : null);

  test('German: tokenize and lookup', () {
    final t = tokenize('Öffne die Einstellungen, bitte!');
    expect(t.where((x) => x.isWord).map((x) => x.text), [
      'Öffne',
      'die',
      'Einstellungen',
      'bitte',
    ]);
    expect(lookupWord('Hunde')?.word, 'der Hund');
  }, skip: isDe ? null : 'лише Vymova DE');
}
