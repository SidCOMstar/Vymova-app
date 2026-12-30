import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'daily.dart';
import 'landmark.dart' show cardColor;
import 'lesson.dart';
import 'menu_screens.dart' show allWords, groupFinished, rewards;
import 'progress.dart';
import 'talk_screen.dart';
import 'themes.dart';
import 'words.dart';

/// Веде через «Заняття на сьогодні»: крок → «Далі» → крок → «На сьогодні все».
/// Вийти можна будь-коли: пройдені кроки збережено.
class DayScreen extends StatefulWidget {
  const DayScreen({
    super.key,
    required this.plan,
    required this.audio,
    required this.progress,
  });

  final DayPlan plan;
  final AudioService audio;
  final Progress progress;

  @override
  State<DayScreen> createState() => _DayScreenState();
}

class _DayScreenState extends State<DayScreen> {
  late DayPlan _plan = widget.plan;
  bool _between = false;
  List<Word> _skipped = const [];

  /// Номер заняття: «Хочу ще» починає нове з новими екранами.
  int _round = 0;

  Progress get _p => widget.progress;

  @override
  void initState() {
    super.initState();
    unawaited(savePlan(_p, _plan));
  }

  Future<void> _done([List<Word> skipped = const []]) async {
    final next = await finishStep(_p, _plan);
    if (!mounted) return;
    setState(() {
      _plan = next;
      _skipped = skipped;
      _between = true;
    });
  }

  Future<void> _more() async {
    final plan = buildPlan(_p);
    await savePlan(_p, plan);
    if (!mounted) return;
    setState(() {
      _plan = plan;
      _between = false;
      _round++;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_plan.finished) return _finish(context);
    if (_between) return _next(context);
    final step = _plan.steps[_plan.done];
    final key = ValueKey((_round, _plan.done));
    if (step.kind == StepKind.talk) {
      return TalkScreen(
        key: key,
        talk: step.talk!,
        audio: widget.audio,
        progress: _p,
        onDone: _done,
      );
    }
    return LessonScreen(
      key: key,
      title: step.title,
      words: step.words,
      audio: widget.audio,
      progress: _p,
      mode: switch (step.kind) {
        StepKind.recall => LessonMode.recall,
        StepKind.sentences => LessonMode.sentences,
        _ => LessonMode.learn,
      },
      groupId: step.group?.id,
      onDone: _done,
    );
  }

  /// Слова, які пропустили, бо не могли говорити.
  Widget _skippedNote() => _skipped.isEmpty
      ? const SizedBox()
      : Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Text(
            'Без вимови лишилося: ${_skipped.map((w) => w.en).join(', ')}. '
            'Нічого страшного: ми повернемося до них наступного разу.',
          ),
        );

  /// Між кроками: що вже зроблено і що далі.
  Widget _next(BuildContext context) {
    final theme = Theme.of(context);
    final step = _plan.steps[_plan.done];
    return _Page(
      title: 'Заняття · ${_plan.done} з ${_plan.steps.length}',
      content: [
        Text(
          'Чудово, є!',
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        DayCard(child: DaySteps(plan: _plan)),
        _skippedNote(),
      ],
      buttons: [
        BigButton(
          label: switch (step.kind) {
            StepKind.recall => 'Далі: згадати слова',
            StepKind.learn => 'Далі: нові слова',
            StepKind.sentences => 'Далі: речення',
            StepKind.talk =>
              step.talk!.isDialogue ? 'Далі: діалог' : 'Далі: речення',
          },
          onPressed: () => setState(() => _between = false),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Продовжу пізніше'),
        ),
      ],
    );
  }

  /// Нагороди, відкриті цим заняттям.
  late List<String> _fresh = const [];
  int _freshFor = -1;

  Widget _finish(BuildContext context) {
    final theme = Theme.of(context);
    if (_freshFor != _round) {
      _freshFor = _round;
      final seen = _p.seenRewards;
      _fresh = [
        for (final g in groups)
          if (!seen.contains(g.id) && groupFinished(_p, g))
            rewards[g.id]?.$2 ?? g.title,
      ];
    }
    final ids = [for (final w in allWords) w.id];
    final learned = _p.learnedCount(ids);
    final known = ids.where(_p.isStarted).length;
    return _Page(
      title: 'Заняття',
      content: [
        Icon(Icons.check_circle_outline, size: 72, color: goodColor(context)),
        Text(
          'На сьогодні все!',
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        DayCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Знайомих слів: $known, вивчених: $learned',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              if (_fresh.isEmpty)
                const Text(
                  'Слово вивчене, коли його вимовлено '
                  '${Progress.daysToLearn} різні дні.',
                )
              else
                Text(
                  _fresh.length == 1
                      ? 'Нова нагорода: ${lowerFirst(_fresh.first)}.'
                      : 'Нових нагород: ${_fresh.length}. '
                            'Остання: ${lowerFirst(_fresh.last)}.',
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        TomorrowCard(progress: _p),
        _skippedNote(),
      ],
      buttons: [
        BigButton(label: 'Готово', onPressed: () => Navigator.pop(context)),
        TextButton(onPressed: _more, child: const Text('Хочу ще')),
      ],
    );
  }
}

/// Екран заняття: вміст посередині, кнопки внизу. На малому екрані гортається.
class _Page extends StatelessWidget {
  const _Page({
    required this.title,
    required this.content,
    required this.buttons,
  });

  final String title;
  final List<Widget> content;
  final List<Widget> buttons;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title), backgroundColor: brandLight(context)),
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: content,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ...buttons,
          ],
        ),
      ),
    ),
  );
}

class BigButton extends StatelessWidget {
  const BigButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final icon = this.icon;
    final theme = Theme.of(context);
    return SizedBox(
      height: 60,
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 32),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DayCard extends StatelessWidget {
  const DayCard({super.key, required this.child, this.strong = false});

  final Widget child;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: cardColor(scheme),
        border: strong
            ? Border.all(color: scheme.primary, width: 1.5)
            : Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(14),
      child: child,
    );
  }
}

/// Кроки заняття: пройдені з галочкою.
class DaySteps extends StatelessWidget {
  const DaySteps({super.key, required this.plan});

  final DayPlan plan;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      children: [
        for (final (i, s) in plan.steps.indexed) ...[
          if (i > 0) const Divider(height: 14),
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: i < plan.done
                    ? goodColor(context)
                    : scheme.primaryContainer,
                child: Icon(
                  i < plan.done
                      ? Icons.check
                      : switch (s.kind) {
                          StepKind.recall => Icons.history,
                          StepKind.learn => Icons.add_circle_outline,
                          StepKind.sentences => Icons.short_text,
                          StepKind.talk =>
                            s.talk!.isDialogue
                                ? Icons.forum_outlined
                                : Icons.short_text,
                        },
                  size: 22,
                  color: i < plan.done
                      ? scheme.surface
                      : scheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall,
                    ),
                    Text(
                      s.about,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class TomorrowCard extends StatelessWidget {
  const TomorrowCard({super.key, required this.progress});

  final Progress progress;

  @override
  Widget build(BuildContext context) => DayCard(
    strong: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Завтра', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(tomorrowText(progress)),
      ],
    ),
  );
}
