import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repeat/src/audio.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/home.dart';
import 'package:repeat/src/letters.dart';
import 'package:repeat/src/letters_screen.dart';
import 'package:repeat/src/level_test.dart';
import 'package:repeat/src/menu_screens.dart';
import 'package:repeat/src/words.dart';
import 'package:repeat/src/progress.dart';
import 'package:repeat/src/reading.dart';
import 'package:repeat/src/reading_screen.dart';
import 'package:repeat/src/select_screen.dart';
import 'package:repeat/src/sound_screen.dart';
import 'package:repeat/src/sounds.dart';
import 'package:repeat/src/talk_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<Progress> _progress() async {
  SharedPreferences.setMockInitialValues({
    'guide_done': ['asked', 'today', 'menu', 'lesson', 'settings'],
  });
  return Progress.load();
}

void main() {
  for (final size in const [Size(360, 640), Size(411, 891)]) {
    testWidgets('screens fit without overflow at $size', (tester) async {
      tester.view.physicalSize = size * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final p = await _progress();
      final audio = AudioService();
      Future<void> show(Widget w) async {
        await tester.pumpWidget(MaterialApp(home: w));
        await tester.pump();
      }

      await show(HomeScreen(audio: audio, progress: p));
      expect(find.text('Почати перше заняття'), findsOneWidget);
      expect(find.text('Заняття на сьогодні'), findsOneWidget);
      await show(TalkListScreen(audio: audio, progress: p));
      await tester.tap(find.text('Діалоги'));
      await tester.pumpAndSettle();
      final first = isDe
          ? 'У пекарні'
          : isIt
          ? 'У барі'
          : 'У кафе';
      expect(find.text(first), findsOneWidget);
      await show(LevelTestListScreen(audio: audio, progress: p));
      for (final l in levels) {
        await show(LevelTestScreen(level: l, audio: audio, progress: p));
        expect(find.text('Говорити'), findsOneWidget);
      }
      // У Vymova DE інші слова в словничку, у Vymova FR цих розділів ще нема.
      if (isEnglish) {
        await show(SoundListScreen(audio: audio, progress: p));
        for (final c in soundContrasts) {
          await show(SoundScreen(contrast: c, audio: audio, progress: p));
          await show(SayDrillScreen(contrast: c, audio: audio, progress: p));
          expect(find.text('Говорити'), findsOneWidget);
        }
        await show(ReadingListScreen(audio: audio, progress: p));
        expect(find.text('Рівень A1'), findsOneWidget);
        for (final t in readTexts) {
          await show(
            ReadingScreen(
              key: ValueKey(t.id),
              text: t,
              audio: audio,
              progress: p,
            ),
          );
          expect(find.text(t.title), findsOneWidget);
          await tester.scrollUntilVisible(find.text('Перевір себе'), 300);
          expect(find.text('Перевір себе'), findsOneWidget);
        }
        await show(SavedWordsScreen(audio: audio, progress: p));
        await p.toggleSavedWord('Wi-Fi');
        await p.toggleSavedWord('file');
        await show(SavedWordsScreen(audio: audio, progress: p));
        expect(find.textContaining('/ˈwaɪ faɪ/'), findsOneWidget);
      }
      await show(SelectScreen(audio: audio, progress: p));
      await p.addStudyTime(600);
      await show(StatsScreen(progress: p));
      expect(find.text('Сьогодні'), findsOneWidget);
      await show(SettingsScreen(progress: p, audio: audio));
      expect(find.text('Вигляд'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Колір і значок'), 100);
      await show(LettersScreen(audio: audio, progress: p));
      for (var i = 0; i < letters.length; i++) {
        await show(LetterScreen(index: i, audio: audio, progress: p));
      }
      // Другий день: три кроки, і все одно все вміщається.
      for (final w in groups.first.words) {
        await p.markLearned(w.id);
      }
      await show(HomeScreen(audio: audio, progress: p));
      expect(find.textContaining('Нові слова: '), findsOneWidget);
    });
  }
}
