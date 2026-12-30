/// «Заняття на сьогодні»: що і в якому порядку робити. Без екранів, лише план.
///
/// День: згадати старі слова → нові слова → речення з ними або діалог.
/// Розпочатий план зберігається, тож заняття можна продовжити пізніше.
library;

import 'dart:convert';

import 'menu_screens.dart' show allWords, planGroups;
import 'phrases.dart';
import 'progress.dart';
import 'words.dart';

enum StepKind { recall, learn, sentences, talk }

/// Скільки нових слів щонайбільше за одне заняття. Довшу тему («Числа»)
/// ділимо на шматки по [newWordsChunk].
const maxNewWords = 10;
const newWordsChunk = 8;

/// Стільки пропущених слів теми не затримують план: вони приєднуються
/// до наступної теми.
const maxLeftovers = 2;

/// Скільки старих слів щонайбільше згадуємо за одне заняття.
const maxRecall = 50;

/// Коли старих слів більше, нових беремо лише [fewNewWords], щоб заняття
/// не ставало довшим, але щодня було щось нове.
const recallBeforeFewer = 30;
const fewNewWords = 4;

/// А коли їх стільки (після довгої перерви), спершу лише згадуємо.
const recallBeforeNew = 45;

/// Скільки нових слів узяти, коли чекає [due] старих, а в темі лишилося [left].
int newWordsToday(int due, int left) {
  if (due > recallBeforeNew) return 0;
  final busy = due > recallBeforeFewer;
  // Одне зайве слово не лишаємо на інший день.
  if (left <= (busy ? fewNewWords + 1 : maxNewWords)) return left;
  return busy ? fewNewWords : newWordsChunk;
}

class DayStep {
  const DayStep(this.kind, {this.words = const [], this.group, this.talk});

  final StepKind kind;
  final List<Word> words;

  /// Тема нових слів.
  final WordGroup? group;
  final Talk? talk;

  String get title => switch (kind) {
    StepKind.recall => _recallTitle(words),
    StepKind.learn => 'Нові слова: ${lowerFirst(group!.title)}',
    StepKind.sentences => 'Речення: ${lowerFirst(group!.title)}',
    StepKind.talk =>
      talk!.isDialogue ? 'Діалог «${talk!.title}»' : 'Речення «${talk!.title}»',
  };

  String get about => switch (kind) {
    StepKind.recall => '${countWords(words.length)}, кожне по разу',
    StepKind.learn => countWords(words.length),
    StepKind.sentences => '${countSentences(words.length)} із новими словами',
    StepKind.talk => talk!.about,
  };

  /// Приблизно скільки секунд: еталон, запис і прослуховування.
  int get seconds => switch (kind) {
    StepKind.recall || StepKind.sentences => words.length * 12,
    StepKind.learn => words.length * 27,
    StepKind.talk => talk!.lines.length * 8,
  };

  Map<String, Object?> toJson() => {
    'kind': kind.name,
    'words': [for (final w in words) w.id],
    'group': group?.id,
    'talk': talk?.id,
  };

  /// null, якщо слова чи діалогу вже немає (оновили застосунок).
  static DayStep? fromJson(Object? json) {
    if (json is! Map<String, dynamic>) return null;
    final kind = StepKind.values.asNameMap()[json['kind']];
    final ids = json['words'];
    if (kind == null || ids is! List) return null;
    final wanted = ids.toSet();
    final byId = {
      for (final w in allWords)
        if (wanted.contains(w.id)) w.id: w,
    };
    final words = [for (final id in ids) ?byId[id]];
    final group = groups.where((g) => g.id == json['group']).firstOrNull;
    final talk = _talks.where((t) => t.id == json['talk']).firstOrNull;
    if (words.length != ids.length) return null;
    if (kind == StepKind.talk ? talk == null : words.isEmpty) return null;
    if ((kind == StepKind.learn || kind == StepKind.sentences) &&
        group == null) {
      return null;
    }
    return DayStep(kind, words: words, group: group, talk: talk);
  }
}

