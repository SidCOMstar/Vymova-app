import 'package:material_ui/material_ui.dart';

import 'src/audio.dart';
import 'src/home.dart';
import 'src/progress.dart';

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
      theme: ThemeData(colorSchemeSeed: const Color(0xFF3B44C8)),
      home: HomeScreen(audio: widget.audio, progress: widget.progress),
    );
  }
}
