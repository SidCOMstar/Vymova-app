import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'lesson.dart' show HeardLine, RoundButton;
import 'pron_score.dart';
import 'progress.dart';
import 'reading.dart';
import 'study_time.dart';
import 'words.dart';

/// Розділ «Читання»: список текстів за рівнями.
class ReadingListScreen extends StatefulWidget {
  const ReadingListScreen({
    super.key,
    required this.audio,
    required this.progress,
  });

  final AudioService audio;
  final Progress progress;

  @override
  State<ReadingListScreen> createState() => _ReadingListScreenState();
}

class _ReadingListScreenState extends State<ReadingListScreen> {
  Future<void> _open(Widget screen) async {
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => screen));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final saved = widget.progress.savedWords.length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Читання'),
        actions: [
          IconButton(
            tooltip: 'Мої слова',
            icon: Badge(
              isLabelVisible: saved > 0,
              label: Text('$saved'),
              child: const Icon(Icons.bookmarks_outlined),
            ),
            onPressed: () => _open(
              SavedWordsScreen(audio: widget.audio, progress: widget.progress),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Короткі тексти, схожі на справжню документацію: '
                  'інструкції, README, документацію API і ШІ.\n\n'
                  'Торкнись будь-якого слова, щоб побачити переклад і '
                  'транскрипцію. Кожне речення можна послухати, '
                  'перекласти і прочитати вголос. У кінці кілька питань.',
                  style: theme.textTheme.bodyLarge,
                ),
              ),
            ),
            for (final level in levels)
              if (readTexts.any((t) => t.level == level.id)) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 16, 4, 4),
                  child: Text(level.title, style: theme.textTheme.titleLarge),
                ),
                for (final text in readTexts.where((t) => t.level == level.id))
                  _TextTile(
                    text: text,
                    best: widget.progress.readBest(text.id),
                    onTap: () => _open(
                      ReadingScreen(
                        text: text,
                        audio: widget.audio,
                        progress: widget.progress,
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

class _TextTile extends StatelessWidget {
  const _TextTile({
    required this.text,
    required this.best,
    required this.onTap,
  });

  final ReadText text;
  final int? best;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final b = best;
    return Card(
      child: ListTile(
        leading: Icon(
          b == null ? Icons.article_outlined : Icons.check_circle,
          color: b == null ? scheme.primary : Colors.green.shade700,
        ),
        title: Text(text.title),
        subtitle: Text('${text.titleUk}\n${text.kind}'),
        isThreeLine: true,
        trailing: b == null ? null : Text('$b%'),
        onTap: onTap,
      ),
    );
  }
}

/// Один текст: речення з перекладом дотиком, озвучкою і питаннями.
class ReadingScreen extends StatefulWidget {
  const ReadingScreen({
    super.key,
    required this.text,
    required this.audio,
    required this.progress,
  });

  final ReadText text;
  final AudioService audio;
  final Progress progress;

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen>
    with StudyTime<ReadingScreen> {
  @override
  Progress? get studyProgress => widget.progress;

  late final List<List<ReadToken>> _tokens = [
    for (final l in widget.text.lines) tokenize(l.en),
  ];
  final _shown = <int>{};
  bool _allShown = false;
  int? _playing;
  int _playGen = 0;
  bool _playingAll = false;
  late final List<int?> _answers = List.filled(widget.text.quiz.length, null);

  /// Застосунок згорнули: читання вголос зупиняємо.
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onHide: () {
      if (_playing != null) _stop();
    },
  );

  @override
  void initState() {
    super.initState();
    _lifecycle;
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _playGen++;
    widget.audio.stopAll();
    super.dispose();
  }

  Future<void> _stop() async {
    _playGen++;
    if (mounted) {
      setState(() {
        _playing = null;
        _playingAll = false;
      });
    }
    await widget.audio.stopAll();
  }

  Future<void> _play(int from, {bool all = false}) async {
    final gen = ++_playGen;
    setState(() => _playingAll = all);
    final lines = widget.text.lines;
    for (var i = from; i < (all ? lines.length : from + 1); i++) {
      if (!mounted || gen != _playGen) return;
      setState(() => _playing = i);
      await widget.audio.speakReference(
        lines[i].en,
        asset: readLineAsset(lines[i].id),
      );
      if (gen != _playGen) return;
      if (all) await Future<void>.delayed(const Duration(milliseconds: 350));
    }
    if (mounted && gen == _playGen) {
      setState(() {
        _playing = null;
        _playingAll = false;
      });
    }
  }

  Future<void> _tapWord(ReadToken token) async {
    await _stop();
    if (!mounted) return;
    final entry = lookupWord(token.text);
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => _WordSheet(
        raw: token.text,
        entry: entry,
        audio: widget.audio,
        progress: widget.progress,
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _readAloud(ReadLine line) async {
    await _stop();
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _ReadAloudSheet(
        line: line,
        audio: widget.audio,
        progress: widget.progress,
      ),
    );
  }

  void _answer(int q, int option) {
    if (_answers[q] != null) return;
    setState(() => _answers[q] = option);
    if (_answers.every((a) => a != null)) {
      final quiz = widget.text.quiz;
      var right = 0;
      for (var i = 0; i < quiz.length; i++) {
        if (_answers[i] == quiz[i].answer) right++;
      }
      widget.progress.saveReadBest(
        widget.text.id,
        (right * 100 / quiz.length).round(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = widget.text;
    return Scaffold(
      appBar: AppBar(
        title: Text(text.titleUk),
        actions: [
          IconButton(
            tooltip: _allShown ? 'Сховати переклад' : 'Показати весь переклад',
            icon: Icon(_allShown ? Icons.translate : Icons.g_translate),
            onPressed: () => setState(() {
              _allShown = !_allShown;
              _shown.clear();
            }),
          ),
          IconButton(
            tooltip: _playingAll ? 'Зупинити' : 'Слухати весь текст',
            icon: Icon(_playingAll ? Icons.stop : Icons.play_arrow),
            onPressed: () => _playingAll ? _stop() : _play(0, all: true),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            Text(
              '${levelById(text.level).title} · ${text.kind}',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(text.title, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text(
              'Торкнись слова, щоб побачити переклад',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < text.lines.length; i++)
              _LineCard(
                line: text.lines[i],
                tokens: _tokens[i],
                playing: _playing == i,
                showUk: _allShown || _shown.contains(i),
                onWord: _tapWord,
                onPlay: () => _playing == i ? _stop() : _play(i),
                onTranslate: () => setState(() {
                  if (_allShown) {
                    _allShown = false;
                    _shown
                      ..addAll(List.generate(text.lines.length, (k) => k))
                      ..remove(i);
                  } else if (!_shown.remove(i)) {
                    _shown.add(i);
                  }
                }),
                onSay: () => _readAloud(text.lines[i]),
              ),
            const SizedBox(height: 16),
            Text('Перевір себе', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            for (var q = 0; q < text.quiz.length; q++)
              _QuizCard(
                quiz: text.quiz[q],
                chosen: _answers[q],
                onChoose: (o) => _answer(q, o),
              ),
            if (_answers.every((a) => a != null)) _quizSummary(context),
          ],
        ),
      ),
    );
  }

  Widget _quizSummary(BuildContext context) {
    final quiz = widget.text.quiz;
    var right = 0;
    for (var i = 0; i < quiz.length; i++) {
      if (_answers[i] == quiz[i].answer) right++;
    }
    final all = right == quiz.length;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            all
                ? 'Усе правильно! Текст прочитано 🎉'
                : 'Правильно $right з ${quiz.length}. Перечитай текст і спробуй ще раз.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (!all)
            TextButton(
              onPressed: () =>
                  setState(() => _answers.fillRange(0, _answers.length, null)),
              child: const Text('Відповісти ще раз'),
            ),
        ],
      ),
    );
  }
}

class _LineCard extends StatelessWidget {
  const _LineCard({
    required this.line,
    required this.tokens,
    required this.playing,
    required this.showUk,
    required this.onWord,
    required this.onPlay,
    required this.onTranslate,
    required this.onSay,
  });

  final ReadLine line;
  final List<ReadToken> tokens;
  final bool playing;
  final bool showUk;
  final void Function(ReadToken) onWord;
  final VoidCallback onPlay;
  final VoidCallback onTranslate;
  final VoidCallback onSay;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final style = theme.textTheme.titleLarge?.copyWith(
      fontWeight: FontWeight.w400,
      height: 1.4,
    );
    return Card(
      color: playing ? scheme.primaryContainer : null,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 4, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              children: [
                for (var k = 0; k < tokens.length; k++)
                  _token(
                    tokens[k],
                    k + 1 < tokens.length && tokens[k + 1].isWord,
                    style,
                  ),
              ],
            ),
            if (showUk)
              Padding(
                padding: const EdgeInsets.only(top: 6, right: 8),
                child: Text(
                  line.uk,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  tooltip: 'Слухати',
                  icon: Icon(playing ? Icons.stop : Icons.volume_up_outlined),
                  onPressed: onPlay,
                ),
                IconButton(
                  tooltip: 'Переклад речення',
                  icon: Icon(
                    Icons.translate,
                    color: showUk ? scheme.primary : null,
                  ),
                  onPressed: onTranslate,
                ),
                IconButton(
                  tooltip: 'Прочитати вголос',
                  icon: const Icon(Icons.mic_none),
                  onPressed: onSay,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _token(ReadToken t, bool spaceAfter, TextStyle? style) {
    // Пробіл ставимо після слова, якщо далі слово; після розділового
    // знака теж, крім відкритих лапок і дужок.
    final gap = t.isWord ? spaceAfter : !RegExp(r'[«“(\[]$').hasMatch(t.text);
    final label = Text(gap ? '${t.text} ' : t.text, style: style);
    if (!t.isWord) return label;
    return InkWell(
      borderRadius: BorderRadius.circular(4),
      onTap: () => onWord(t),
      child: label,
    );
  }
}

class _QuizCard extends StatelessWidget {
  const _QuizCard({
    required this.quiz,
    required this.chosen,
    required this.onChoose,
  });

  final ReadQuiz quiz;
  final int? chosen;
  final void Function(int) onChoose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(quiz.question, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            for (var o = 0; o < quiz.options.length; o++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: _option(context, o),
              ),
          ],
        ),
      ),
    );
  }

  Widget _option(BuildContext context, int o) {
    final c = chosen;
    final right = o == quiz.answer;
    Color? color;
    IconData? icon;
    if (c != null && right) {
      color = Colors.green.shade700;
      icon = Icons.check_circle;
    } else if (c == o) {
      color = Theme.of(context).colorScheme.error;
      icon = Icons.cancel;
    }
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        alignment: Alignment.centerLeft,
        foregroundColor: color,
        side: color == null ? null : BorderSide(color: color, width: 2),
      ),
      onPressed: c == null ? () => onChoose(o) : null,
      icon: Icon(icon ?? Icons.circle_outlined, color: color),
      label: Text(quiz.options[o], style: TextStyle(color: color)),
    );
  }
}

/// Переклад слова, яке торкнули в тексті.
class _WordSheet extends StatefulWidget {
  const _WordSheet({
    required this.raw,
    required this.entry,
    required this.audio,
    required this.progress,
  });

  final String raw;
  final ReadEntry? entry;
  final AudioService audio;
  final Progress progress;

  @override
  State<_WordSheet> createState() => _WordSheetState();
}

class _WordSheetState extends State<_WordSheet> {
  @override
  void initState() {
    super.initState();
    _play();
  }

  void _play() {
    final e = widget.entry;
    widget.audio.speakReference(e?.word ?? widget.raw, asset: e?.asset);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final e = widget.entry;
    final saved = e != null && widget.progress.isWordSaved(e.word);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    e?.word ?? widget.raw,
                    style: theme.textTheme.headlineMedium,
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: 'Слухати',
                  icon: const Icon(Icons.volume_up),
                  onPressed: _play,
                ),
              ],
            ),
            if (e != null) ...[
              Text(
                e.ipa,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              if (e.form != null)
                Text('У тексті: ${e.form}', style: theme.textTheme.bodyMedium),
              const SizedBox(height: 12),
              Text(e.uk, style: theme.textTheme.titleMedium),
              const SizedBox(height: 16),
              saved
                  ? OutlinedButton.icon(
                      onPressed: () async {
                        await widget.progress.toggleSavedWord(e.word);
                        setState(() {});
                      },
                      icon: const Icon(Icons.bookmark),
                      label: const Text('Збережено в «Мої слова»'),
                    )
                  : FilledButton.tonalIcon(
                      onPressed: () async {
                        await widget.progress.toggleSavedWord(e.word);
                        setState(() {});
                      },
                      icon: const Icon(Icons.bookmark_add_outlined),
                      label: const Text('Зберегти в «Мої слова»'),
                    ),
            ] else ...[
              const SizedBox(height: 12),
              Text(
                'Цього слова ще немає в словнику.',
                style: theme.textTheme.titleMedium,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

enum _SayPhase { idle, recording, checking, done }

/// Прочитати одне речення вголос і перевірити вимову.
class _ReadAloudSheet extends StatefulWidget {
  const _ReadAloudSheet({
    required this.line,
    required this.audio,
    required this.progress,
  });

  final ReadLine line;
  final AudioService audio;
  final Progress progress;

  @override
  State<_ReadAloudSheet> createState() => _ReadAloudSheetState();
}

class _ReadAloudSheetState extends State<_ReadAloudSheet> {
  _SayPhase _phase = _SayPhase.idle;
  PronResult? _result;
  int _cycle = 0;
  Completer<void>? _stop;
  StreamSubscription<dynamic>? _ampSub;

  String get _asset => readLineAsset(widget.line.id);

  @override
  void initState() {
    super.initState();
    widget.audio.pronunciation.warmUp();
  }

  @override
  void dispose() {
    _cancel();
    widget.audio.deleteLast();
    super.dispose();
  }

  Future<void> _cancel() async {
    _cycle++;
    _stop?.complete();
    _stop = null;
    await _ampSub?.cancel();
    _ampSub = null;
    await widget.audio.stopAll();
    if (_phase == _SayPhase.recording) await widget.audio.stopRecording();
  }

  void _set(_SayPhase p) {
    if (mounted) setState(() => _phase = p);
  }

  Future<void> _record() async {
    await _cancel();
    final cycle = _cycle;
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
    if (!mounted || cycle != _cycle) {
      await widget.audio.stopRecording();
      return;
    }
    setState(() {
      _phase = _SayPhase.recording;
      _result = null;
    });
    final stop = Completer<void>();
    _stop = stop;
    final words = splitWords(widget.line.en).length;
    final seconds = (4 + words * 0.7).clamp(5, 18);
    var heard = false;
    var silent = 0;
    _ampSub = widget.audio.amplitude().listen((a) {
      if (a.current > -35) {
        heard = true;
        silent = 0;
      } else if (heard) {
        silent++;
        if (silent >= 15 && !stop.isCompleted) stop.complete();
      }
    });
    await Future.any([
      stop.future,
      Future<void>.delayed(Duration(milliseconds: (seconds * 1000).round())),
    ]);
    await _ampSub?.cancel();
    _ampSub = null;
    _stop = null;
    if (!mounted || cycle != _cycle) return;
    final path = await widget.audio.stopRecording();
    if (path == null) {
      _set(_SayPhase.idle);
      return;
    }
    PronResult? result;
    if (widget.progress.checkPronunciation) {
      _set(_SayPhase.checking);
      result = await widget.audio.pronunciation.check(path, widget.line.en);
      if (!mounted || cycle != _cycle) return;
    }
    setState(() {
      _result = result;
      _phase = _SayPhase.done;
    });
    await widget.audio.playMineThenReference(widget.line.en, asset: _asset);
  }

  Future<void> _mainButton() async {
    if (_phase == _SayPhase.recording) {
      _stop?.complete();
      return;
    }
    await _record();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status = switch (_phase) {
      _SayPhase.idle => 'Прочитай речення вголос. Запис зупиниться сам',
      _SayPhase.recording => 'Читай! Натисни ще раз, коли закінчиш',
      _SayPhase.checking => 'Перевіряю вимову…',
      _SayPhase.done => 'Звучить твій запис, а потім еталон',
    };
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.line.en, style: theme.textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              widget.line.uk,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              status,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            if (_phase == _SayPhase.checking || _result != null) ...[
              const SizedBox(height: 8),
              HeardLine(
                checking: _phase == _SayPhase.checking,
                result: _result,
              ),
            ],
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                RoundButton(
                  icon: Icons.volume_up,
                  label: 'Еталон',
                  onPressed: _phase == _SayPhase.recording
                      ? null
                      : () => widget.audio.speakReference(
                          widget.line.en,
                          asset: _asset,
                        ),
                ),
                RoundButton(
                  big: true,
                  icon: _phase == _SayPhase.recording ? Icons.stop : Icons.mic,
                  label: _phase == _SayPhase.recording ? 'Стоп' : 'Читати',
                  onPressed: _phase == _SayPhase.checking ? null : _mainButton,
                ),
                RoundButton(
                  icon: Icons.hearing,
                  label: 'Мій запис',
                  onPressed:
                      _phase == _SayPhase.done &&
                          widget.audio.lastRecording != null
                      ? () => widget.audio.playLast()
                      : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Слова, збережені під час читання.
class SavedWordsScreen extends StatefulWidget {
  const SavedWordsScreen({
    super.key,
    required this.audio,
    required this.progress,
  });

  final AudioService audio;
  final Progress progress;

  @override
  State<SavedWordsScreen> createState() => _SavedWordsScreenState();
}

class _SavedWordsScreenState extends State<SavedWordsScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final words = widget.progress.savedWords;
    return Scaffold(
      appBar: AppBar(title: const Text('Мої слова')),
      body: SafeArea(
        child: words.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    'Тут будуть слова, які ти збережеш під час читання. '
                    'Торкнись слова в тексті і натисни «Зберегти».',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
              )
            : ListView(
                padding: const EdgeInsets.all(8),
                children: [
                  for (final w in words)
                    if (lookupWord(w) case final e?)
                      Card(
                        child: ListTile(
                          leading: IconButton(
                            icon: const Icon(Icons.volume_up_outlined),
                            onPressed: () => widget.audio.speakReference(
                              e.word,
                              asset: e.asset,
                            ),
                          ),
                          title: Text('${e.word}  ${e.ipa}'),
                          subtitle: Text(e.uk),
                          trailing: IconButton(
                            tooltip: 'Прибрати',
                            icon: const Icon(Icons.bookmark_remove_outlined),
                            onPressed: () async {
                              await widget.progress.toggleSavedWord(w);
                              setState(() {});
                            },
                          ),
                        ),
                      ),
                ],
              ),
      ),
    );
  }
}
