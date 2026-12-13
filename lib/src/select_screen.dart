import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'letters_screen.dart';
import 'menu_screens.dart' show currentLevel;
import 'progress.dart';
import 'words.dart';

/// Меню вибору слів: пошук і галочки біля груп. Вибір зберігається одразу,
/// екран закривається стрілкою вгорі або кнопкою «назад» телефону.
class SelectScreen extends StatefulWidget {
  const SelectScreen({super.key, required this.audio, required this.progress});

  final AudioService audio;
  final Progress progress;

  @override
  State<SelectScreen> createState() => _SelectScreenState();
}

class _SelectScreenState extends State<SelectScreen> {
  final _search = TextEditingController();
  late Set<String> _selected = widget.progress.selectedGroups;

  bool _matches(WordGroup g, String q) {
    if (q.isEmpty) return true;
    if (g.title.toLowerCase().contains(q)) return true;
    return g.words.any(
      (w) => w.en.toLowerCase().contains(q) || w.uk.toLowerCase().contains(q),
    );
  }

  Future<void> _toggle(String id, bool on) async {
    setState(() {
      _selected = {..._selected};
      on ? _selected.add(id) : _selected.remove(id);
    });
    await widget.progress.setSelectedGroups(_selected);
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.progress;
    final q = _search.text.trim().toLowerCase();
    final shown = groups.where((g) => _matches(g, q)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Меню вибору слів')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: TextField(
                controller: _search,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Група або слово',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  if (q.isEmpty)
                    ListTile(
                      leading: const Icon(Icons.abc),
                      title: const Text('Букви і читання'),
                      subtitle: Text(
                        'Необов\'язково · пройдено ${p.lettersDone.length}/26',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                LettersScreen(audio: widget.audio, progress: p),
                          ),
                        );
                        if (mounted) setState(() {});
                      },
                    ),
                  if (q.isEmpty)
                    CheckboxListTile(
                      value: _selected.isEmpty,
                      onChanged: (_) async {
                        setState(() => _selected = {});
                        await p.setSelectedGroups({});
                      },
                      title: const Text('Далі за планом'),
                      subtitle: Text(
                        'Спершу повторення, потім наступна невивчена група'
                        '${p.startLevel == null ? '' : ' (зараз ${currentLevel(p).title})'}',
                      ),
                    ),
                  if (q.isEmpty && p.startLevel != null)
                    ListTile(
                      leading: const Icon(Icons.undo),
                      title: Text(
                        'Повернутися до плану з ${levels.first.title}',
                      ),
                      subtitle: const Text(
                        'Ти перейшов на вищий рівень після тесту. '
                        'Вивчене не зникне.',
                      ),
                      onTap: () async {
                        await p.setStartLevel(null);
                        if (mounted) setState(() {});
                      },
                    ),
                  const Divider(height: 1),
                  for (final (i, g) in shown.indexed) ...[
                    if (q.isEmpty && (i == 0 || shown[i - 1].level != g.level))
                      _LevelHeader(level: levelById(g.level), progress: p),
                    CheckboxListTile(
                      value: _selected.contains(g.id),
                      onChanged: (v) => _toggle(g.id, v ?? false),
                      title: Text(g.title),
                      subtitle: Text(
                        q.isEmpty
                            ? 'Вивчено ${p.learnedCount(g.words.map((w) => w.id))} з ${g.words.length}'
                            : g.words
                                  .where(
                                    (w) =>
                                        w.en.toLowerCase().contains(q) ||
                                        w.uk.toLowerCase().contains(q),
                                  )
                                  .map((w) => '${w.en} — ${w.uk}')
                                  .join(', '),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LevelHeader extends StatelessWidget {
  const _LevelHeader({required this.level, required this.progress});

  final Level level;
  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final words = [for (final g in groupsOfLevel(level.id)) ...g.words];
    final learned = progress.learnedCount(words.map((w) => w.id));
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${level.title} · ${level.about}',
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          Text('$learned/${words.length}', style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
