import 'package:shared_preferences/shared_preferences.dart';

/// Прогрес зберігається лише на телефоні.
/// Для кожного слова: коли вивчене і на якому кроці повторення воно зараз.
class Progress {
  Progress(this._prefs);

  final SharedPreferences _prefs;

  static Future<Progress> load() async =>
      Progress(await SharedPreferences.getInstance());

  /// Через скільки днів слово з'явиться знову після кожного вдалого дня.
  /// Перші 3 дні поспіль слово вчимо щодня, на 3-й день воно вивчене,
  /// далі повторюємо все рідше.
  static const intervals = [1, 1, 4, 10, 21, 45];

  /// Скільки днів поспіль треба вимовити слово, щоб воно стало вивченим.
  static const daysToLearn = 3;

  /// Скільки днів можна прострочити повторення, перш ніж слово
  /// повернеться до невивчених.
  static const graceDays = 3;

  DateTime? _date(String key) {
    final ms = _prefs.getInt(key);
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  /// Слово вже почали вчити і не закинули (повторення не прострочене).
  bool isStarted(String wordId) {
    final due = dueDate(wordId);
    if (due == null) return false;
    return DateTime.now().difference(due).inDays <= graceDays;
  }

  /// Скільки вдалих днів у слова (0, якщо ще не вчили або закинули).
  int daysDone(String wordId) =>
      isStarted(wordId) ? (_prefs.getInt('step_$wordId') ?? 0) + 1 : 0;

  /// Вивчене: вимовлене щонайменше [daysToLearn] різні дні.
  bool isLearned(String wordId) => daysDone(wordId) >= daysToLearn;

  DateTime? dueDate(String wordId) => _date('due_$wordId');

  /// Слово сьогодні чекає на повторення.
  bool isDue(String wordId) {
    final due = dueDate(wordId);
    return due != null && isStarted(wordId) && !due.isAfter(DateTime.now());
  }

  /// Сьогодні слово вже пройдене, наступний раз пізніше.
  bool isDoneForNow(String wordId) => isStarted(wordId) && !isDue(wordId);

  /// Слово вдало вимовлене сьогодні. Повтор того самого дня не рахується.
  Future<void> markLearned(String wordId) async {
    if (isDoneForNow(wordId)) return;
    final step = isStarted(wordId) ? (_prefs.getInt('step_$wordId') ?? -1) : -1;
    final next = (step + 1).clamp(0, intervals.length - 1);
    await _prefs.setInt('step_$wordId', next);
    final day = _today();
    await _prefs.setInt(
      'due_$wordId',
      DateTime(
        day.year,
        day.month,
        day.day + intervals[next],
      ).millisecondsSinceEpoch,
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

  /// Пройдені набори речень і діалоги (розділ «Речення та діалоги»).
  Set<String> get talksDone =>
      (_prefs.getStringList('talks_done') ?? const []).toSet();
  Future<void> markTalkDone(String id) =>
      _prefs.setStringList('talks_done', {...talksDone, id}.toList());

  /// Найкращий результат тесту вимови рівня (0–100), null = не проходив.
  int? levelTestBest(String levelId) => _prefs.getInt('level_test_$levelId');
  Future<void> saveLevelTest(String levelId, int score) async {
    if (score > (levelTestBest(levelId) ?? -1)) {
      await _prefs.setInt('level_test_$levelId', score);
    }
  }

  /// Рівень, з якого йде план (після зданого тесту можна перейти далі).
  /// null = за планом з рівня 0.
  String? get startLevel => _prefs.getString('start_level');
  Future<void> setStartLevel(String? id) => id == null
      ? _prefs.remove('start_level')
      : _prefs.setString('start_level', id);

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
