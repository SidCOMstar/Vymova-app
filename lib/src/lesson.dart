import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'audio.dart';
import 'edition.dart';
import 'group_picture.dart';
import 'guide.dart';
import 'mic_test_screen.dart';
import 'pron_score.dart';
import 'progress.dart';
import 'themes.dart';
import 'words.dart';
import 'study_time.dart';
import 'voice_take.dart';

const requiredRepeats = 3;

/// Що робимо зі словами уроку.
enum LessonMode {
  /// Нове слово: слухаєш і кажеш [requiredRepeats] рази.
  learn,

  /// Старе слово: бачиш переклад, згадуєш і кажеш один раз.
  recall,

  /// Речення зі словом, один раз. Слово тут не зараховується.
  sentences,
}

enum _Phase { idle, reference, getReady, recording, playback, review }

/// Урок: слова по черзі, як саме — каже [LessonMode].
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
    this.mode = LessonMode.learn,
    this.groupId,
    this.onDone,
  });

  final String title;
  final List<Word> words;
  final AudioService audio;
  final Progress progress;
  final LessonMode mode;

  /// Тема, картинку якої показуємо над новим словом.
  final String? groupId;

  /// Урок є кроком заняття: замість вікна «Готово» кажемо, що далі.
  /// Отримує слова, які лишилися без вимови.
  final ValueChanged<List<Word>>? onDone;

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen>
    with StudyTime<LessonScreen> {
  @override
  Progress? get studyProgress => widget.progress;

  late List<Word> _words = widget.words;
  int _index = 0;
  int _repeats = 0;
  _Phase _phase = _Phase.idle;

  /// Згадування: слово вже показано (після запису або еталона).
  bool _revealed = false;
  final List<Word> _skipped = [];

  /// Кожен новий цикл збільшує лічильник; старий цикл бачить це і зупиняється.
  int _cycle = 0;
  late final _take = VoiceTake(widget.audio);
  final _taps = TapGuard();

  // Що підсвічує знайомство з першим тренуванням.
  final _cardKey = GlobalKey();
  final _listenKey = GlobalKey();
  final _speakKey = GlobalKey();
  final _acceptKey = GlobalKey();
  final _skipKey = GlobalKey();

  /// Підказка розпізнавача для останнього запису.
  PronResult? _result;
  bool _checking = false;

  Word get _word => _words[_index];
  bool get _isSentence => widget.mode == LessonMode.sentences;
  bool get _isRecall => widget.mode == LessonMode.recall;
  String get _target => _isSentence ? _word.sentence : _word.en;

  /// Вбудований запис Kokoro для поточного слова чи речення.
  String get _targetAsset =>
      'assets/audio/${_isSentence ? 's' : 'w'}_${_word.id}.ogg';

  @override
  void initState() {
    super.initState();
    widget.audio.hidden.addListener(_onHidden);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _guide();
      if (mounted) await _start();
    });
  }

  /// Перше тренування: пояснюємо кнопки і пропонуємо перевірити мікрофон.
  Future<void> _guide() async {
    final finished = await runGuide(
      context,
      widget.progress,
      GuideSection.lesson,
      [
        GuideStep(
          _cardKey,
          'Слово',
          'Як пишеться, як звучить і що означає. Тут з\'явиться і те, '
              'що почув телефон.',
        ),
        GuideStep(
          _listenKey,
          'Еталон',
          'Зразок вимови. Він звучить сам, а тут можна послухати ще раз.',
        ),
        GuideStep(
          _speakKey,
          'Говорити',
          'Після еталона мікрофон вмикається сам. Скажи слово і '
              'помовч: запис зупиниться, і ти почуєш себе та еталон.',
        ),
        GuideStep(
          _acceptKey,
          'Правильно',
          'Звучить схоже? Торкнись. Після $requiredRepeats повторів '
              'буде наступне слово.',
        ),
        GuideStep(
          _skipKey,
          'Не можу говорити',
          'Пропускає слово. Воно не зарахується і повернеться пізніше.',
        ),
      ],
    );
    if (!finished || !mounted || widget.progress.mic != null) return;
    final check = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Перевіримо мікрофон?'),
        content: const Text(
          'Десять секунд, щоб застосунок краще чув твій голос. Це можна '
          'зробити й пізніше, у Налаштуваннях.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Пізніше'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Перевірити'),
          ),
        ],
      ),
    );
    if (check != true || !mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) =>
            MicTestScreen(audio: widget.audio, progress: widget.progress),
      ),
    );
  }

  /// Застосунок згорнули: вправу зупиняємо, після повернення
  /// користувач сам натисне кнопку.
  void _onHidden() {
    if (!widget.audio.hidden.value) return;
    if (_phase == _Phase.idle || _phase == _Phase.review) return;
    _cancelCycle();
    _setPhase(_Phase.idle);
  }

  /// Сьогодні слово вже пройдене, наступне повторення пізніше.
  bool _done(Word w) => widget.progress.isDoneForNow(w.id);

  /// Слова, пройдені сьогодні раніше, пропускаємо: продовжуємо, де зупинилися.
  Future<void> _start() async {
    if (!_isSentence) {
      final left = widget.words.where((w) => !_done(w)).toList();
      if (left.isNotEmpty) setState(() => _words = left);
    }
    await _runCycle();
  }

  bool _alive(int cycle) => mounted && cycle == _cycle;

  void _setPhase(_Phase phase) {
    if (mounted) setState(() => _phase = phase);
  }

  Future<void> _cancelCycle() async {
    _cycle++;
    await Future.wait([_take.cancel(), widget.audio.stopAll()]);
  }

  /// Еталон, потім (якщо ввімкнено) автоматичний запис.
  Future<void> _runCycle() async {
    await _cancelCycle();
    final cycle = _cycle;
    await widget.audio.deleteLast();
    _clearResult();
    if (_isRecall) {
      // Спершу згадати: мікрофон людина вмикає сама, коли готова.
      _setPhase(_Phase.idle);
      return;
    }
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
    if (!await micAllowed(context, widget.audio)) {
      if (_alive(cycle)) _setPhase(_Phase.idle);
      return;
    }
    if (!_alive(cycle)) return;
    _clearResult();
    final path = await _take.record(
      max: Duration(seconds: _isSentence ? 8 : 4),
      silentTicks: 12,
      onStarted: () => _setPhase(_Phase.recording),
    );
    if (!_alive(cycle)) return;
    if (path == null) {
      _setPhase(_Phase.idle);
      return;
    }
    unawaited(_check(cycle, path));
    await _playback(cycle);
  }

  void _clearResult() {
    if (_result == null && !_checking) return;
    if (mounted) {
      setState(() {
        _result = null;
        _checking = false;
      });
    }
  }

  /// Розпізнавання йде паралельно з програванням запису й еталону.
  Future<void> _check(int cycle, String path) async {
    if (!widget.progress.checkPronunciation) return;
    setState(() => _checking = true);
    final result = await widget.audio.pronunciation.check(path, _target);
    if (!_alive(cycle)) return;
    setState(() {
      _checking = false;
      _result = result;
    });
  }

  Future<void> _playback(int cycle) async {
    _revealed = true;
    _setPhase(_Phase.playback);
    await widget.audio.playMineThenReference(_target, asset: _targetAsset);
    if (!_alive(cycle)) return;
    _setPhase(_Phase.review);
  }

  /// Велика кнопка: почати запис, закінчити запис або послухати ще раз.
  Future<void> _mainButton() async {
    switch (_phase) {
      case _Phase.recording:
        _take.finish();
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

  /// Згадане слово сказати ще раз, без нового «згадай».
  Future<void> _mainAgain() async {
    await _cancelCycle();
    await _record(_cycle);
  }

  /// Еталон ще раз. Після нього вертаємося туди, де були: якщо запис уже
  /// є, його й далі можна зарахувати.
  Future<void> _reference() async {
    final back = _phase;
    if (back != _Phase.idle && back != _Phase.review) return;
    await _cancelCycle();
    final cycle = _cycle;
    _revealed = true;
    _setPhase(_Phase.reference);
    await widget.audio.speakReference(_target, asset: _targetAsset);
    if (_alive(cycle)) _setPhase(back);
  }

  Future<void> _accept() => _taps.run(() async {
    if (_phase != _Phase.review) return;
    _setPhase(_Phase.reference);
    await _cancelCycle();
    await widget.audio.deleteLast();
    if (!mounted) return;
    if (widget.mode == LessonMode.learn && _repeats + 1 < requiredRepeats) {
      setState(() => _repeats++);
      unawaited(_runCycle());
      return;
    }
    if (!_isSentence) await widget.progress.markLearned(_word.id);
    await _next();
  });

  Future<void> _cantSpeakNow() => _taps.run(() async {
    await _cancelCycle();
    _skipped.add(_word);
    await _next();
  });

  Future<void> _next() async {
    await widget.audio.deleteLast();
    if (!mounted) return;
    if (_index + 1 >= _words.length) {
      final onDone = widget.onDone;
      if (onDone != null) {
        onDone(_skipped);
        return;
      }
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
      _revealed = false;
      _repeats = 0;
    });
    unawaited(_runCycle());
  }

  @override
  void dispose() {
    widget.audio.hidden.removeListener(_onHidden);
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
    _Phase.idle =>
      _isRecall && !_revealed
          ? 'Не пам\'ятаєш? Торкнись «Еталон»'
          : 'Натисни мікрофон і говори',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final word = _word;
    final isSentence = _isSentence;
    final hidden = _isRecall && !_revealed;
    final groupId = widget.groupId;
    // Картинка лише там, де слову й підказці не стане тісно.
    final roomy = MediaQuery.sizeOf(context).height >= 740;
    final canListen = _phase == _Phase.idle || _phase == _Phase.review;
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('${widget.title} ${_index + 1}/${_words.length}'),
        ),
        actions: [
          IconButton(
            key: _skipKey,
            tooltip: 'Не можу зараз говорити',
            onPressed: _cantSpeakNow,
            icon: const Icon(Icons.skip_next),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(
                value: (_index + _repeats / requiredRepeats) / _words.length,
              ),
              const SizedBox(height: 16),
              // Картка слова (стопка карток, як на ескізі)
              Expanded(
                key: _cardKey,
                child: Stack(
                  children: [
                    Positioned.fill(
                      top: 10,
                      left: 8,
                      right: 8,
                      child: Card(color: scheme.surfaceContainerHigh),
                    ),
                    Positioned.fill(
                      bottom: 10,
                      child: Card(
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          // Довга підказка на низькому екрані гортається.
                          child: Center(
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (hidden) ...[
                                    Text(
                                      'Згадай і скажи $langInstr',
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.labelLarge,
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      word.uk,
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.displaySmall,
                                    ),
                                  ] else if (!isSentence) ...[
                                    if (groupId != null && roomy) ...[
                                      Center(
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          child: SizedBox.square(
                                            dimension: 130,
                                            child: GroupPicture(
                                              groupId: groupId,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                    ],
                                    Text(
                                      word.en,
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.displayMedium
                                          ?.copyWith(
                                            color: genderColor(context, word),
                                          ),
                                    ),
                                    if (word.gender != null ||
                                        word.plural != null ||
                                        word.feminine != null) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        [
                                          ?genderName(word),
                                          if (word.plural != null)
                                            'множина: ${word.plural}',
                                          if (word.feminine != null)
                                            'жіночий рід: ${word.feminine}',
                                        ].join(' · '),
                                        textAlign: TextAlign.center,
                                        style: theme.textTheme.bodyMedium,
                                      ),
                                    ],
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
                                      'Скажи речення',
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
                                  if (_checking || _result != null) ...[
                                    const SizedBox(height: 16),
                                    HeardLine(
                                      checking: _checking,
                                      result: _result,
                                    ),
                                  ],
                                  if (_isRecall && !hidden) ...[
                                    const SizedBox(height: 16),
                                    DayDots(
                                      word: word,
                                      progress: widget.progress,
                                    ),
                                  ],
                                  if (word.tip != null && !hidden) ...[
                                    const SizedBox(height: 16),
                                    Text(
                                      'Підказка: ${word.tip}',
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              if (widget.mode == LessonMode.learn)
                Text(
                  'Повтори: $_repeats з $requiredRepeats',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium,
                ),
              const SizedBox(height: 4),
              SizedBox(
                height: 48,
                child: _phase == _Phase.recording
                    ? TextButton.icon(
                        onPressed: _mainButton,
                        style: TextButton.styleFrom(
                          foregroundColor: scheme.error,
                        ),
                        icon: const Icon(Icons.fiber_manual_record),
                        label: const Text('Говори! Торкнись, щоб закінчити'),
                      )
                    : _phase == _Phase.review
                    ? TextButton.icon(
                        onPressed: _mainButton,
                        icon: const Icon(Icons.hearing),
                        label: const Text(
                          'Звучить як еталон? Послухати ще раз',
                        ),
                      )
                    : Center(
                        child: Text(
                          _status,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge,
                        ),
                      ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  RoundButton(
                    key: _listenKey,
                    icon: Icons.volume_up,
                    label: 'Еталон',
                    onPressed: canListen ? _reference : null,
                  ),
                  RoundButton(
                    key: _speakKey,
                    icon: _phase == _Phase.idle ? Icons.mic : Icons.replay,
                    label: _phase == _Phase.idle ? 'Говорити' : 'Щераз',
                    onPressed: switch (_phase) {
                      _Phase.idle => _mainButton,
                      _Phase.review => _isRecall ? _mainAgain : _runCycle,
                      _ => null,
                    },
                  ),
                  RoundButton(
                    key: _acceptKey,
                    icon: Icons.check,
                    label: 'Правильно',
                    big: true,
                    onPressed: _phase == _Phase.review ? _accept : null,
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

/// Три кружечки: скільки різних днів слово вже вимовлено.
class DayDots extends StatelessWidget {
  const DayDots({super.key, required this.word, required this.progress});

  final Word word;
  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final color = goodColor(context);
    // Сьогоднішній раз додаємо одразу: він зарахується кнопкою «Правильно».
    final days =
        progress.daysDone(word.id) + (progress.isDoneForNow(word.id) ? 0 : 1);
    final text = days == Progress.daysToLearn
        ? 'вивчене!'
        : days > Progress.daysToLearn
        ? 'вивчене, повторюємо'
        : 'день $days з ${Progress.daysToLearn}';
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        for (var i = 0; i < Progress.daysToLearn; i++)
          Icon(
            i < days ? Icons.circle : Icons.circle_outlined,
            size: 14,
            color: color,
          ),
        const SizedBox(width: 2),
        Text(text),
      ],
    );
  }
}

class RoundButton extends StatelessWidget {
  const RoundButton({
    super.key,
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
    final size = big ? 72.0 : 64.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: IconButton.filledTonal(
            onPressed: onPressed,
            iconSize: big ? 40 : 28,
            icon: Icon(icon),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, textAlign: TextAlign.center),
      ],
    );
  }
}

/// «Почуто: …» з кольоровою позначкою. Це підказка, а не вирок.
class HeardLine extends StatelessWidget {
  const HeardLine({super.key, required this.checking, required this.result});

  final bool checking;
  final PronResult? result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = result;
    if (checking || r == null) {
      return Text(
        'Перевіряю вимову…',
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyMedium,
      );
    }
    final (icon, color, label) = switch (r.verdict) {
      PronVerdict.good => (Icons.check_circle, goodColor(context), 'Зрозуміло'),
      PronVerdict.close => (Icons.help, almostColor(context), 'Майже'),
      PronVerdict.bad => (Icons.cancel, theme.colorScheme.error, 'Не схоже'),
    };
    final heard = r.heard.toLowerCase();
    final text = r.heard.isEmpty
        ? 'Слів не почуто. Скажи голосніше'
        : r.withHint
        ? '$label ${r.score}%: упізнав лише з підказкою. Почуто: «$heard»'
        : '$label ${r.score}%. Почуто: «$heard»';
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
}

/// Колір роду іменника (Vymova DE): der — синій, die —
/// червоний, das — зелений. У Vymova FR, ES і IT: чоловічий — синій,
/// жіночий — червоний.
/// Так рід запам'ятовується разом зі словом.
Color? genderColor(BuildContext context, Word w) {
  final dark = Theme.of(context).brightness == Brightness.dark;
  return switch (w.gender) {
    'm' => dark ? const Color(0xFF9CC2FF) : const Color(0xFF1E5BB8),
    'f' => dark ? const Color(0xFFFF9E94) : const Color(0xFFC62828),
    'n' => dark ? const Color(0xFF8FD694) : const Color(0xFF2E7D32),
    _ => null,
  };
}

String? genderName(Word w) => switch (w.gender) {
  'm' =>
    isIt
        ? 'чоловічий рід'
        : isFr || isEs
        ? 'чоловічий рід (un)'
        : 'der — чоловічий рід',
  'f' =>
    isIt
        ? 'жіночий рід'
        : isFr
        ? 'жіночий рід (une)'
        : isEs
        ? 'жіночий рід (una)'
        : 'die — жіночий рід',
  'n' => 'das — середній рід',
  _ => null,
};
