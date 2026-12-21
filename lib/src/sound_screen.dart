import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'lesson.dart' show RoundButton;
import 'pron_score.dart';
import 'progress.dart';
import 'edition.dart';
import 'sounds.dart';
import 'study_time.dart';

/// Порада, яка з'являється на екранах тренажера: оцінка вимови
/// залежить від того, як тримати телефон і коли почати говорити.
const micTip = isDe
    ? 'Тримай телефон 20–30 см від рота і почни говорити, коли '
          'з\'явиться червоне «Говори!». Кажи слово чітко, як диктор.'
    : 'Тримай телефон 20–30 см від рота і почни говорити, коли '
          'з\'явиться червоне «Говори!». Розпізнавач американський, тож '
          'британські голосні він інколи чує інакше.';

Color _scoreColor(BuildContext context, int s) => s >= 85
    ? Colors.green.shade700
    : s >= 60
    ? Colors.orange.shade800
    : Theme.of(context).colorScheme.error;

/// Список звуків.
class SoundListScreen extends StatefulWidget {
  const SoundListScreen({
    super.key,
    required this.audio,
    required this.progress,
  });

  final AudioService audio;
  final Progress progress;

  @override
  State<SoundListScreen> createState() => _SoundListScreenState();
}

class _SoundListScreenState extends State<SoundListScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = widget.progress;
    String best(String mode, String id) {
      final b = p.soundBest(mode, id);
      return b == null ? '—' : '$b%';
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Тренажер звуків')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Text(
            isDe
                ? 'Пари слів, що різняться одним звуком: schon і schön, '
                      'Kirche і Kirsche. Спершу вчися чути різницю, потім '
                      'вимовляти її.'
                : 'Пари слів, що різняться одним звуком: ship і sheep, '
                      'west і vest. Спершу вчися чути різницю, потім вимовляти її.',
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 12),
          for (final c in soundContrasts)
            Card(
              child: ListTile(
                title: Text(c.title),
                subtitle: Text(
                  '${c.pairs.first.a} — ${c.pairs.first.b} · '
                  'на слух ${best('listen', c.id)} · '
                  'вимова ${best('say', c.id)}',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => SoundScreen(
                        contrast: c,
                        audio: widget.audio,
                        progress: p,
                      ),
                    ),
                  );
                  if (mounted) setState(() {});
                },
              ),
            ),
        ],
      ),
    );
  }
}

/// Один звук: як вимовляти, пари слів і дві вправи.
class SoundScreen extends StatefulWidget {
  const SoundScreen({
    super.key,
    required this.contrast,
    required this.audio,
    required this.progress,
  });

  final SoundContrast contrast;
  final AudioService audio;
  final Progress progress;

  @override
  State<SoundScreen> createState() => _SoundScreenState();
}

class _SoundScreenState extends State<SoundScreen> {
  SoundContrast get c => widget.contrast;

  void _play(String word) =>
      widget.audio.speakReference(word, asset: minPairAsset(word));

