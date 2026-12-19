import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'letters.dart';
import 'progress.dart';
import 'study_time.dart';

/// Необов'язковий розділ: як читаються букви. Від A до Z по черзі.
class LettersScreen extends StatefulWidget {
  const LettersScreen({super.key, required this.audio, required this.progress});

  final AudioService audio;
  final Progress progress;

  @override
  State<LettersScreen> createState() => _LettersScreenState();
}

class _LettersScreenState extends State<LettersScreen> {
  int get _nextIndex {
    final done = widget.progress.lettersDone;
    final i = letters.indexWhere((l) => !done.contains(l.char));
    return i < 0 ? 0 : i;
  }

  Future<void> _open(int index) async {
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => LetterScreen(
          index: index,
          audio: widget.audio,
          progress: widget.progress,
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final done = widget.progress.lettersDone;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('Букви · ${done.length}/${letters.length}')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Необов\'язковий розділ. Для кожної букви: як вона називається '
                'і як читається в словах, з правилом і транскрипцією.',
              ),
              const SizedBox(height: 12),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 6,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  children: [
                    for (var i = 0; i < letters.length; i++)
                      _LetterTile(
                        char: letters[i].char,
                        done: done.contains(letters[i].char),
                        onTap: () => _open(i),
                      ),
                  ],
                ),
              ),
              SizedBox(
                height: 56,
                child: FilledButton.icon(
                  onPressed: () => _open(_nextIndex),
                  icon: const Icon(Icons.play_arrow),
                  label: Text(
                    done.isEmpty
                        ? 'Почати з букви A'
                        : 'Продовжити: ${letters[_nextIndex].char}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LetterTile extends StatelessWidget {
  const _LetterTile({
    required this.char,
    required this.done,
    required this.onTap,
  });

  final String char;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: done ? scheme.primaryContainer : scheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Stack(
          children: [
            Center(
              child: Text(char, style: Theme.of(context).textTheme.titleLarge),
            ),
            if (done)
              const Positioned(
                right: 2,
                top: 2,
                child: Icon(Icons.check, size: 14),
              ),
          ],
        ),
      ),
    );
  }
}

/// Одна буква: звуки по черзі. Для кожного звуку правило, транскрипція
/// і група слів, яку треба прочитати вголос.
class LetterScreen extends StatefulWidget {
  const LetterScreen({
    super.key,
    required this.index,
    required this.audio,
    required this.progress,
  });

  final int index;
  final AudioService audio;
  final Progress progress;

  @override
  State<LetterScreen> createState() => _LetterScreenState();
}

enum _RecState { idle, recording, playing }