class DayPlan {
  const DayPlan(this.steps, this.day, [this.done = 0]);

  /// День, коли заняття почали. Закінчене після півночі не займає новий день.
  final String day;

  final List<DayStep> steps;

  /// Скільки кроків уже пройдено.
  final int done;

  bool get finished => done >= steps.length;
  int get minutes =>
      (steps.skip(done).fold(0, (a, s) => a + s.seconds) / 60).ceil();
}

List<Talk> get _talks => [...dialogues, ...sentenceSets];

/// План на сьогодні: розпочатий або новий.
DayPlan todayPlan(Progress p) => _saved(p) ?? buildPlan(p);

DayPlan? _saved(Progress p) {
  final raw = p.dayPlan;
  if (raw == null) return null;
  try {
    final json = jsonDecode(raw);
    if (json is! Map<String, dynamic>) return null;
    if (json['day'] != Progress.dayKey(DateTime.now())) return null;
    final done = json['done'];
    final list = json['steps'];
    if (done is! int || done < 0 || list is! List || list.isEmpty) return null;
    final steps = [for (final s in list) ?DayStep.fromJson(s)];
    if (steps.length != list.length) return null;
    return DayPlan(steps, json['day'] as String, done);
  } on FormatException {
    return null;
  }
}

Future<void> savePlan(Progress p, DayPlan plan) => p.setDayPlan(
  jsonEncode({'day': plan.day, 'done': plan.done, 'steps': plan.steps}),
);

/// Складає нове заняття. [on]: на який день (для «Завтра»).
DayPlan buildPlan(Progress p, {DateTime? on}) {
  final time = on ?? DateTime.now();
  final due = allWords.where((w) => p.isDue(w.id, time)).toList()
    // Спершу ті, що чекають найдовше.
    ..sort((a, b) => p.dueDate(a.id)!.compareTo(p.dueDate(b.id)!));
  final recall = due.take(maxRecall).toList();

  final picked = p.selectedGroups;
  final chosen = groups.where((g) => picked.contains(g.id)).firstOrNull;
  final WordGroup? group;
  if (chosen != null) {
    group = chosen;
  } else if (newWordsToday(due.length, maxNewWords) == 0) {
    group = null;
  } else {
    final open = planGroups(p).where((g) => _unstarted(p, g).isNotEmpty);
    group =
        open.where((g) => _unstarted(p, g).length > maxLeftovers).firstOrNull ??
        open.firstOrNull;
  }
  var fresh = <Word>[];
  if (group != null) {
    if (chosen == null) {
      // Пропущені слова попередніх тем.
      for (final g in planGroups(p)) {
        if (g.id == group.id || fresh.length >= maxLeftovers) break;
        fresh.addAll(_unstarted(p, g));
      }
      fresh = fresh.take(maxLeftovers).toList();
    }
    fresh.addAll(_unstarted(p, group));
    // Обрана тема, яку вже вчили: просто повторюємо її всю.
    if (fresh.isEmpty) fresh = group.words;
    // Обрану тему даємо, хоч би скільки старих слів чекало.
    final n = newWordsToday(chosen == null ? due.length : 0, fresh.length);
    fresh = fresh.take(n).toList();
  }

  final talk = _nextTalk(p, group);
  final steps = [
    if (recall.isNotEmpty) DayStep(StepKind.recall, words: recall),
    if (group != null) DayStep(StepKind.learn, words: fresh, group: group),
    if (talk != null)
      DayStep(StepKind.talk, talk: talk)
    else if (group != null)
      DayStep(StepKind.sentences, words: fresh, group: group),
  ];
  // Усе вивчено, і повторювати нічого: ще раз остання тема.
  if (steps.isEmpty) {
    final last = groups.last;
    steps.add(DayStep(StepKind.sentences, words: last.words, group: last));
  }
  return DayPlan(steps, Progress.dayKey(time));
}

