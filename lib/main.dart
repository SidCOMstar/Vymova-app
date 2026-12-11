import 'package:material_ui/material_ui.dart';

import 'src/audio.dart';
import 'src/lesson.dart';
import 'src/progress.dart';
import 'src/words.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final audio = AudioService();
  await audio.init();
  final progress = await Progress.load();
  runApp(RepeatApp(audio: audio, progress: progress));
}

class RepeatApp extends StatefulWidget {
  const RepeatApp({super.key, required this.audio, required this.progress});

  final AudioService audio;
  final Progress progress;

  @override
  State<RepeatApp> createState() => _RepeatAppState();
}

class _RepeatAppState extends State<RepeatApp> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // Голосові записи не переживають закриття застосунку.
    _lifecycle = AppLifecycleListener(onDetach: widget.audio.clearAll);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    widget.audio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Repeat ↺',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: HomeScreen(audio: widget.audio, progress: widget.progress),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.audio, required this.progress});

  final AudioService audio;
  final Progress progress;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> _open(String title, List<Word> words) async {
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => LessonScreen(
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
    final all = [for (final g in groups) ...g.words];
    final due = all.where((w) => p.isDue(w.id)).toList();
    final learned = p.learnedCount(all.map((w) => w.id));
    return Scaffold(
      appBar: AppBar(title: const Text('Repeat ↺')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Вивчено $learned з ${all.length} слів',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          const Text('Обери час, коли можеш побути сам, щоб не зважати на інших. '
              'Слова без повторення 2–3 дні після строку забуваються.'),
          const SizedBox(height: 16),
          if (due.isNotEmpty)
            Card(
              child: ListTile(
                leading: const Icon(Icons.replay),
                title: Text('Повторити ${due.length} слів'),
                onTap: () => _open('Повторення', due),
              ),
            ),
          for (final g in groups)
            Card(
              child: ListTile(
                title: Text(g.title),
                subtitle: Text(
                    '${p.learnedCount(g.words.map((w) => w.id))} з ${g.words.length} · '
                    '${g.words.map((w) => w.en).join(', ')}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _open(g.title, g.words),
              ),
            ),
        ],
      ),
    );
  }
}
