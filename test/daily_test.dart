import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repeat/src/daily.dart';
import 'package:repeat/src/home.dart';
import 'package:repeat/src/lesson.dart';
import 'package:repeat/src/menu_screens.dart';
import 'package:repeat/src/progress.dart';
import 'package:repeat/src/words.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_audio.dart';

Future<Progress> _fresh([Map<String, Object> saved = const {}]) async {
  SharedPreferences.setMockInitialValues({
    'check_pronunciation': false,
    'guide_done': ['asked', 'today', 'menu', 'lesson', 'settings'],
    ...saved,
  });
  return Progress.load();
}

/// Минула ніч: усі повторення стали на день ближчими.
Future<void> _night(Progress p) async {
  final prefs = await SharedPreferences.getInstance();
  for (final k in prefs.getKeys().where((k) => k.startsWith('due_'))) {
    final d = DateTime.fromMillisecondsSinceEpoch(prefs.getInt(k)!);
    await prefs.setInt(
      k,
      DateTime(d.year, d.month, d.day - 1).millisecondsSinceEpoch,
    );
  }
  await p.setDayPlan(null);
}

/// Проходить усе заняття, як старанна людина.
Future<DayPlan> _study(Progress p) async {
  final first = todayPlan(p);
  var plan = first;
  while (!plan.finished) {
    final s = plan.steps[plan.done];
    if (s.kind == StepKind.recall || s.kind == StepKind.learn) {
      for (final w in s.words) {
        await p.markLearned(w.id);
      }
    }
    if (s.kind == StepKind.talk) await p.markTalkDone(s.talk!.id);
    plan = await finishStep(p, plan);
  }
  return first;
}

List<StepKind> _kinds(DayPlan plan) => [for (final s in plan.steps) s.kind];

Future<void> _wait(WidgetTester tester, int ms) async {
  for (var i = 0; i < ms; i += 20) {
    await tester.pump(const Duration(milliseconds: 20));
  }
}

