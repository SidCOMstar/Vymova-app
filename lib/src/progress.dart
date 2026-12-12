import 'package:shared_preferences/shared_preferences.dart';

/// Прогрес зберігається лише на телефоні.
/// Для кожного слова: коли вивчене і на якому кроці повторення воно зараз.
class Progress {
  Progress(this._prefs);

  final SharedPreferences _prefs;

  static Future<Progress> load() async =>
      Progress(await SharedPreferences.getInstance());

  /// Інтервали повторення в днях.
  static const intervals = [1, 3, 7, 16, 35];

  /// Скільки днів можна прострочити повторення, перш ніж слово
  /// повернеться до невивчених.
  static const graceDays = 3;

  DateTime? _date(String key) {
    final ms = _prefs.getInt(key);
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  bool isLearned(String wordId) {
    final due = dueDate(wordId);
    if (due == null) return false;
    return DateTime.now().difference(due).inDays <= graceDays;
  }

  DateTime? dueDate(String wordId) => _date('due_$wordId');

  bool isDue(String wordId) {
    final due = dueDate(wordId);
    return due != null && isLearned(wordId) && !due.isAfter(DateTime.now());
  }

  Future<void> markLearned(String wordId) async {
    final step = isLearned(wordId) ? (_prefs.getInt('step_$wordId') ?? -1) : -1;
    final next = (step + 1).clamp(0, intervals.length - 1);
    await _prefs.setInt('step_$wordId', next);
    await _prefs.setInt(
      'due_$wordId',
      DateTime.now()
          .add(Duration(days: intervals[next]))
          .millisecondsSinceEpoch,
    );
  }

  int learnedCount(Iterable<String> ids) => ids.where(isLearned).length;

  /// Нагороди, які користувач уже бачив (щоб нову показати першою).
  Set<String> get seenRewards =>
      (_prefs.getStringList('seen_rewards') ?? const []).toSet();
  Future<void> markRewardsSeen(Iterable<String> ids) =>
      _prefs.setStringList('seen_rewards', {...seenRewards, ...ids}.toList());

  /// Пройдені букви (розділ «Букви» необов'язковий).
  Set<String> get lettersDone =>
      (_prefs.getStringList('letters_done') ?? const []).toSet();
  Future<void> markLetterDone(String char) =>
      _prefs.setStringList('letters_done', {...lettersDone, char}.toList());

  /// Обрані групи слів (порожньо = далі за планом).
  Set<String> get selectedGroups =>
      (_prefs.getStringList('selected_groups') ?? const []).toSet();
  Future<void> setSelectedGroups(Set<String> ids) =>
      _prefs.setStringList('selected_groups', ids.toList());

  /// Автоматичний запис через секунду після еталону.
  bool get autoRecord => _prefs.getBool('auto_record') ?? true;
  Future<void> setAutoRecord(bool value) =>
      _prefs.setBool('auto_record', value);

  /// Підказка розпізнавача після запису («Почуто: …»).
  bool get checkPronunciation => _prefs.getBool('check_pronunciation') ?? true;
  Future<void> setCheckPronunciation(bool value) =>
      _prefs.setBool('check_pronunciation', value);
}
