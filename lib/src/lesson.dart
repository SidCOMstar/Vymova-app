import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'progress.dart';
import 'words.dart';

const requiredRepeats = 3;

enum _Stage { word, sentence }

enum _Phase { idle, reference, getReady, recording, playback, review }

/// Урок: кожне слово треба вимовити 3 рази, потім сказати його в реченні.
///
/// Цикл одного повтору: еталон → через 1 с сам вмикається запис →
/// запис зупиняється після паузи в мовленні (або кнопкою «Готово») →
/// одразу звучить мій запис і еталон → «Так, звучить» або «Ще раз».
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
  _Phase _phase = _Phase.idle;
  final List<Word> _skipped = [];

  /// Кожен новий цикл збільшує лічильник; старий цикл бачить це і зупиняється.
  int _cycle = 0;
  Completer<void>? _stopRecording;
  StreamSubscription<dynamic>? _amplitudeSub;

  Word get _word => widget.words[_index];
  String get _target => _stage == _Stage.sentence ? _word.sentence : _word.en;

  /// Вбудований запис Kokoro для поточного слова чи речення.
  String get _targetAsset =>
      'assets/audio/${_stage == _Stage.sentence ? 's' : 'w'}_${_word.id}.ogg';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _runCycle());
  }

  bool _alive(int cycle) => mounted && cycle == _cycle;

  void _setPhase(_Phase phase) {
    if (mounted) setState(() => _phase = phase);
  }

  Future<void> _cancelCycle() async {
    _cycle++;
    _stopRecording?.complete();
    _stopRecording = null;
    await _amplitudeSub?.cancel();
    _amplitudeSub = null;
    await widget.audio.stopAll();
    if (_phase == _Phase.recording) await widget.audio.stopRecording();
  }

  /// Еталон, потім (якщо ввімкнено) автоматичний запис.
  Future<void> _runCycle() async {
    await _cancelCycle();
    final cycle = _cycle;
    await widget.audio.deleteLast();
    _setPhase(_Phase.reference);
    await widget.audio.speakReference(_target, asset: _targetAsset);
    if (!_alive(cycle)) return;
    if (!widget.progress.autoRecord) {
      _setPhase(_Phase.idle);
      return;
    }
    _setPhase(_Phase.getReady);
    await Future<void>.delayed(const Duration(seconds: 1));
    if (!_alive(cycle)) return;
    await _record(cycle);
  }

  Future<void> _record(int cycle) async {
    if (!await widget.audio.hasMicPermission()) {
      if (!mounted) return;
      _setPhase(_Phase.idle);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Дозвольте доступ до мікрофона в налаштуваннях.'),
        ),
      );
      return;
    }
    await widget.audio.startRecording();
    if (!_alive(cycle)) {
      await widget.audio.stopRecording();
      return;
    }
    _setPhase(_Phase.recording);

    final stop = Completer<void>();
    _stopRecording = stop;
    final maxDuration = Duration(seconds: _stage == _Stage.sentence ? 8 : 4);
    var heardSpeech = false;
    var silentTicks = 0;
    _amplitudeSub = widget.audio.amplitude().listen((a) {
      if (a.current > -35) {
        heardSpeech = true;
        silentTicks = 0;
      } else if (heardSpeech) {
        silentTicks++;
        // 1,2 с тиші після мовлення — запис закінчено.
        if (silentTicks >= 12 && !stop.isCompleted) stop.complete();
      }
    });
    await Future.any([stop.future, Future<void>.delayed(maxDuration)]);
    await _amplitudeSub?.cancel();
    _amplitudeSub = null;
    _stopRecording = null;
    if (!_alive(cycle)) return;
    await widget.audio.stopRecording();
    await _playback(cycle);
  }

  Future<void> _playback(int cycle) async {
    _setPhase(_Phase.playback);
    await widget.audio.playMineThenReference(_target, asset: _targetAsset);
    if (!_alive(cycle)) return;
    _setPhase(_Phase.review);
  }

  /// Велика кнопка: почати запис, закінчити запис або послухати ще раз.
  Future<void> _mainButton() async {
    switch (_phase) {
      case _Phase.recording:
        final stop = _stopRecording;
        if (stop != null && !stop.isCompleted) stop.complete();
      case _Phase.idle:
      case _Phase.reference:
      case _Phase.getReady:
        await _cancelCycle();
        await _record(_cycle);
      case _Phase.review:
      case _Phase.playback:
        await _cancelCycle();
        await _playback(_cycle);
    }
  }

  Future<void> _accept() async {
    await _cancelCycle();
    await widget.audio.deleteLast();
    if (_stage == _Stage.word) {
      _repeats++;
      if (_repeats >= requiredRepeats) {
        setState(() => _stage = _Stage.sentence);
      } else {
        setState(() {});
      }
      await _runCycle();
      return;
    }
    await widget.progress.markLearned(_word.id);
    await _next();
  }

  Future<void> _cantSpeakNow() async {
    await _cancelCycle();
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
          content: Text(
            _skipped.isEmpty
                ? 'Усі слова вимовлені. Повторення завтра.'
                : 'Без вимови лишилося: ${_skipped.map((w) => w.en).join(', ')}. '
                      'Вони не зараховані — повернись до них, коли зможеш говорити.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Добре'),
            ),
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
    });
    await _runCycle();
  }

  @override
  void dispose() {
    _cancelCycle();
    widget.audio.deleteLast();
    super.dispose();
  }

  String get _status => switch (_phase) {
    _Phase.reference => 'Слухай еталон…',
    _Phase.getReady => 'Приготуйся…',
    _Phase.recording => 'Говори! Запис зупиниться сам після паузи',
    _Phase.playback => 'Твій запис, потім еталон',
    _Phase.review => 'Звучить як еталон?',
    _Phase.idle => 'Натисни мікрофон і говори',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final word = _word;
    final isSentence = _stage == _Stage.sentence;
    final (IconData mainIcon, String mainLabel) = switch (_phase) {
      _Phase.recording => (Icons.stop, 'Готово'),
      _Phase.review || _Phase.playback => (Icons.replay, 'Послухати ще'),
      _ => (Icons.mic, 'Говорити'),
    };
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
                value:
                    (_index + (isSentence ? 0.75 : _repeats / 4)) /
                    widget.words.length,
              ),
              const SizedBox(height: 32),
              if (!isSentence) ...[
                Text(
                  word.en,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.displayMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  word.ipa,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  word.uk,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium,
                ),
              ] else ...[
                Text(
                  'Тепер у реченні',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  word.sentence,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  word.sentenceUk,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium,
                ),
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
                Text(
                  'Повтори: $_repeats з $requiredRepeats',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium,
                ),
              const SizedBox(height: 8),
              Text(
                _status,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _RoundButton(
                    icon: Icons.volume_up,
                    label: 'Еталон',
                    onPressed: _phase == _Phase.recording
                        ? null
                        : () async {
                            await _cancelCycle();
                            _setPhase(_Phase.idle);
                            await widget.audio.speakReference(_target, asset: _targetAsset);
                          },
                  ),
                  _RoundButton(
                    icon: mainIcon,
                    label: mainLabel,
                    big: true,
                    active: _phase == _Phase.recording,
                    onPressed: _mainButton,
                  ),
                  _RoundButton(
                    icon: Icons.skip_next,
                    label: 'Не можу\nговорити',
                    onPressed: _cantSpeakNow,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _phase == _Phase.review ? _runCycle : null,
                      child: const Text('Ще раз'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: _phase == _Phase.review ? _accept : null,
                      child: const Text('Так, звучить'),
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

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.big = false,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool big;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final size = big ? 88.0 : 60.0;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: active
              ? IconButton.filled(
                  onPressed: onPressed,
                  iconSize: 44,
                  style: IconButton.styleFrom(backgroundColor: scheme.error),
                  icon: Icon(icon),
                )
              : IconButton.filledTonal(
                  onPressed: onPressed,
                  iconSize: big ? 44 : 28,
                  icon: Icon(icon),
                ),
        ),
        const SizedBox(height: 6),
        Text(label, textAlign: TextAlign.center),
      ],
    );
  }
}
