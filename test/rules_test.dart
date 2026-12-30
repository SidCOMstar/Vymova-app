import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repeat/src/menu_screens.dart';
import 'package:repeat/src/progress.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('the rules tell the real review pauses', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final p = await Progress.load();
    await tester.pumpWidget(MaterialApp(home: RulesScreen(progress: p)));
    final text = find.textContaining('4, 10, 21, 45, 90, 180 днів, а потім');
    await tester.scrollUntilVisible(text, 200);
    expect(text, findsOneWidget);
    // «Раз на рік» у тексті: остання пауза справді рік.
    expect(Progress.intervals.last, 365);
  });
}
