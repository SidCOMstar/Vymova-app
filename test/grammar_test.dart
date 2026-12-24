import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repeat/src/grammar.dart';
import 'package:repeat/src/grammar_screen.dart';
import 'package:repeat/src/progress.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_audio.dart';

void main() {
  test('every part and level has topics, ids are unique', () {
    for (final part in GrammarPart.values) {
      expect(grammarTopics.where((t) => t.part == part).length, greaterThan(3));
    }
    for (final level in const ['A1', 'A2', 'B1', 'B2']) {
      expect(grammarTopics.where((t) => t.level == level), isNotEmpty);
    }
    final ids = grammarTopics.map((t) => t.id).toList();
    expect(ids.toSet().length, ids.length);
  });

  test('every topic has an example and tables are even', () {
    for (final t in grammarTopics) {
      expect(t.blocks.whereType<GEx>(), isNotEmpty, reason: t.id);
      for (final table in t.blocks.whereType<GTable>()) {
        for (final row in table.rows) {
          expect(row.length, table.rows.first.length, reason: t.id);
        }
      }
    }
  });

  testWidgets('every topic fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(360, 640) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final progress = await Progress.load();
    final audio = FakeAudio();
    for (final (i, t) in grammarTopics.indexed) {
      await tester.pumpWidget(
        MaterialApp(
          home: GrammarTopicScreen(
            key: ValueKey(t.id),
            topics: grammarTopics,
            index: i,
            audio: audio,
            progress: progress,
          ),
        ),
      );
      expect(find.widgetWithText(AppBar, t.titleUk), findsOneWidget);
      // Прогортати до кінця: перевіряє й нижні таблиці.
      for (var y = 0; y < 8; y++) {
        await tester.drag(find.byType(ListView), const Offset(0, -400));
        await tester.pump();
      }
      expect(tester.takeException(), isNull, reason: t.id);
    }
    // Екран закрито: FakeAudio ще 20 мс «зупиняє звук».
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('level filter narrows the list', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final progress = await Progress.load();
    await tester.pumpWidget(
      MaterialApp(
        home: GrammarListScreen(audio: FakeAudio(), progress: progress),
      ),
    );
    final a1 = grammarTopics.firstWhere((t) => t.level == 'A1');
    expect(find.text(a1.titleUk), findsOneWidget);
    await tester.tap(find.widgetWithText(ChoiceChip, 'B2'));
    await tester.pump();
    expect(find.text(a1.titleUk), findsNothing);
    final b2 = [
      for (final p in GrammarPart.values)
        ...grammarTopics.where((t) => t.level == 'B2' && t.part == p),
    ];
    expect(find.text(b2.first.titleUk), findsOneWidget);
  });

  testWidgets('tapping an example plays it, next topic opens', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final progress = await Progress.load();
    final audio = FakeAudio();
    final ex = grammarTopics.first.blocks.whereType<GEx>().first;
    await tester.pumpWidget(
      MaterialApp(
        home: GrammarTopicScreen(
          topics: grammarTopics,
          index: 0,
          audio: audio,
          progress: progress,
        ),
      ),
    );
    final page = find.byType(Scrollable).first;
    final example = find.widgetWithText(ListTile, ex.text);
    await tester.scrollUntilVisible(example, 200, scrollable: page);
    await tester.tap(example);
    await tester.pump();
    expect(audio.spoken, [ex.text]);
    expect(find.byIcon(Icons.stop_circle_outlined), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.byIcon(Icons.stop_circle_outlined), findsNothing);
    final next = find.text('Далі: ${grammarTopics[1].titleUk}');
    await tester.scrollUntilVisible(next, 300, scrollable: page);
    await tester.tap(next);
    await tester.pumpAndSettle();
    expect(
      find.widgetWithText(AppBar, grammarTopics[1].titleUk),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
