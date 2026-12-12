import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/progress.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('word is learned only after 3 different days', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final p = Progress(prefs);
    Future<void> nextDay() async {
      // Зсуваємо дату повторення на вчора, ніби минув день.
      final due = p.dueDate('cat')!;
      await prefs.setInt(
        'due_cat',
        due.subtract(const Duration(days: 2)).millisecondsSinceEpoch,
      );
    }

    expect(p.isStarted('cat'), isFalse);
    await p.markLearned('cat');
    expect(p.daysDone('cat'), 1);
    expect(p.isLearned('cat'), isFalse);
    expect(p.isDoneForNow('cat'), isTrue);
    await p.markLearned('cat'); // той самий день не рахується
    expect(p.daysDone('cat'), 1);
    await nextDay();
    expect(p.isDue('cat'), isTrue);
    await p.markLearned('cat');
    expect(p.daysDone('cat'), 2);
    expect(p.isLearned('cat'), isFalse);
    await nextDay();
    await p.markLearned('cat');
    expect(p.isLearned('cat'), isTrue);
    final gap = p.dueDate('cat')!.difference(DateTime.now()).inDays;
    expect(gap, greaterThanOrEqualTo(3));
  });
}