List<Word> _unstarted(Progress p, WordGroup g) =>
    g.words.where((w) => !p.isStarted(w.id)).toList();

/// Діалог або набір речень, для якого вже знайома хоча б половина слів.
/// Спершу той, що пасує до сьогоднішньої теми.
Talk? _nextTalk(Progress p, WordGroup? today) {
  final done = p.talksDone;
  final byId = {for (final g in groups) g.id: g};
  // Скільки слів теми вже знайомі: рахуємо раз на тему.
  final known = <String, int>{};
  int knownIn(WordGroup g) => known[g.id] ??= g.id == today?.id
      ? g.words.length
      : g.words.where((w) => p.isStarted(w.id)).length;
  final ready = <Talk>[];
  for (final t in _talks) {
    if (done.contains(t.id)) continue;
    var all = 0;
    var started = 0;
    for (final id in t.groups) {
      final g = byId[id];
      if (g == null) continue;
      all += g.words.length;
      started += knownIn(g);
    }
    if (all > 0 && started * 2 >= all) ready.add(t);
  }
  return ready.where((t) => t.groups.contains(today?.id)).firstOrNull ??
      ready.firstOrNull;
}

/// Крок пройдено. Обрана вручну тема після цього відпускає план далі.
Future<DayPlan> finishStep(Progress p, DayPlan plan) async {
  final step = plan.steps[plan.done];
  final g = step.group;
  if (step.kind == StepKind.learn &&
      g != null &&
      _unstarted(p, g).length <= maxLeftovers) {
    await p.setSelectedGroups(p.selectedGroups..remove(g.id));
  }
  final next = DayPlan(plan.steps, plan.day, plan.done + 1);
  await savePlan(p, next);
  return next;
}

/// Що буде завтра, одним реченням.
String tomorrowText(Progress p) {
  final now = DateTime.now();
  final plan = buildPlan(p, on: DateTime(now.year, now.month, now.day + 1));
  final parts = [
    for (final s in plan.steps)
      switch (s.kind) {
        StepKind.recall => 'згадаємо ${countWords(s.words.length)}',
        StepKind.learn => 'візьмемо тему «${s.group!.title}»',
        StepKind.sentences => null,
        StepKind.talk =>
          s.talk!.isDialogue
              ? 'пройдемо діалог «${s.talk!.title}»'
              : 'скажемо речення «${s.talk!.title}»',
      },
  ].nonNulls.toList();
  if (parts.isEmpty) return 'Повторимо речення.';
  final last = parts.removeLast();
  final text = parts.isEmpty ? last : '${parts.join(', ')} і $last';
  return '${text[0].toUpperCase()}${text.substring(1)}.';
}

String _recallTitle(List<Word> words) {
  final ids = {for (final w in words) w.id};
  final titles = [
    for (final g in groups)
      if (g.words.any((w) => ids.contains(w.id))) lowerFirst(g.title),
  ];
  return titles.length > 2
      ? 'Згадай старі слова'
      : 'Згадай: ${titles.join(', ')}';
}

/// «Тварини» → «тварини», але «IT: код» лишається.
String lowerFirst(String s) {
  if (s.length < 2 || s[1] != s[1].toLowerCase()) return s;
  return s[0].toLowerCase() + s.substring(1);
}

/// 1 слово, 2 слова, 5 слів.
String countWords(int n) => '$n ${_form(n, 'слово', 'слова', 'слів')}';
String countSentences(int n) =>
    '$n ${_form(n, 'речення', 'речення', 'речень')}';
String countMinutes(int n) => '$n ${_form(n, 'хвилина', 'хвилини', 'хвилин')}';

String _form(int n, String one, String few, String many) {
  final tens = n % 100;
  if (tens >= 11 && tens <= 14) return many;
  return switch (n % 10) {
    1 => one,
    2 || 3 || 4 => few,
    _ => many,
  };
}
