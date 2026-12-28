import 'edition.dart';

import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'progress.dart';
import 'study_time.dart';
import 'themes.dart';
import 'words.dart';

enum _QuietStage { spell, order }

/// Тихий режим: без мікрофона і звуку.
/// 1) Написати англійське слово за перекладом (правопис).
/// 2) Скласти речення зі слів у правильному порядку (граматика).
/// Слова тут не зараховуються як вивчені: для цього потрібна вимова.
class QuietLessonScreen extends StatefulWidget {
  const QuietLessonScreen({
    super.key,
    required this.title,
    required this.words,
    this.progress,
  });

  final String title;
  final List<Word> words;

  /// Для статистики хвилин (слова тут не зараховуються).
  final Progress? progress;

  @override
  State<QuietLessonScreen> createState() => _QuietLessonScreenState();
}

class _QuietLessonScreenState extends State<QuietLessonScreen>
    with StudyTime<QuietLessonScreen> {
  @override
  Progress? get studyProgress => widget.progress;

  int _index = 0;
  _QuietStage _stage = _QuietStage.spell;
  int _mistakes = 0;

  // Написання
  final _controller = TextEditingController();
  String? _spellResult; // null — ще не перевіряли
  bool _spellOk = false;

  // Порядок слів
  List<String> _pool = [];
  final List<int> _picked = [];
  bool? _orderOk;

  Word get _word => widget.words[_index];

  @override
  void initState() {
    super.initState();
    _prepareOrder();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<String> get _tokens =>
      _word.sentence.replaceAll(RegExp(r'[.!?]$'), '').split(' ');

  void _prepareOrder() {
    final tokens = _tokens;
    final random = Random(_word.id.hashCode);
    var shuffled = [...tokens];
    for (var i = 0; i < 10; i++) {
      shuffled.shuffle(random);
      if (shuffled.join(' ') != tokens.join(' ')) break;
    }
    _pool = shuffled;
    _picked.clear();
    _orderOk = null;
  }

  /// У Vymova DE ä/ö/ü/ß можна набрати як ae/oe/ue/ss (якщо нема
  /// німецької розкладки). У Vymova FR, ES і IT значки над
  /// літерами (é, è, ç, œ, ñ) теж необов'язкові.
  static String _norm(String s) {
    final t = s.trim().toLowerCase();
    if (isFr || isEs || isIt) return foldAccents(t);
    if (!isDe) return t;
    return t
        .replaceAll('ä', 'ae')
        .replaceAll('ö', 'oe')
        .replaceAll('ü', 'ue')
        .replaceAll('ß', 'ss');
  }

  void _checkSpelling() {
    final answer = _norm(_controller.text);
    if (answer.isEmpty) return;
    setState(() {
      _spellResult = answer;
      _spellOk = answer == _norm(_word.en);
      if (!_spellOk) _mistakes++;
    });
  }

  void _checkOrder() {
    final answer = [for (final i in _picked) _pool[i]].join(' ');
    setState(() {
      _orderOk = answer == _tokens.join(' ');
      if (!_orderOk!) _mistakes++;
    });
  }

  Future<void> _next() async {
    // Подвійний дотик: наступний крок ще не виконано.
    if (_stage == _QuietStage.spell ? !_spellOk : _orderOk != true) return;
    if (_stage == _QuietStage.spell) {
      setState(() => _stage = _QuietStage.order);
      return;
    }
    if (_index + 1 >= widget.words.length) {
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Тихе тренування завершено'),
          content: Text(
            'Помилок: $_mistakes. Щоб слова зарахувалися як вивчені, '
            'вимов їх уголос у звичайному тренуванні.',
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
      _stage = _QuietStage.spell;
      _controller.clear();
      _spellResult = null;
      _spellOk = false;
      _prepareOrder();
    });
  }

  /// Показує відповідь користувача: правильні літери зелені, помилкові червоні.
  Widget _diff(String answer, String target) {
    final theme = Theme.of(context);
    final base = theme.textTheme.headlineSmall!;
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          for (var i = 0; i < max(answer.length, target.length); i++)
            TextSpan(
              text: i < answer.length ? answer[i] : '_',
              style: base.copyWith(
                color:
                    i < answer.length &&
                        i < target.length &&
                        answer[i] == target[i]
                    ? goodColor(context)
                    : theme.colorScheme.error,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Тихо · ${widget.title} · ${_index + 1}/${widget.words.length}',
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: _stage == _QuietStage.spell ? _spellView() : _orderView(),
        ),
      ),
    );
  }

  Widget _spellView() {
    final theme = Theme.of(context);
    final target = _norm(_word.en);
    return ListView(
      children: [
        LinearProgressIndicator(value: _index / widget.words.length),
        const SizedBox(height: 32),
        Text('Напиши $langInstr', style: theme.textTheme.labelLarge),
        const SizedBox(height: 8),
        Text(_word.uk, style: theme.textTheme.displaySmall),
        if (!isEnglish) ...[
          const SizedBox(height: 8),
          Text(
            isIt
                ? 'Іменник пиши з артиклем (il, lo, la, l\', i, gli, le). '
                      'Значки над літерами (è, à, ù) можна не ставити.'
                : isFr
                ? 'Іменник пиши з артиклем (le, la, l\', les). '
                      'Значки над літерами (é, è, ç) можна не ставити.'
                : isEs
                ? 'Іменник пиши з артиклем (el, la, los, las). '
                      'Значки над літерами (á, é, ñ) можна не ставити.'
                : 'Іменник пиши з артиклем (der, die, das). '
                      'Замість ä, ö, ü, ß можна ae, oe, ue, ss.',
            style: theme.textTheme.bodySmall,
          ),
        ],
        const SizedBox(height: 24),
        TextField(
          controller: _controller,
          autofocus: true,
          autocorrect: false,
          enableSuggestions: false,
          textInputAction: TextInputAction.done,
          enabled: !_spellOk,
          onSubmitted: (_) => _checkSpelling(),
          style: theme.textTheme.headlineSmall,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        const SizedBox(height: 16),
        if (_spellResult != null) ...[
          _diff(_spellResult!, target),
          const SizedBox(height: 8),
          Text(
            _spellOk
                ? 'Правильно! ${_word.en} ${_word.ipa}'
                : 'Правильно: ${_word.en} ${_word.ipa}. Спробуй ще раз.',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
        ],
        _spellOk
            ? FilledButton(onPressed: _next, child: const Text('Далі'))
            : FilledButton(
                onPressed: _checkSpelling,
                child: const Text('Перевірити'),
              ),
      ],
    );
  }

  Widget _orderView() {
    final theme = Theme.of(context);
    final answer = [for (final i in _picked) _pool[i]];
    return ListView(
      children: [
        LinearProgressIndicator(value: (_index + 0.5) / widget.words.length),
        const SizedBox(height: 32),
        Text('Склади речення', style: theme.textTheme.labelLarge),
        const SizedBox(height: 8),
        Text(_word.sentenceUk, style: theme.textTheme.headlineSmall),
        const SizedBox(height: 24),
        Container(
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(
              color: switch (_orderOk) {
                true => goodColor(context),
                false => theme.colorScheme.error,
                null => theme.colorScheme.outline,
              },
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var k = 0; k < _picked.length; k++)
                ActionChip(
                  label: Text(answer[k]),
                  onPressed: _orderOk == true
                      ? null
                      : () => setState(() {
                          _picked.removeAt(k);
                          _orderOk = null;
                        }),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (var i = 0; i < _pool.length; i++)
              if (!_picked.contains(i))
                ActionChip(
                  label: Text(_pool[i]),
                  onPressed: () => setState(() {
                    _picked.add(i);
                    _orderOk = null;
                  }),
                ),
          ],
        ),
        const SizedBox(height: 24),
        if (_orderOk == false)
          Text(
            'Ще не так. Правильно: ${_word.sentence}',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
        if (_orderOk == true)
          Text(
            'Правильно! ${_word.sentence}',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
        const SizedBox(height: 16),
        if (_orderOk == true)
          FilledButton(onPressed: _next, child: const Text('Далі'))
        else
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => setState(_prepareOrder),
                  child: const Text('Скинути'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: _picked.length == _pool.length
                      ? _checkOrder
                      : null,
                  child: const Text('Перевірити'),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