class _LetterScreenState extends State<LetterScreen>
    with StudyTime<LetterScreen> {
  @override
  Progress? get studyProgress => widget.progress;

  int _sound = 0;
  _RecState _rec = _RecState.idle;
  bool _hasRecording = false;
  Completer<void>? _stop;
  StreamSubscription<dynamic>? _amp;

  Letter get _letter => letters[widget.index];

  @override
  void initState() {
    super.initState();
    widget.audio.hidden.addListener(_onHidden);
  }

  /// Застосунок згорнули: запис закінчуємо (сервіс уже вимкнув мікрофон).
  void _onHidden() {
    final s = _stop;
    if (widget.audio.hidden.value && s != null && !s.isCompleted) s.complete();
  }

  Future<void> _play(LetterWord w) async {
    if (_rec == _RecState.recording) return;
    await widget.audio.speakReference(w.en, asset: w.asset);
  }

  Future<void> _playAll() async {
    for (final w in _letter.sounds[_sound].words) {
      if (!mounted || _rec == _RecState.recording) return;
      await _play(w);
      await Future<void>.delayed(const Duration(milliseconds: 400));
    }
  }

  Future<void> _record() async {
    if (_rec == _RecState.recording) {
      final s = _stop;
      if (s != null && !s.isCompleted) s.complete();
      return;
    }
    if (!await widget.audio.hasMicPermission()) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Дозвольте доступ до мікрофона в налаштуваннях.'),
        ),
      );
      return;
    }
    await widget.audio.startRecording();
    setState(() => _rec = _RecState.recording);
    final stop = Completer<void>();
    _stop = stop;
    var heard = false;
    var silent = 0;
    _amp = widget.audio.amplitude().listen((a) {
      if (a.current > -35) {
        heard = true;
        silent = 0;
      } else if (heard && ++silent >= 20 && !stop.isCompleted) {
        stop.complete(); // 2 с тиші після читання
      }
    });
    await Future.any([
      stop.future,
      Future<void>.delayed(const Duration(seconds: 15)),
    ]);
    await _amp?.cancel();
    _amp = null;
    _stop = null;
    final path = await widget.audio.stopRecording();
    if (!mounted) return;
    if (path == null) {
      setState(() => _rec = _RecState.idle);
      return;
    }
    setState(() {
      _rec = _RecState.playing;
      _hasRecording = true;
    });
    await widget.audio.playLast();
    if (mounted) setState(() => _rec = _RecState.idle);
  }

  Future<void> _listenMine() async {
    setState(() => _rec = _RecState.playing);
    await widget.audio.playLast();
    if (mounted) setState(() => _rec = _RecState.idle);
  }

  Future<void> _next() async {
    await widget.audio.stopAll();
    await widget.audio.deleteLast();
    if (_sound + 1 < _letter.sounds.length) {
      setState(() {
        _sound++;
        _hasRecording = false;
      });
      return;
    }
    await widget.progress.markLetterDone(_letter.char);
    if (!mounted) return;
    final next = widget.index + 1;
    if (next >= letters.length) {
      Navigator.pop(context);
      return;
    }
    await Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(
        builder: (_) => LetterScreen(
          index: next,
          audio: widget.audio,
          progress: widget.progress,
        ),
      ),
    );
  }

  @override
  void dispose() {
    widget.audio.hidden.removeListener(_onHidden);
    _stop?.complete();
    _amp?.cancel();
    widget.audio.stopAll();
    widget.audio.deleteLast();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final letter = _letter;
    final sound = letter.sounds[_sound];
    final last = _sound + 1 == letter.sounds.length;
    final recording = _rec == _RecState.recording;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Буква ${letter.char} · ${widget.index + 1}/${letters.length}',
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${letter.char} ${letter.char.toLowerCase()}',
                textAlign: TextAlign.center,
                style: theme.textTheme.displaySmall,
              ),
              Text(
                'назва ${letter.name} · звук ${_sound + 1} з ${letter.sounds.length}',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleSmall,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          sound.ipa,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(sound.rule, style: theme.textTheme.bodyLarge),
                        const SizedBox(height: 8),
                        Expanded(
                          child: ListView(
                            children: [
                              for (final w in sound.words)
                                ListTile(
                                  dense: true,
                                  title: Text(
                                    w.en,
                                    style: theme.textTheme.titleLarge,
                                  ),
                                  subtitle: Text(w.ipa),
                                  trailing: const Icon(Icons.volume_up),
                                  onTap: () => _play(w),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                recording
                    ? 'Читай слова вголос по черзі. Запис зупиниться сам після паузи.'
                    : 'Послухай слова, потім прочитай їх вголос.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _rec == _RecState.idle ? _playAll : null,
                      icon: const Icon(Icons.volume_up),
                      label: const Text('Усі слова'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _rec == _RecState.playing ? null : _record,
                      style: recording
                          ? FilledButton.styleFrom(
                              backgroundColor: theme.colorScheme.error,
                            )
                          : null,
                      icon: Icon(recording ? Icons.stop : Icons.mic),
                      label: Text(recording ? 'Готово' : 'Прочитати'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _hasRecording && _rec == _RecState.idle
                          ? _listenMine
                          : null,
                      icon: const Icon(Icons.hearing),
                      label: const Text('Мій запис'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.tonal(
                      onPressed: recording ? null : _next,
                      child: Text(last ? 'Букву пройдено' : 'Далі'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
