import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'daily.dart';
import 'day_screen.dart';
import 'level_test.dart';
import 'landmark.dart';
import 'grammar_screen.dart';
import 'guide.dart';
import 'letters_screen.dart';
import 'menu_screens.dart';
import 'progress.dart';
import 'quiet.dart';
import 'reading_screen.dart';
import 'reading_texts.dart';
import 'select_screen.dart';
import 'sound_screen.dart';
import 'sounds.dart';
import 'talk_screen.dart';
import 'themes.dart';
import 'words.dart';
import 'edition.dart';

/// Головний екран: заняття на сьогодні, решта розділів унизу.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.audio, required this.progress});

  final AudioService audio;
  final Progress progress;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Progress get _p => widget.progress;

  // Що підсвічує знайомство з екраном.
  final _menuKey = GlobalKey();
  final _streakKey = GlobalKey();
  final _levelKey = GlobalKey();
  final _stepsKey = GlobalKey();
  final _startKey = GlobalKey();
  final _selectKey = GlobalKey();
  bool _guiding = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _checkThemes();
      await _guide();
    });
  }

  /// Новий рівень відкриває новий колір і значок: показуємо це.
  Future<void> _checkThemes() async {
    final fresh = await refreshThemes(_p);
    if (fresh == null || !mounted) return;
    final level = levelById(fresh.levelId);
    final manual = _p.chosenTheme != null;
    final turnOn = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(fresh.icon, size: 48, color: fresh.seed),
        title: const Text('Новий колір і значок!'),
        content: Text(
          'Ти дійшов до рівня ${level.id}. Нагорода: тема «${fresh.name}» '
          'і значок «${fresh.badge}».'
          '${manual ? '' : '\n\nКолір уже змінено.'} '
          'Будь-який відкритий колір можна обрати в Налаштуваннях.',
        ),
        actions: [
          if (manual)
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Залишити старий'),
            ),
          FilledButton(
            onPressed: () => Navigator.pop(context, manual),
            child: Text(manual ? 'Увімкнути' : 'Чудово'),
          ),
        ],
      ),
    );
    if (turnOn == true) {
      await _p.setChosenTheme(fresh.levelId);
      themeNotifier.value = activeTheme(_p);
    }
  }

  /// Знайомство: при першому запуску або коли його ввімкнули знову.
  Future<void> _guide() async {
    if (_guiding || !mounted) return;
    if (_p.guideDone.contains(GuideSection.today.name)) return;
    _guiding = true;
    try {
      if (!await askGuide(context, _p) || !mounted) return;
      final knows = _p.hasStudied;
      await runGuide(context, _p, GuideSection.today, [
        GuideStep(
          null,
          knows ? 'Головний екран змінився' : 'Вітаю у $appName!',
          knows
              ? 'Тепер застосунок сам веде тебе щодня. Твій прогрес на місці.'
              : 'Застосунок сам веде тебе щодня. Не треба нічого вибирати.',
        ),
        GuideStep(
          _stepsKey,
          'Заняття на сьогодні',
          'Що зробимо сьогодні: згадаємо старі слова, візьмемо нові і '
              'скажемо їх у реченнях чи діалозі.',
        ),
        GuideStep(
          _startKey,
          'Одна кнопка',
          'Просто торкайся її щодня. Після кожного кроку буде видно, що '
              'далі.',
        ),
        GuideStep(
          _levelKey,
          'Твій рівень',
          'Слово вивчене, коли його вимовлено ${Progress.daysToLearn} різні '
              'дні. Тому спершу слова знайомі, а потім вивчені.',
        ),
        GuideStep(
          _selectKey,
          'Хочеш іншу тему?',
          'Обери її тут. Після неї план піде далі сам.',
        ),
        GuideStep(
          _menuKey,
          'Меню',
          'Тут словник, тести, правила мови й налаштування. Відкрий, коли '
              'захочеш, і я покажу кожен розділ.',
        ),
      ]);
    } finally {
      _guiding = false;
    }
  }

  /// Від чого залежить план: обрані теми й рівень.
  (String, String?) get _choice =>
      ((_p.selectedGroups.toList()..sort()).join(','), _p.startLevel);

  Future<void> _push(Widget screen) async {
    final before = _choice;
    await Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => screen),
    );
    if (!mounted) return;
    // Обрали іншу тему чи рівень: складаємо заняття заново. Якщо сьогоднішнє
    // вже пройдено, нове починаємо лише заради обраної теми.
    if (screen is! DayScreen &&
        before != _choice &&
        (!todayPlan(_p).finished || _p.selectedGroups.isNotEmpty)) {
      await _p.setDayPlan(null);
      if (!mounted) return;
    }
    setState(() {});
    await _checkThemes();
    await _guide();
  }

  Future<void> _start(DayPlan plan) => _push(
    DayScreen(
      plan: plan.finished ? buildPlan(_p) : plan,
      audio: widget.audio,
      progress: _p,
    ),
  );

  /// Без мікрофона: ті самі слова, що й у занятті.
  Future<void> _quiet(DayPlan plan) {
    final words = <Word>{for (final s in plan.steps) ...s.words}.toList();
    return _push(
      QuietLessonScreen(
        title: 'Без голосу',
        words: words.isEmpty ? groups.first.words : words,
        progress: _p,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = _p;
    final theme = Theme.of(context);
    final level = currentLevel(p);
    final ids = [
      for (final g in groupsOfLevel(level.id)) ...g.words.map((w) => w.id),
    ];
    final learned = p.learnedCount(ids);
    final known = ids.where(p.isStarted).length;
    final plan = todayPlan(p);
    final goal = plan.steps.map((s) => s.group).nonNulls.firstOrNull;
    final reward = goal == null ? null : rewards[goal.id]?.$2;
    final today = Progress.dayKey(DateTime.now());
    final day = p.activeDays.length + (p.activeDays.contains(today) ? 0 : 1);
    final finishedGroups = groups.where((g) => groupFinished(p, g)).toList();
    final testLevel = levelWaitingForTest(p);

    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          key: _menuKey,
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            tooltip: 'Меню',
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        backgroundColor: brandLight(context),
        title: Row(
          children: [
            Icon(brandIcon(context), color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Flexible(
              child: FittedBox(fit: BoxFit.scaleDown, child: Text(appName)),
            ),
          ],
        ),
        actions: [
          _StreakChip(
            key: _streakKey,
            days: p.currentStreak(),
            onTap: () => _push(StatsScreen(progress: p)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: _Menu(progress: p, audio: widget.audio, open: _push),
      body: LandmarkBackground(
        levelId: themeNotifier.value.levelId,
        // Внизу кнопки: силует стоїть одразу над ними.
        bottom: 88,
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: max(0, box.maxHeight - 24),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DayCard(
                          key: _stepsKey,
                          strong: true,
                          child: _today(context, plan, day),
                        ),
                        const SizedBox(height: 12),
                        BigButton(
                          key: _startKey,
                          icon: Icons.play_arrow,
                          label: plan.finished
                              ? 'Хочу ще'
                              : plan.done > 0
                              ? 'Продовжити'
                              : p.hasStudied
                              ? 'Почати'
                              : 'Почати перше заняття',
                          onPressed: () => _start(plan),
                        ),
                        const SizedBox(height: 12),
                        DayCard(
                          key: _levelKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${level.title} · ${level.about}',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 8),
                              _LevelBar(
                                learned: learned / ids.length,
                                known: known / ids.length,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Знайомих слів $known, вивчених $learned '
                                'із ${ids.length}',
                                style: theme.textTheme.bodySmall,
                              ),
                              if (testLevel != null)
                                InkWell(
                                  onTap: () => _push(
                                    LevelTestScreen(
                                      level: testLevel,
                                      audio: widget.audio,
                                      progress: p,
                                    ),
                                  ),
                                  child: Text(
                                    '${testLevel.title} вивчено! '
                                    'Пройди тест вимови →',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                              else if (reward != null && !plan.finished)
                                Text(
                                  'Мета теми: ${lowerFirst(reward)}',
                                  style: theme.textTheme.bodySmall,
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (finishedGroups.isNotEmpty) ...[
                          Container(
                            decoration: BoxDecoration(
                              color: brandLight(context),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: _RewardCarousel(
                              ids: [for (final g in finishedGroups) g.id],
                              titles: {
                                for (final g in finishedGroups) g.id: g.title,
                              },
                              progress: p,
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        Row(
                          children: [
                            _Tile(
                              icon: Icons.forum_outlined,
                              label: 'Діалоги',
                              onTap: () => _push(
                                TalkListScreen(
                                  audio: widget.audio,
                                  progress: p,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            _Tile(
                              key: _selectKey,
                              icon: Icons.checklist,
                              label: 'Вибір теми',
                              onTap: () => _push(
                                SelectScreen(audio: widget.audio, progress: p),
                              ),
                            ),
                            const SizedBox(width: 8),
                            _Tile(
                              icon: Icons.abc,
                              label: 'Букви',
                              onTap: () => _push(
                                LettersScreen(audio: widget.audio, progress: p),
                              ),
                            ),
                            const SizedBox(width: 8),
                            _Tile(
                              icon: Icons.spellcheck,
                              label: 'Без голосу',
                              onTap: () => _quiet(plan),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _today(BuildContext context, DayPlan plan, int day) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          plan.finished ? 'На сьогодні все!' : 'Заняття на сьогодні',
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 2),
        if (plan.finished) ...[
          const SizedBox(height: 4),
          Text('Завтра: ${lowerFirst(tomorrowText(_p))}'),
        ] else ...[
          Text(
            'День $day, приблизно ${countMinutes(plan.minutes)}',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 10),
          DaySteps(plan: plan),
        ],
      ],
    );
  }
}

/// Смужка рівня: темне — вивчені слова, світліше — знайомі.
class _LevelBar extends StatelessWidget {
  const _LevelBar({required this.learned, required this.known});

  final double learned;
  final double known;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Stack(
      children: [
        LinearProgressIndicator(
          value: known,
          minHeight: 8,
          color: color.withValues(alpha: 0.45),
        ),
        LinearProgressIndicator(
          value: learned,
          minHeight: 8,
          color: color,
          backgroundColor: Colors.transparent,
        ),
      ],
    );
  }
}

/// Маленька кнопка додаткового розділу внизу.
class _Tile extends StatelessWidget {
  const _Tile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Expanded(
      child: Material(
        color: cardColor(scheme),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: scheme.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
            child: Column(
              children: [
                Icon(icon, color: scheme.primary),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(label, style: theme.textTheme.labelMedium),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RewardCarousel extends StatefulWidget {
  const _RewardCarousel({
    required this.ids,
    required this.titles,
    required this.progress,
  });

  final List<String> ids;
  final Map<String, String> titles;
  final Progress progress;

  @override
  State<_RewardCarousel> createState() => _RewardCarouselState();
}

class _RewardCarouselState extends State<_RewardCarousel> {
  static const _newHold = Duration(minutes: 3);
  static const _step = Duration(minutes: 1);

  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _showNewOrRotate();
  }

  @override
  void didUpdateWidget(covariant _RewardCarousel old) {
    super.didUpdateWidget(old);
    if (_index >= widget.ids.length) _index = 0;
    _showNewOrRotate();
  }

  void _showNewOrRotate() {
    final seen = widget.progress.seenRewards;
    final fresh = widget.ids.lastIndexWhere((id) => !seen.contains(id));
    if (fresh >= 0) {
      _index = fresh;
      widget.progress.markRewardsSeen(widget.ids);
      _schedule(_newHold);
    } else if (_timer == null) {
      _schedule(_step);
    }
  }

  void _schedule(Duration d) {
    _timer?.cancel();
    _timer = Timer(d, _next);
  }

  void _next() {
    if (!mounted) return;
    setState(() => _index = (_index + 1) % widget.ids.length);
    _schedule(_step);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.ids.isEmpty) return const SizedBox(height: 48);
    final id = widget.ids[_index];
    final reward = rewards[id];
    final count = widget.ids.length;
    return InkWell(
      onTap: count > 1 ? _next : null,
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        height: 48,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Row(
            key: ValueKey(id),
            children: [
              Text(
                '${_index + 1}/$count',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(width: 12),
              Text(reward?.$1 ?? '⭐', style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  reward?.$2 ?? widget.titles[id] ?? id,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Скільки днів поспіль займаєшся: вогник у верхній панелі.
class _StreakChip extends StatelessWidget {
  const _StreakChip({super.key, required this.days, required this.onTap});

  final int days;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Tooltip(
      message: 'Днів поспіль: $days',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.local_fire_department,
                color: days > 0 ? Colors.deepOrange : theme.disabledColor,
              ),
              const SizedBox(width: 2),
              Text('$days', style: theme.textTheme.titleMedium),
            ],
          ),
        ),
      ),
    );
  }
}

class _Menu extends StatefulWidget {
  const _Menu({
    required this.progress,
    required this.audio,
    required this.open,
  });

  final Progress progress;
  final AudioService audio;
  final Future<void> Function(Widget) open;

  @override
  State<_Menu> createState() => _MenuState();
}

class _MenuState extends State<_Menu> {
  final _dictionaryKey = GlobalKey();
  final _lettersKey = GlobalKey();
  final _soundsKey = GlobalKey();
  final _readingKey = GlobalKey();
  final _testKey = GlobalKey();
  final _grammarKey = GlobalKey();
  final _helpKey = GlobalKey();
  final _settingsKey = GlobalKey();
  final _statsKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    // Меню виїжджає чверть секунди: спершу дочекаємось.
    Future<void>.delayed(const Duration(milliseconds: 350), _guide);
  }

  Future<void> _guide() async {
    if (!mounted) return;
    await runGuide(context, widget.progress, GuideSection.menu, [
      GuideStep(
        _dictionaryKey,
        'Словник',
        'Усі слова застосунку. Шукай українською або мовою, яку вчиш.',
      ),
      GuideStep(
        _lettersKey,
        'Букви',
        'Як читаються букви та сполучення, з прикладами.',
      ),
      GuideStep(
        _soundsKey,
        'Тренажер звуків',
        'Схожі слова, які легко сплутати. Учишся чути й вимовляти '
            'різницю.',
      ),
      GuideStep(
        _readingKey,
        'Читання',
        'Короткі тексти. Торкнись слова, щоб побачити переклад.',
      ),
      GuideStep(
        _testKey,
        'Тест вимови',
        'Сім слів і три речення на кожен рівень. Після тесту можна '
            'перейти на рівень вище.',
      ),
      GuideStep(
        _grammarKey,
        'Правила мови',
        'Граматика і вимова простими словами, з прикладами й '
            'озвученням.',
      ),
      GuideStep(
        _helpKey,
        'Як працює навчання',
        'Коли слово вважається вивченим. Тут можна ввімкнути ці '
            'підказки знову.',
      ),
      GuideStep(
        _settingsKey,
        'Налаштування',
        'Світлий чи темний вигляд, перевірка мікрофона, кольори і '
            'копія прогресу.',
      ),
      GuideStep(
        _statsKey,
        'Статистика',
        'Скільки хвилин і слів у тебе за тиждень.',
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final progress = widget.progress;
    final audio = widget.audio;
    void go(Widget screen) {
      Navigator.pop(context);
      widget.open(screen);
    }

    return Drawer(
      child: ListView(
        // Усі рядки одразу: підказки мають знайти й нижні.
        scrollCacheExtent: const ScrollCacheExtent.pixels(2000),
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: brandLight(context)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  brandIcon(context),
                  size: 32,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text('Меню $appName', style: TextStyle(fontSize: 26)),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Профіль'),
            onTap: () => go(ProfileScreen(progress: progress)),
          ),
          ListTile(
            key: _dictionaryKey,
            leading: const Icon(Icons.menu_book_outlined),
            title: const Text('Словник'),
            onTap: () => go(DictionaryScreen(progress: progress, audio: audio)),
          ),
          ListTile(
            key: _lettersKey,
            leading: const Icon(Icons.abc),
            title: const Text('Букви'),
            onTap: () => go(LettersScreen(audio: audio, progress: progress)),
          ),
          if (soundContrasts.isNotEmpty)
            ListTile(
              key: _soundsKey,
              leading: const Icon(Icons.graphic_eq),
              title: const Text('Тренажер звуків'),
              onTap: () =>
                  go(SoundListScreen(audio: audio, progress: progress)),
            ),
          if (readTexts.isNotEmpty)
            ListTile(
              key: _readingKey,
              leading: const Icon(Icons.chrome_reader_mode_outlined),
              title: const Text('Читання'),
              onTap: () =>
                  go(ReadingListScreen(audio: audio, progress: progress)),
            ),
          ListTile(
            key: _testKey,
            leading: const Icon(Icons.record_voice_over_outlined),
            title: const Text('Тест вимови'),
            onTap: () =>
                go(LevelTestListScreen(audio: audio, progress: progress)),
          ),
          ListTile(
            key: _grammarKey,
            leading: const Icon(Icons.rule),
            title: const Text('Правила мови'),
            onTap: () =>
                go(GrammarListScreen(audio: audio, progress: progress)),
          ),
          ListTile(
            key: _helpKey,
            leading: const Icon(Icons.help_outline),
            title: const Text('Як працює навчання'),
            onTap: () => go(RulesScreen(progress: progress)),
          ),
          ListTile(
            key: _settingsKey,
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Налаштування'),
            onTap: () => go(SettingsScreen(progress: progress, audio: audio)),
          ),
          ListTile(
            leading: const Icon(Icons.emoji_events_outlined),
            title: const Text('Досягнення'),
            onTap: () => go(AchievementsScreen(progress: progress)),
          ),
          ListTile(
            key: _statsKey,
            leading: const Icon(Icons.bar_chart),
            title: const Text('Статистика'),
            onTap: () => go(StatsScreen(progress: progress)),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Про додаток'),
            onTap: () {
              final outer = Navigator.of(context).context;
              Navigator.pop(context);
              showAbout(outer);
            },
          ),
        ],
      ),
    );
  }
}
