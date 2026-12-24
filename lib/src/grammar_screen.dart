import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'edition.dart';
import 'grammar.dart';
import 'progress.dart';
import 'study_time.dart';

/// «Правила мови»: теми за частинами, з відбором за рівнем.
class GrammarListScreen extends StatefulWidget {
  const GrammarListScreen({
    super.key,
    required this.audio,
    required this.progress,
  });

  final AudioService audio;
  final Progress progress;

  @override
  State<GrammarListScreen> createState() => _GrammarListScreenState();
}

class _GrammarListScreenState extends State<GrammarListScreen> {
  static const _levels = ['A1', 'A2', 'B1', 'B2'];

  /// null — усі рівні.
  String? _level;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shown = [
      for (final part in GrammarPart.values)
        for (final t in grammarTopics)
          if (t.part == part && (_level == null || t.level == _level)) t,
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Правила мови')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Як влаштована $langName мова: вимова, правопис, граматика, '
              'часи й особливості. Приклади можна послухати.',
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                for (final l in [null, ..._levels])
                  ChoiceChip(
                    label: Text(l ?? 'Усі'),
                    selected: _level == l,
                    onSelected: (_) => setState(() => _level = l),
                  ),
              ],
            ),
            for (final (i, t) in shown.indexed) ...[
              if (i == 0 || shown[i - 1].part != t.part)
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 16, 4, 4),
                  child: Text(t.part.title, style: theme.textTheme.titleLarge),
                ),
              Card(
                child: ListTile(
                  title: Text(t.title),
                  subtitle: Text(t.titleUk),
                  trailing: Text(t.level),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => GrammarTopicScreen(
                        topics: shown,
                        index: i,
                        audio: widget.audio,
                        progress: widget.progress,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Одна тема: пояснення, таблиці, приклади з озвучкою.
class GrammarTopicScreen extends StatefulWidget {
  const GrammarTopicScreen({
    super.key,
    required this.topics,
    required this.index,
    required this.audio,
    required this.progress,
  });

  /// Теми зі списку: щоб перейти до наступної.
  final List<GrammarTopic> topics;
  final int index;
  final AudioService audio;
  final Progress progress;

  @override
  State<GrammarTopicScreen> createState() => _GrammarTopicScreenState();
}

class _GrammarTopicScreenState extends State<GrammarTopicScreen>
    with StudyTime<GrammarTopicScreen> {
  @override
  Progress? get studyProgress => widget.progress;

  /// Приклад, що зараз звучить.
  GEx? _playing;
  int _playGen = 0;

  @override
  void dispose() {
    _playGen++;
    widget.audio.stopAll();
    super.dispose();
  }

  Future<void> _play(GEx ex) async {
    final gen = ++_playGen;
    if (_playing == ex) {
      setState(() => _playing = null);
      await widget.audio.stopAll();
      return;
    }
    setState(() => _playing = ex);
    await widget.audio.speakReference(ex.text, asset: ex.asset);
    if (mounted && gen == _playGen) setState(() => _playing = null);
  }

  Widget _block(ThemeData theme, GrammarBlock block) {
    final scheme = theme.colorScheme;
    switch (block) {
      case GText(:final text):
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: _Rich(text, style: theme.textTheme.bodyLarge),
        );
      case GTip(:final text):
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: scheme.secondaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.lightbulb_outline, color: scheme.onSecondaryContainer),
              const SizedBox(width: 10),
              Expanded(
                child: _Rich(
                  text,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          ),
        );
      case GTable(:final rows):
        // Вузькі таблиці займають ширину екрана, широкі гортаємо вбік.
        final wide = rows.first.length > 3;
        final table = Table(
          defaultColumnWidth: wide
              ? const IntrinsicColumnWidth(flex: 1)
              : const FlexColumnWidth(),
          border: TableBorder.all(color: scheme.outlineVariant),
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            for (final (i, row) in rows.indexed)
              TableRow(
                decoration: i == 0
                    ? BoxDecoration(color: scheme.surfaceContainerHighest)
                    : null,
                children: [
                  for (final cell in row)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 6,
                      ),
                      child: _Rich(
                        cell,
                        style: i == 0
                            ? theme.textTheme.titleSmall
                            : theme.textTheme.bodyMedium,
                      ),
                    ),
                ],
              ),
          ],
        );
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: !wide
              ? table
              : LayoutBuilder(
                  builder: (context, box) => SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minWidth: box.maxWidth),
                      child: table,
                    ),
                  ),
                ),
        );
      case GEx(:final text, :final uk):
        final on = _playing == block;
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 4),
          leading: Icon(
            on ? Icons.stop_circle_outlined : Icons.volume_up_outlined,
            color: scheme.primary,
          ),
          title: Text(text),
          subtitle: Text(uk),
          onTap: () => _play(block),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final topic = widget.topics[widget.index];
    final next = widget.index + 1 < widget.topics.length
        ? widget.topics[widget.index + 1]
        : null;
    return Scaffold(
      appBar: AppBar(title: Text(topic.titleUk)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(topic.title, style: theme.textTheme.headlineSmall),
            Text(
              '${topic.part.title}, рівень ${topic.level}',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            for (final b in topic.blocks) _block(theme, b),
            if (next != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: FilledButton.tonal(
                  onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) => GrammarTopicScreen(
                        topics: widget.topics,
                        index: widget.index + 1,
                        audio: widget.audio,
                        progress: widget.progress,
                      ),
                    ),
                  ),
                  child: Text('Далі: ${next.titleUk}'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Текст, у якому **зірочки** означають жирний.
class _Rich extends StatelessWidget {
  const _Rich(this.text, {this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Text.rich(
    TextSpan(
      style: style,
      children: [
        for (final (i, s) in text.split('**').indexed)
          TextSpan(
            text: s,
            style: i.isOdd
                ? const TextStyle(fontWeight: FontWeight.bold)
                : null,
          ),
      ],
    ),
  );
}
