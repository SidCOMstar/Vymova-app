import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'lesson.dart';
import 'progress.dart';
import 'quiet.dart';
import 'words.dart';

/// Світло-блакитна смуга вгорі та внизу, як на ескізі Ігоря.
const brandBlue = Color(0xFF9AD9EA);

/// Нагорода-можливість за повністю вивчену групу.
const _rewards = {
  'animals': ('🐾', 'Назвеш тварин у зоопарку'),
  'food': ('🍞', 'Купиш хліб і молоко'),
  'colours': ('🎨', 'Опишеш колір речі'),
  'home': ('🏠', 'Покажеш свій дім'),
  'family': ('👨‍👩‍👧', 'Познайомиш із сім\'єю'),
  'actions': ('🏃', 'Розкажеш, що робиш'),
  'city': ('🚌', 'Знайдеш дорогу в місті'),
  'describe': ('✨', 'Опишеш, яке все навколо'),
};

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.audio, required this.progress});

  final AudioService audio;
  final Progress progress;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// null = повторення, інакше id групи.
  String? _choice;

  List<Word> get _all => [for (final g in groups) ...g.words];

  List<Word> get _due =>
      _all.where((w) => widget.progress.isDue(w.id)).toList();

  WordGroup? get _firstUnfinished {
    for (final g in groups) {
      if (g.words.any((w) => !widget.progress.isLearned(w.id))) return g;
    }
    return null;
  }

  Future<void> _start({bool quiet = false}) async {
    final due = _due;
    late final String title;
    late final List<Word> words;
    if (_choice == null && due.isNotEmpty) {
      title = 'Повторення';
      words = due;
    } else {
      final group = groups.firstWhere(
        (g) => g.id == _choice,
        orElse: () => _firstUnfinished ?? groups.first,
      );
      title = group.title;
      words = group.words;
    }
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => quiet
            ? QuietLessonScreen(title: title, words: words)
            : LessonScreen(
                title: title,
                words: words,
                audio: widget.audio,
                progress: widget.progress,
              ),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.progress;
    final theme = Theme.of(context);
    final all = _all;
    final learned = p.learnedCount(all.map((w) => w.id));
    final due = _due;
    final finishedGroups = groups
        .where((g) => g.words.every((w) => p.isLearned(w.id)))
        .toList();
    final nextGroup = _firstUnfinished;
    final selected = _choice == null
        ? (due.isNotEmpty
              ? 'Повторення · ${due.length} слів'
              : 'Наступна група: ${nextGroup?.title ?? groups.first.title}')
        : groups.firstWhere((g) => g.id == _choice).title;

    return Scaffold(
      appBar: AppBar(backgroundColor: brandBlue, title: const Text('Repeat ↺')),
      drawer: _Menu(progress: p, onChanged: () => setState(() {})),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Прогрес
          _Block(
            title: 'Прогрес',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Вивчено $learned з ${all.length} слів',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: learned / all.length,
                  minHeight: 8,
                ),
                const SizedBox(height: 8),
                Text(
                  due.isEmpty
                      ? 'Сьогодні повторювати нічого.'
                      : 'На повторення чекає ${due.length} слів. '
                            'Без повторення 2–3 дні вони забудуться.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Вибір варіантів
          _Block(
            title: 'Що вчимо',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: Text(
                    due.isEmpty
                        ? 'Далі за планом'
                        : 'Повторення (${due.length})',
                  ),
                  selected: _choice == null,
                  onSelected: (_) => setState(() => _choice = null),
                ),
                for (final g in groups)
                  ChoiceChip(
                    label: Text(
                      '${g.title} ${p.learnedCount(g.words.map((w) => w.id))}/${g.words.length}',
                    ),
                    selected: _choice == g.id,
                    onSelected: (_) => setState(() => _choice = g.id),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Початок тренування
          _Block(
            title: 'Тренування',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(selected, style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                const Text(
                  'Обери час, коли можеш побути сам, щоб не зважати на інших.',
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 72,
                  child: FilledButton.icon(
                    onPressed: _start,
                    icon: const Icon(Icons.play_arrow, size: 36),
                    label: Text(
                      'Почати тренування',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => _start(quiet: true),
                  icon: const Icon(Icons.volume_off),
                  label: const Text('Тихий режим: написання і граматика'),
                ),
              ],
            ),
          ),
        ],
      ),
      // Нагороди
      bottomNavigationBar: Container(
        color: brandBlue,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        child: SafeArea(
          top: false,
          child: _Block(
            title: 'Нагороди',
            child: finishedGroups.isEmpty
                ? const SizedBox(
                    height: 56,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Пройди першу групу — і тут з\'явиться перша можливість.',
                      ),
                    ),
                  )
                : _RewardCarousel(
                    ids: [for (final g in finishedGroups) g.id],
                    titles: {for (final g in finishedGroups) g.id: g.title},
                    progress: p,
                  ),
          ),
        ),
      ),
    );
  }
}

/// Одна нагорода за раз у блоці незмінної висоти. Нова нагорода тримається
/// 3 хвилини, далі нагороди змінюються по колу щохвилини або від дотику.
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
    if (widget.ids.isEmpty) return const SizedBox(height: 56);
    final id = widget.ids[_index];
    final reward = _rewards[id];
    final count = widget.ids.length;
    return InkWell(
      onTap: count > 1 ? _next : null,
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        height: 56,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Row(
            key: ValueKey(id),
            children: [
              Text(reward?.$1 ?? '⭐', style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  reward?.$2 ?? widget.titles[id] ?? id,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (count > 1)
                Text(
                  '${_index + 1}/$count',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border.all(color: scheme.primary, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(color: scheme.primary),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _Menu extends StatelessWidget {
  const _Menu({required this.progress, required this.onChanged});

  final Progress progress;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: brandBlue),
            child: Text('Repeat ↺', style: TextStyle(fontSize: 28)),
          ),
          StatefulBuilder(
            builder: (context, setLocal) => SwitchListTile(
              title: const Text('Автозапис після еталону'),
              subtitle: const Text('Запис вмикається сам через 1 секунду'),
              value: progress.autoRecord,
              onChanged: (v) async {
                await progress.setAutoRecord(v);
                setLocal(() {});
                onChanged();
              },
            ),
          ),
          const ListTile(
            leading: Icon(Icons.lock_outline),
            title: Text('Приватність'),
            subtitle: Text(
              'Записи голосу лишаються лише на телефоні і стираються після кожного слова.',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Про застосунок'),
            subtitle: Text(
              'Прототип 0.2 · безкоштовно · відкритий код (GPL-3.0)',
            ),
          ),
        ],
      ),
    );
  }
}