  Future<void> _open(Widget screen) async {
    await widget.audio.stopAll();
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => screen),
    );
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.audio.stopAll();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = widget.progress;
    Widget side(SoundSide s) => Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '[${s.ipa}]',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              Text(s.name, style: theme.textTheme.titleSmall),
              const SizedBox(height: 4),
              Text(s.how, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
    Widget word(String w, String uk) => Expanded(
      child: OutlinedButton(
        onPressed: () => _play(w),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        ),
        child: Column(
          children: [
            Text(w, style: theme.textTheme.titleLarge),
            Text(
              minPairTranscription(w),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            Text(
              uk,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
    final listenBest = p.soundBest('listen', c.id);
    final sayBest = p.soundBest('say', c.id);
    return Scaffold(
      appBar: AppBar(title: Text(c.title, overflow: TextOverflow.ellipsis)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(12),
                children: [
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [side(c.a), side(c.b)],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(c.tip, style: theme.textTheme.bodyLarge),
                  const SizedBox(height: 12),
                  Text(
                    'Пари слів: торкнись, щоб послухати',
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  for (final pair in c.pairs)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          word(pair.a, pair.aUk),
                          const SizedBox(width: 8),
                          word(pair.b, pair.bUk),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 56,
                      child: FilledButton.tonalIcon(
                        onPressed: () => _open(
                          ListenDrillScreen(
                            contrast: c,
                            audio: widget.audio,
                            progress: p,
                          ),
                        ),
                        icon: const Icon(Icons.hearing),
                        label: Text(
                          listenBest == null
                              ? 'На слух'
                              : 'На слух $listenBest%',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 56,
                      child: FilledButton.icon(
                        onPressed: () => _open(
                          SayDrillScreen(
                            contrast: c,
                            audio: widget.audio,
                            progress: p,
                          ),
                        ),
                        icon: const Icon(Icons.mic),
                        label: Text(
                          sayBest == null ? 'Вимова' : 'Вимова $sayBest%',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Одне завдання: слово з пари і його суперник.
class DrillItem {
  const DrillItem(this.word, this.uk, this.other, this.otherUk);

  final String word;
  final String uk;
  final String other;
  final String otherUk;
}

/// Кожна пара один раз, у випадковому порядку, випадкове слово з пари.
List<DrillItem> buildDrill(SoundContrast c, [Random? random]) {
  final r = random ?? Random();
  final items = [
    for (final p in c.pairs)
      r.nextBool()
          ? DrillItem(p.a, p.aUk, p.b, p.bUk)
          : DrillItem(p.b, p.bUk, p.a, p.aUk),
  ]..shuffle(r);
  return items;
}

int drillScore(List<int> scores) => scores.isEmpty
    ? 0
    : (scores.reduce((a, b) => a + b) / scores.length).round();

/// Підсумок вправи: відсоток і список слів.
class _Summary extends StatelessWidget {
  const _Summary({
    required this.items,
    required this.scores,
    required this.best,
    required this.onPlay,
    required this.onRestart,
  });

  final List<DrillItem> items;
  final List<int> scores;
  final int best;
  final void Function(String word) onPlay;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = drillScore(scores);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '$total%',
          textAlign: TextAlign.center,
          style: theme.textTheme.displayMedium?.copyWith(
            color: _scoreColor(context, total),
          ),
        ),
        Text(
          total >= 85
              ? 'Чудово! Різницю чути ↺'
              : 'Послухай пари ще раз і спробуй знову.',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
        Text(
          'Найкращий результат: $best%',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView(
            children: [
              for (var i = 0; i < items.length; i++)
                ListTile(
                  dense: true,
                  leading: Icon(
                    Icons.circle,
                    color: _scoreColor(context, scores[i]),
                  ),
                  title: Text(
                    '${items[i].word} ${minPairTranscription(items[i].word)} — '
                    '${items[i].other} ${minPairTranscription(items[i].other)}',
                  ),
                  subtitle: Text('${items[i].uk} — ${items[i].otherUk}'),
                  trailing: Text('${scores[i]}%'),
                  onTap: () => onPlay(items[i].word),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: onRestart,
                child: const Text('Ще раз'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Готово'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// На слух: звучить одне слово з пари, обери, яке саме.
class ListenDrillScreen extends StatefulWidget {
  const ListenDrillScreen({
    super.key,
    required this.contrast,
    required this.audio,
    required this.progress,
  });

  final SoundContrast contrast;
  final AudioService audio;
  final Progress progress;

  @override
  State<ListenDrillScreen> createState() => _ListenDrillScreenState();
}

class _ListenDrillScreenState extends State<ListenDrillScreen>
    with StudyTime<ListenDrillScreen> {
  @override
  Progress? get studyProgress => widget.progress;

  late List<DrillItem> _items = buildDrill(widget.contrast);

  /// Варіанти на екрані: щоб правильне слово не було завжди зліва.
  late List<bool> _swap = _newSwap();
  final _scores = <int>[];
  int _index = 0;
  String? _picked;

  bool get _done => _index >= _items.length;
  DrillItem get _item => _items[_index];

  List<bool> _newSwap() {
    final r = Random();
    return [for (final _ in _items) r.nextBool()];
  }

  void _play(String word) =>
      widget.audio.speakReference(word, asset: minPairAsset(word));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_done) _play(_item.word);
    });
  }

  @override
  void dispose() {
    widget.audio.stopAll();
    super.dispose();
  }

  void _pick(String w) {
    if (_picked != null) {
      _play(w);
      return;
    }
    setState(() => _picked = w);
    if (w != _item.word) _play(_item.word);
  }

  Future<void> _next() async {
    _scores.add(_picked == _item.word ? 100 : 0);
    setState(() {
      _index++;
      _picked = null;
    });
    if (_done) {
      await widget.audio.stopAll();
      await widget.progress.saveSoundBest(
        'listen',
        widget.contrast.id,
        drillScore(_scores),
      );
      if (mounted) setState(() {});
    } else {
      _play(_item.word);
    }
  }

  void _restart() {
    setState(() {
      _items = buildDrill(widget.contrast);
      _swap = _newSwap();
      _scores.clear();
      _index = 0;
      _picked = null;
    });
    _play(_item.word);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _done ? 'На слух' : 'На слух ${_index + 1}/${_items.length}',
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: _done
              ? _Summary(
                  items: _items,
                  scores: _scores,
                  best:
                      widget.progress.soundBest('listen', widget.contrast.id) ??
                      0,
                  onPlay: _play,
                  onRestart: _restart,
                )
              : _question(context),
        ),
      ),
    );
  }

  Widget _question(BuildContext context) {
    final theme = Theme.of(context);
    final item = _item;
    final options = _swap[_index]
        ? [(item.other, item.otherUk), (item.word, item.uk)]
        : [(item.word, item.uk), (item.other, item.otherUk)];
    final picked = _picked;
    final right = picked == item.word;
    Widget option(String w, String uk) {
      Color? bg;
      if (picked != null && w == item.word) bg = Colors.green.shade100;
      if (picked == w && !right) bg = Colors.red.shade100;
      return Expanded(
        child: SizedBox(
          height: 120,
          child: OutlinedButton(
            onPressed: () => _pick(w),
            style: OutlinedButton.styleFrom(
              backgroundColor: bg,
              foregroundColor: bg == null ? null : Colors.black87,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  w,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: bg == null ? null : Colors.black87,
                  ),
                ),
                Text(
                  minPairTranscription(w),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: bg == null
                        ? theme.colorScheme.primary
                        : Colors.black87,
                  ),
                ),
                Text(
                  uk,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: bg == null ? null : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LinearProgressIndicator(value: _index / _items.length),
        const Spacer(),
        Text(
          picked == null
              ? 'Яке слово прозвучало?'
              : right
              ? 'Правильно!'
              : 'Ні, прозвучало «${item.word}». Торкайся слів, '
                    'щоб порівняти.',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge?.copyWith(
            color: picked == null
                ? null
                : right
                ? Colors.green.shade700
                : theme.colorScheme.error,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            option(options[0].$1, options[0].$2),
            const SizedBox(width: 12),
            option(options[1].$1, options[1].$2),
          ],
        ),
        const Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            RoundButton(
              icon: Icons.volume_up,
              label: 'Ще раз',
              onPressed: () => _play(item.word),
            ),
            RoundButton(
              icon: Icons.arrow_forward,
              label: 'Далі',
              big: true,
              onPressed: picked == null ? null : _next,
            ),
          ],
        ),
      ],
    );
  }
}

enum _SayPhase { idle, reference, recording, checking, result, selfRate }

/// Вимова: скажи слово так, щоб розпізнавач не сплутав його з парою.
class SayDrillScreen extends StatefulWidget {
  const SayDrillScreen({
    super.key,
    required this.contrast,
    required this.audio,
    required this.progress,
  });

  final SoundContrast contrast;
  final AudioService audio;
  final Progress progress;

  @override
  State<SayDrillScreen> createState() => _SayDrillScreenState();
}

class _SayDrillScreenState extends State<SayDrillScreen>
    with StudyTime<SayDrillScreen> {
  @override
  Progress? get studyProgress => widget.progress;

  static const maxAttempts = 3;

  late List<DrillItem> _items = buildDrill(widget.contrast);
  final _scores = <int>[];
  int _index = 0;
  int _attempt = 0;
  int _best = 0;
  PairResult? _result;
  _SayPhase _phase = _SayPhase.idle;
  int _cycle = 0;
  Completer<void>? _stop;
  StreamSubscription<dynamic>? _ampSub;

  bool get _done => _index >= _items.length;
  DrillItem get _item => _items[_index];

  bool _alive(int c) => mounted && c == _cycle;

  void _set(_SayPhase p) {
    if (mounted) setState(() => _phase = p);
  }

  @override
  void initState() {
    super.initState();
    widget.audio.hidden.addListener(_onHidden);
    widget.audio.pronunciation.warmUp();
  }

  /// Застосунок згорнули: зупиняємо еталон чи запис.
  void _onHidden() {
    if (!widget.audio.hidden.value) return;
    if (_phase != _SayPhase.reference && _phase != _SayPhase.recording) return;
    _cancel();
    _set(_SayPhase.idle);
  }

  @override
  void dispose() {
    widget.audio.hidden.removeListener(_onHidden);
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

  Future<void> _reference(String word) async {
    await _cancel();
    final back = _phase;
    _set(_SayPhase.reference);
    await widget.audio.speakReference(word, asset: minPairAsset(word));
    if (_phase == _SayPhase.reference) {
      _set(back == _SayPhase.result ? _SayPhase.result : _SayPhase.idle);
    }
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
    if (!_alive(cycle)) {
      await widget.audio.stopRecording();
      return;
    }
    setState(() {
      _phase = _SayPhase.recording;
      _result = null;
    });
    final stop = Completer<void>();
    _stop = stop;
    var heard = false;
    var silent = 0;
    _ampSub = widget.audio.amplitude().listen((a) {
      if (a.current > -35) {
        heard = true;
        silent = 0;
      } else if (heard) {
        silent++;
        if (silent >= 10 && !stop.isCompleted) stop.complete();
      }
    });
    await Future.any([
      stop.future,
      Future<void>.delayed(const Duration(seconds: 4)),
    ]);
    await _ampSub?.cancel();
    _ampSub = null;
    _stop = null;
    if (!_alive(cycle)) return;
    final path = await widget.audio.stopRecording();
    _set(_SayPhase.checking);
    final result = path == null
        ? null
        : await widget.audio.pronunciation.checkPair(
            path,
            _item.word,
            _item.other,
          );
    if (!_alive(cycle)) return;
    _attempt++;
    if (result == null) {
      _set(_SayPhase.selfRate);
      return;
    }
    if (result.score > _best) _best = result.score;
    setState(() {
      _result = result;
      _phase = _SayPhase.result;
    });
  }

  Future<void> _next([int? selfScore]) async {
    await _cancel();
    await widget.audio.deleteLast();
    _scores.add(selfScore ?? _best);
    setState(() {
      _index++;
      _attempt = 0;
      _best = 0;
      _result = null;
      _phase = _SayPhase.idle;
    });
    if (_done) {
      await widget.progress.saveSoundBest(
        'say',
        widget.contrast.id,
        drillScore(_scores),
      );
      if (mounted) setState(() {});
    }
  }

  void _restart() {
    setState(() {
      _items = buildDrill(widget.contrast);
      _scores.clear();
      _index = 0;
      _attempt = 0;
      _best = 0;
      _result = null;
      _phase = _SayPhase.idle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_done ? 'Вимова' : 'Вимова ${_index + 1}/${_items.length}'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: _done
              ? _Summary(
                  items: _items,
                  scores: _scores,
                  best:
                      widget.progress.soundBest('say', widget.contrast.id) ?? 0,
                  onPlay: (w) =>
                      widget.audio.speakReference(w, asset: minPairAsset(w)),
                  onRestart: _restart,
                )
              : _question(context),
        ),
      ),
    );
  }

  Widget _resultLine(BuildContext context) {
    final theme = Theme.of(context);
    final r = _result!;
    final heard = r.heard.toLowerCase();
    final (icon, color, text) = switch (r.verdict) {
      PairHeard.target => (
        Icons.check_circle,
        r.withHint ? Colors.orange.shade800 : Colors.green.shade700,
        r.withHint
            ? 'Майже: «${_item.word}» почуто, але не впевнено'
            : 'Почуто «${_item.word}». Чудово!',
      ),
      PairHeard.other => (
        Icons.swap_horiz,
        theme.colorScheme.error,
        r.withHint || heard.isEmpty
            ? 'Схоже на «${_item.other}». Це інше слово'
            : 'Почуто «$heard». Це інше слово: «${_item.other}»',
      ),
      PairHeard.unclear => (
        Icons.help,
        Colors.orange.shade800,
        heard.isEmpty
            ? 'Нічого не почуто. Скажи голосніше або ближче'
            : 'Не розібрав: «$heard». Спробуй ще раз',
      ),
    };
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyLarge?.copyWith(color: color),
          ),
        ),
      ],
    );
  }

  Widget _question(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final item = _item;
    final canRetry = _attempt < maxAttempts;
    final status = switch (_phase) {
      _SayPhase.idle =>
        _attempt == 0
            ? 'Скажи слово і натисни мікрофон'
            : 'Спроба ${_attempt + 1} з $maxAttempts',
      _SayPhase.reference => 'Слухай…',
      _SayPhase.recording => '',
      _SayPhase.checking => 'Слухаю, яке слово ти сказав…',
      _SayPhase.result =>
        canRetry ? 'Можна ще раз або далі' : 'Спроби закінчились, далі',
      _SayPhase.selfRate => 'Перевірка недоступна. Чи вийшло?',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LinearProgressIndicator(value: _index / _items.length),
        const SizedBox(height: 8),
        Expanded(
          child: Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        item.word,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.displaySmall,
                      ),
                      Text(
                        minPairTranscription(item.word),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      Text(
                        item.uk,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: TextButton.icon(
                          onPressed: () => _reference(item.other),
                          icon: const Icon(Icons.volume_up, size: 20),
                          label: Text(
                            'Не сплутай з «${item.other}» '
                            '${minPairTranscription(item.other)} (${item.otherUk})',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      if (_attempt == 0) ...[
                        const SizedBox(height: 8),
                        Text(
                          micTip,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        if (_phase == _SayPhase.result && _result != null) ...[
          const SizedBox(height: 8),
          _resultLine(context),
        ],
        const SizedBox(height: 8),
        SizedBox(
          height: 48,
          child: _phase == _SayPhase.recording
              ? TextButton.icon(
                  onPressed: () {
                    final s = _stop;
                    if (s != null && !s.isCompleted) s.complete();
                  },
                  style: TextButton.styleFrom(foregroundColor: scheme.error),
                  icon: const Icon(Icons.fiber_manual_record),
                  label: const Text('Говори! Торкнись, щоб закінчити'),
                )
              : Center(
                  child: Text(
                    status,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
        ),
        const SizedBox(height: 8),
        if (_phase == _SayPhase.selfRate)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              FilledButton.tonal(
                onPressed: () => _next(0),
                child: const Text('Ні'),
              ),
              FilledButton.tonal(
                onPressed: () => _next(100),
                child: const Text('Так'),
              ),
            ],
          )
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _phase == _SayPhase.result
                  ? RoundButton(
                      icon: Icons.hearing,
                      label: 'Я і еталон',
                      onPressed: () => widget.audio.playMineThenReference(
                        item.word,
                        asset: minPairAsset(item.word),
                      ),
                    )
                  : RoundButton(
                      icon: Icons.volume_up,
                      label: 'Послухати',
                      onPressed:
                          _phase == _SayPhase.idle ||
                              _phase == _SayPhase.reference
                          ? () => _reference(item.word)
                          : null,
                    ),
              RoundButton(
                icon: _attempt == 0 ? Icons.mic : Icons.replay,
                label: _attempt == 0 ? 'Говорити' : 'Ще раз',
                onPressed:
                    (_phase == _SayPhase.idle ||
                            _phase == _SayPhase.result ||
                            _phase == _SayPhase.reference) &&
                        canRetry
                    ? _record
                    : null,
              ),
              RoundButton(
                icon: Icons.arrow_forward,
                label: 'Далі',
                big: true,
                onPressed:
                    _phase == _SayPhase.result ||
                        (_phase == _SayPhase.idle && _attempt > 0)
                    ? () => _next()
                    : null,
              ),
            ],
          ),
      ],
    );
  }
}
