import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'progress.dart';
import 'words.dart';

const requiredRepeats = 3;

enum _Stage { word, sentence, done }

/// Урок: кожне слово треба вимовити 3 рази, потім сказати його в реченні.
class LessonScreen extends StatefulWidget {
  const LessonScreen({
    super.key,
    required this.title,
    required this.words,
    required this.audio,
    required this.progress,
  });

  final String title;
  final List<Word> words;
  final AudioService audio;
  final Progress progress;

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  int _index = 0;
  _Stage _stage = _Stage.word;
  int _repeats = 0;
  bool _recording = false;
  bool _hasRecording = false;
  final List<Word> _skipped = [];

  Word get _word => widget.words[_index];
  String get _target =>
      _stage == _Stage.sentence ? _word.sentence : _word.en;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _playReference());
  }

  Future<void> _playReference() => widget.audio.speakReference(_target);

  Future<void> _toggleRecording() async {
    if (_recording) {
      await widget.audio.stopRecording();
      setState(() {
        _recording = false;
        _hasRecording = true;
      });
      await widget.audio.playBoth(_target);
      return;
    }
    if (!await widget.audio.hasMicPermission()) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Дозвольте доступ до мікрофона в налаштуваннях.')));
      return;
    }
    await widget.audio.startRecording();
    setState(() => _recording = true);
  }

  Future<void> _accept() async {
    await widget.audio.deleteLast();
    setState(() {
      _hasRecording = false;
      if (_stage == _Stage.word) {
        _repeats++;
        if (_repeats >= requiredRepeats) _stage = _Stage.sentence;
      } else {
        _stage = _Stage.done;
      }
    });
    if (_stage == _Stage.done) {
      await widget.progress.markLearned(_word.id);
      await _next();
    } else if (_repeats == requiredRepeats && _stage == _Stage.sentence) {
      await _playReference();
    }
  }

  Future<void> _retry() async {
    await widget.audio.deleteLast();
    setState(() => _hasRecording = false);
    await _playReference();
  }

  Future<void> _cantSpeakNow() async {
    _skipped.add(_word);
    await _next();
  }

  Future<void> _next() async {
    await widget.audio.deleteLast();
    if (_index + 1 >= widget.words.length) {
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Групу пройдено ↺'),
          content: Text(_skipped.isEmpty
              ? 'Усі слова вимовлені. Повторення завтра.'
              : 'Без вимови лишилося: ${_skipped.map((w) => w.en).join(', ')}. '
                  'Вони не зараховані — повернись до них, коли зможеш говорити.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Добре')),
          ],
        ),
      );
      if (mounted) Navigator.pop(context);
      return;
    }
    setState(() {
      _index++;
      _stage = _Stage.word;
      _repeats = 0;
      _hasRecording = false;
    });
    await _playReference();
  }

  @override
  void dispose() {
    widget.audio.deleteLast();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final word = _word;
    final isSentence = _stage == _Stage.sentence;
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.title} · ${_index + 1}/${widget.words.length}'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(
                  value: (_index + (isSentence ? 0.75 : _repeats / 4)) /
                      widget.words.length),
              const SizedBox(height: 32),
              if (!isSentence) ...[
                Text(word.en,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.displayMedium),
                const SizedBox(height: 8),
                Text(word.ipa,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(word.uk,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium),
              ] else ...[
                Text('Тепер у реченні',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelLarge),
                const SizedBox(height: 12),
                Text(word.sentence,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium),
                const SizedBox(height: 8),
                Text(word.sentenceUk,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium),
              ],
              if (word.tip != null) ...[
                const SizedBox(height: 20),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text('Підказка: ${word.tip}'),
                  ),
                ),
              ],
              const Spacer(),
              if (!isSentence)
                Text('Повтори: $_repeats з $requiredRepeats',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _RoundButton(
                    icon: Icons.volume_up,
                    label: 'Еталон',
                    onPressed: _recording ? null : _playReference,
                  ),
                  _RoundButton(
                    icon: _recording ? Icons.stop : Icons.mic,
                    label: _recording ? 'Стоп' : 'Говори',
                    big: true,
                    onPressed: _toggleRecording,
                  ),
                  _RoundButton(
                    icon: Icons.person,
                    label: 'Мій запис',
                    onPressed: _hasRecording && !_recording
                        ? widget.audio.playLast
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (_hasRecording && !_recording) ...[
                Text('Порівняй на слух: звучить як еталон?',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                          onPressed: _retry, child: const Text('Ще раз')),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                          onPressed: _accept,
                          child: const Text('Так, звучить')),
                    ),
                  ],
                ),
              ] else
                TextButton(
                  onPressed: _recording ? null : _cantSpeakNow,
                  child: const Text('Зараз не можу говорити'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.big = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool big;

  @override
  Widget build(BuildContext context) {
    final size = big ? 88.0 : 60.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: IconButton.filledTonal(
            onPressed: onPressed,
            iconSize: big ? 44 : 28,
            icon: Icon(icon),
          ),
        ),
        const SizedBox(height: 6),
        Text(label),
      ],
    );
  }
}