void main() {
  test('days 1-4 bring a new topic every day', () async {
    final p = await _fresh();
    final seen = <String>[];
    for (var day = 1; day <= 4; day++) {
      final plan = await _study(p);
      final kinds = _kinds(plan);
      expect(kinds.contains(StepKind.recall), day > 1);
      final learn = plan.steps.firstWhere((s) => s.kind == StepKind.learn);
      seen.add(learn.group!.id);
      expect({StepKind.sentences, StepKind.talk}, contains(kinds.last));
      // На третій день перша тема вивчена.
      expect(groupFinished(p, groups.first), day >= 3);
      expect(todayPlan(p).finished, isTrue);
      await _night(p);
    }
    expect(seen, [for (final g in groups.take(4)) g.id]);
  });

  test('the first dialogue comes in the first week', () async {
    final p = await _fresh();
    var talks = 0;
    for (var day = 1; day <= 7; day++) {
      final plan = await _study(p);
      talks += plan.steps.where((s) => s.kind == StepKind.talk).length;
      await _night(p);
    }
    expect(talks, greaterThan(0));
  });

  test('sixty days: never empty, never too long, always moving on', () async {
    final p = await _fresh();
    var withoutNew = 0;
    for (var day = 1; day <= 60; day++) {
      final plan = await _study(p);
      expect(plan.steps, isNotEmpty);
      expect(plan.minutes, lessThanOrEqualTo(20));
      final kinds = _kinds(plan);
      withoutNew = kinds.contains(StepKind.learn) ? 0 : withoutNew + 1;
      expect(withoutNew, lessThan(4), reason: 'day $day');
      for (final s in plan.steps.where((s) => s.kind == StepKind.learn)) {
        expect(s.words.length, lessThanOrEqualTo(maxNewWords));
      }
      await _night(p);
    }
    expect(p.learnedCount(allWords.map((w) => w.id)), greaterThan(250));
  });

  // Той самий розрахунок, але без збереження: інакше тест триває хвилини.
  test('two years: reviews never push the new words out', () {
    final steps = <int>[];
    final due = <int>[];
    final total = allWords.length;
    final topics = [for (final g in groups) g.words.length];
    var topic = 0;
    var left = topics.first;
    var withNew = 0;
    const days = 730;
    for (var day = 1; day <= days; day++) {
      final waiting = [
        for (var i = 0; i < due.length; i++)
          if (due[i] <= day) i,
      ]..sort((a, b) => due[a].compareTo(due[b]));
      for (final i in waiting.take(maxRecall)) {
        steps[i] = min(steps[i] + 1, Progress.intervals.length - 1);
        due[i] = day + Progress.intervals[steps[i]];
      }
      final n = newWordsToday(waiting.length, left);
      for (var i = 0; i < n; i++) {
        steps.add(0);
        due.add(day + Progress.intervals.first);
      }
      left -= n;
      if (left == 0 && topic + 1 < topics.length) left = topics[++topic];
      if (n > 0 && day > days - 100) withNew++;
    }
    // Нове буває майже щодня і наприкінці другого року.
    expect(steps.length == total || withNew > 80, isTrue);
    expect(steps.length, greaterThan(min(2800, total - 1)));
  });

  test('a picked topic goes next and then lets the plan go on', () async {
    final p = await _fresh();
    final g = groups[4];
    await p.setSelectedGroups({g.id});
    var plan = await _study(p);
    expect(plan.steps.first.group!.id, g.id);
    expect(p.selectedGroups, isEmpty);
    // «Хочу ще»: далі за планом.
    plan = buildPlan(p);
    expect(
      plan.steps.firstWhere((s) => s.kind == StepKind.learn).group!.id,
      groups.first.id,
    );
    // Уже вивчену тему теж можна обрати ще раз.
    await p.setSelectedGroups({g.id});
    await p.setDayPlan(null);
    plan = await _study(p);
    expect(plan.steps.first.words, g.words);
    expect(p.selectedGroups, isEmpty);
  });

  test('skipped words do not hold the plan back', () async {
    final p = await _fresh();
    for (final w in groups.first.words.skip(1)) {
      await p.markLearned(w.id);
    }
    final learn = buildPlan(p).steps
        .firstWhere((s) => s.kind == StepKind.learn);
    expect(learn.group!.id, groups[1].id);
    expect(learn.words.first, groups.first.words.first);
  });

  test(
    'a started plan is kept today and dropped tomorrow or if broken',
    () async {
      final p = await _fresh();
      final plan = await finishStep(p, buildPlan(p));
      expect(todayPlan(p).done, 1);
      expect(_kinds(todayPlan(p)), _kinds(plan));
      final json = jsonDecode(p.dayPlan!) as Map<String, dynamic>;
      await p.setDayPlan(jsonEncode({...json, 'day': '2020-01-01'}));
      expect(todayPlan(p).done, 0);
      ((json['steps'] as List).first as Map)['words'] = ['no_such_word'];
      for (final bad in [jsonEncode(json), '[]', '{', '{"steps":3}']) {
        await p.setDayPlan(bad);
        expect(todayPlan(p).done, 0);
        expect(todayPlan(p).steps, isNotEmpty);
      }
    },
  );

  test('a lesson ended after midnight does not take the new day', () async {
    final p = await _fresh();
    final now = DateTime.now();
    var plan = buildPlan(p, on: DateTime(now.year, now.month, now.day - 1));
    while (!plan.finished) {
      plan = await finishStep(p, plan);
    }
    expect(todayPlan(p).finished, isFalse);
  });

  test('many old words leave fewer new ones', () {
    expect(newWordsToday(0, 7), 7);
    expect(newWordsToday(0, 32), newWordsChunk);
    expect(newWordsToday(recallBeforeFewer + 1, 7), fewNewWords);
    expect(newWordsToday(recallBeforeFewer + 1, 5), 5);
    expect(newWordsToday(recallBeforeNew + 1, 7), 0);
  });

  test('ukrainian word forms', () {
    expect(countWords(1), '1 слово');
    expect(countWords(3), '3 слова');
    expect(countWords(12), '12 слів');
    expect(countWords(21), '21 слово');
    expect(countMinutes(5), '5 хвилин');
    expect(lowerFirst('Тварини'), 'тварини');
    expect(lowerFirst('IT: код'), 'IT: код');
  });

  testWidgets('recall hides the word, then counts one good try', (
    tester,
  ) async {
    final w = groups.first.words.first;
    final p = await _fresh();
    final audio = FakeAudio();
    List<Word>? left;
    await tester.pumpWidget(
      MaterialApp(
        home: LessonScreen(
          title: 'Згадай',
          words: [w],
          audio: audio,
          progress: p,
          mode: LessonMode.recall,
          onDone: (s) => left = s,
        ),
      ),
    );
    await _wait(tester, 2000);
    expect(audio.spoken, isEmpty);
    expect(audio.recording, isFalse);
    expect(find.text(w.en), findsNothing);
    expect(find.text(w.uk), findsOneWidget);
    await tester.tap(find.byIcon(Icons.mic));
    await _wait(tester, 5000);
    expect(find.text(w.en), findsOneWidget);
    expect(find.text('день 1 з 3'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.check));
    await _wait(tester, 300);
    expect(p.daysDone(w.id), 1);
    expect(left, isEmpty);
    await tester.pumpWidget(const SizedBox());
    await _wait(tester, 2000);
  });

  testWidgets('one button leads through the whole first day', (tester) async {
    tester.view.physicalSize = const Size(411, 891);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // runAsync нижче дає плагіну запису відповісти, а його в тестах нема.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('com.llfbandit.record/messages'),
      (_) async => null,
    );
    final p = await _fresh();
    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(audio: FakeAudio(), progress: p),
      ),
    );
    await _wait(tester, 100);
    await tester.tap(find.text('Почати перше заняття'));
    await _wait(tester, 600);
    final n = groups.first.words.length;
    for (var i = 0; i < n * requiredRepeats; i++) {
      await _wait(tester, 5400);
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 410)),
      );
      await tester.tap(find.byIcon(Icons.check));
      await _wait(tester, 100);
    }
    await _wait(tester, 400);
    expect(find.text('Чудово, є!'), findsOneWidget);
    expect(p.isStarted(groups.first.words.last.id), isTrue);

    // Вийти й повернутися: продовжуємо з другого кроку.
    await tester.tap(find.text('Продовжу пізніше'));
    await _wait(tester, 600);
    await tester.tap(find.text('Продовжити'));
    await _wait(tester, 600);
    for (var i = 0; i < n; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 410)),
      );
      await tester.tap(find.byIcon(Icons.skip_next));
      await _wait(tester, 200);
    }
    expect(find.text('На сьогодні все!'), findsOneWidget);
    await tester.tap(find.text('Готово'));
    await _wait(tester, 600);
    expect(find.text('На сьогодні все!'), findsOneWidget);
    expect(find.textContaining('Завтра: згадаємо $n'), findsOneWidget);
    expect(find.text('Хочу ще'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await _wait(tester, 2000);
  });
}
