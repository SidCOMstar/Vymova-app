import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/letters.dart';
import 'package:repeat/src/phrases.dart';
import 'package:repeat/src/reading.dart';
import 'package:repeat/src/sounds.dart';
import 'package:repeat/src/words.dart';

/// Кожне слово, його речення і кожна фраза мають свій файл озвучки,
/// інакше телефон читає їх своїм голосом (а старі телефони мовчать).
void main() {
  test('every word, word sentence and phrase has audio', () {
    final missing = [
      for (final g in groups)
        for (final w in g.words) ...[
          'assets/audio/w_${w.id}.ogg',
          'assets/audio/s_${w.id}.ogg',
        ],
      for (final t in allTalks)
        for (final s in t.lines) s.asset,
      if (isDe) ...[
        for (final l in letters)
          for (final s in l.sounds)
            for (final w in s.words) w.asset,
      ] else ...[
        for (final w in minPairWords) minPairAsset(w),
        for (final t in readTexts)
          for (final l in t.lines) readLineAsset(l.id),
        for (final g in readingGlossary) glossAsset(g.key),
      ],
    ].map(audioAsset).where((f) => !File(f).existsSync()).toList();
    expect(missing, isEmpty);
  });
}
