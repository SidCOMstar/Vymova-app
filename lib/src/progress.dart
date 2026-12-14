import 'dart:convert';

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
    await _addToDay('study_words', 1);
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

  /// Найкращий результат тренажера звуків (0–100), null = ще не пробував.
  /// [mode]: 'listen' (на слух) або 'say' (вимова).
  /// Найкращий результат питань до тексту (0–100) з розділу «Читання».
  int? readBest(String textId) => _prefs.getInt('read_$textId');
  Future<void> saveReadBest(String textId, int score) async {
    if (score > (readBest(textId) ?? -1)) {
      await _prefs.setInt('read_$textId', score);
    }
  }

  /// Слова, які я зберіг під час читання (основна форма, англійською).
  List<String> get savedWords =>
      _prefs.getStringList('saved_words') ?? const [];
  bool isWordSaved(String en) => savedWords.contains(en);
  Future<void> toggleSavedWord(String en) {
    final list = [...savedWords];
    if (!list.remove(en)) list.insert(0, en);
    return _prefs.setStringList('saved_words', list);
  }

  int? soundBest(String mode, String contrastId) =>
      _prefs.getInt('sound_${mode}_$contrastId');
  Future<void> saveSoundBest(String mode, String contrastId, int score) async {
    if (score > (soundBest(mode, contrastId) ?? -1)) {
      await _prefs.setInt('sound_${mode}_$contrastId', score);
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

  // ---------- Статистика ----------

  /// Ключ дня: 2026-12-14.
  static String dayKey(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  Map<String, int> _dayMap(String key) {
    final raw = _prefs.getString(key);
    if (raw == null) return {};
    try {
      return (jsonDecode(raw) as Map<String, dynamic>).map(
        (k, v) => MapEntry(k, (v as num).toInt()),
      );
    } on FormatException {
      return {};
    }
  }

  Future<void> _addToDay(String key, int amount, [DateTime? day]) async {
    if (amount <= 0) return;
    final map = _dayMap(key);
    final k = dayKey(day ?? DateTime.now());
    map[k] = (map[k] ?? 0) + amount;
    // Зберігаємо лише останній рік.
    if (map.length > 400) {
      final keys = map.keys.toList()..sort();
      for (final old in keys.take(map.length - 400)) {
        map.remove(old);
      }
    }
    await _prefs.setString(key, jsonEncode(map));
  }

  /// Секунди тренувань по днях.
  Map<String, int> get studySeconds => _dayMap('study_secs');

  /// Скільки слів вдало вимовлено по днях (повтор того самого дня не рахується).
  Map<String, int> get studyWords => _dayMap('study_words');

  /// Додати час тренування (секунди) до сьогоднішнього дня.
  Future<void> addStudyTime(int seconds, [DateTime? day]) =>
      _addToDay('study_secs', seconds, day);

  /// Скільки хвилин тренувань було в цей день.
  int minutesOn(DateTime day) =>
      ((studySeconds[dayKey(day)] ?? 0) / 60).round();

  int get totalMinutes =>
      (studySeconds.values.fold(0, (a, b) => a + b) / 60).round();

  /// День зараховується в серію, якщо тренувався хоча б хвилину
  /// або вимовив хоч одне слово.
  static const streakSeconds = 60;

  Set<String> get activeDays => {
    for (final e in studySeconds.entries)
      if (e.value >= streakSeconds) e.key,
    for (final e in studyWords.entries)
      if (e.value > 0) e.key,
  };

  /// Скільки днів поспіль займаєшся. Якщо сьогодні ще не займався,
  /// серія від учора ще жива.
  int currentStreak([DateTime? now]) {
    final days = activeDays;
    final today = now ?? DateTime.now();
    var d = DateTime(today.year, today.month, today.day);
    if (!days.contains(dayKey(d))) {
      d = DateTime(d.year, d.month, d.day - 1);
    }
    var n = 0;
    while (days.contains(dayKey(d))) {
      n++;
      d = DateTime(d.year, d.month, d.day - 1);
    }
    return n;
  }

  /// Найдовша серія днів за весь час.
  int get bestStreak {
    final days = activeDays.toList()..sort();
    var best = 0;
    var run = 0;
    DateTime? prev;
    for (final k in days) {
      final d = DateTime.parse(k);
      run = prev != null && DateTime(prev.year, prev.month, prev.day + 1) == d
          ? run + 1
          : 1;
      if (run > best) best = run;
      prev = d;
    }
    return best;
  }

  // ---------- Кольори ----------

  /// Відкриті кольорові теми (id рівнів). Раз відкрита тема не зникає.
  Set<String> get unlockedThemes => {
    '0',
    ...?_prefs.getStringList('themes_unlocked'),
  };
  Future<void> unlockThemes(Iterable<String> ids) => _prefs.setStringList(
    'themes_unlocked',
    {...unlockedThemes, ...ids}.toList(),
  );

  /// Обрана тема. null = автоматично: колір найвищого відкритого рівня.
  String? get chosenTheme => _prefs.getString('theme');
  Future<void> setChosenTheme(String? id) =>
      id == null ? _prefs.remove('theme') : _prefs.setString('theme', id);
}
