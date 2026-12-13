import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/level_test.dart';
import 'package:repeat/src/menu_screens.dart';
import 'package:repeat/src/progress.dart';
import 'package:repeat/src/words.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('every level has a full test of words and sentences', () {
    for (final l in levels) {
      final items = buildLevelTest(l.id, Random(1));
      expect(items.where((i) => !i.isSentence).length, testWords, reason: l.id);
      expect(
        items.where((i) => i.isSentence).length,
        testSentences,
        reason: l.id,
      );
      expect(items.map((i) => i.en).toSet().length, items.length);
    }
  });

  test('score is average; best result is kept', () async {
    expect(testScore([100, 50, 60]), 70);
    SharedPreferences.setMockInitialValues({});
    final p = Progress(await SharedPreferences.getInstance());
    expect(p.levelTestBest('0'), isNull);
    await p.saveLevelTest('0', 60);
    await p.saveLevelTest('0', 40);
    expect(p.levelTestBest('0'), 60);
    expect(levelWaitingForTest(p), isNull); // нічого ще не вивчено
  });

  test('plan can start from a higher level and go back', () async {
    SharedPreferences.setMockInitialValues({});
    final p = Progress(await SharedPreferences.getInstance());
    expect(currentLevel(p).id, '0');
    expect(nextLevel('0')!.id, 'A1');
    expect(nextLevel(levels.last.id), isNull);
    await p.setStartLevel('A1');
    expect(currentLevel(p).id, 'A1');
    final plan = planGroups(p);
    expect(plan.first.level, 'A1');
    expect(plan.length, groups.length); // рівень 0 не зникає, він у кінці
    await p.setStartLevel(null);
    expect(currentLevel(p).id, '0');
  });
}
