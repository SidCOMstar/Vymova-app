import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/phrases.dart';
import 'package:repeat/src/words.dart';

void main() {
  test('phrase and talk ids are unique', () {
    final talks = allTalks;
    expect(talks.map((t) => t.id).toSet().length, talks.length);
    final lines = [for (final t in talks) ...t.lines];
    expect(lines.map((s) => s.id).toSet().length, lines.length);
  });

  test('talks point to real levels and groups', () {
    for (final t in allTalks) {
      expect(levels.map((l) => l.id), contains(t.level), reason: t.id);
      expect(t.groups, isNotEmpty, reason: t.id);
      for (final g in t.groups) {
        expect(groups.map((g) => g.id), contains(g), reason: t.id);
      }
      expect(partsOfLevel(t.level), contains(t.part), reason: t.id);
      for (final s in t.lines) {
        expect(s.en.trim(), isNotEmpty, reason: s.id);
        expect(s.uk.trim(), isNotEmpty, reason: s.id);
      }
    }
  });

  test('dialogues have both speakers, sentence sets only yours', () {
    for (final d in dialogues) {
      expect(d.isDialogue, isTrue, reason: d.id);
      expect(d.lines.any((s) => s.partner), isTrue, reason: d.id);
      expect(d.lines.any((s) => !s.partner), isTrue, reason: d.id);
    }
    for (final s in sentenceSets) {
      expect(s.isDialogue, isFalse, reason: s.id);
      expect(s.lines.any((l) => l.partner), isFalse, reason: s.id);
    }
  });
}
