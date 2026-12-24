/// Розділ «Правила мови»: довідник вимови, правопису, граматики, часів
/// і особливостей. У кожного видання свої теми. Файли *_grammar.dart
/// створює tools/grammar/build_grammar.py з tools/grammar/content/*.txt.
library;

import 'de/de_grammar.dart';
import 'edition.dart';
import 'en_grammar.dart';
import 'es/es_grammar.dart';
import 'fr/fr_grammar.dart';
import 'it/it_grammar.dart';

/// Частини довідника в порядку показу.
enum GrammarPart {
  sound('Вимова'),
  spell('Правопис'),
  gram('Граматика'),
  verb('Часи й дієслова'),
  nuance('Особливості мови');

  const GrammarPart(this.title);
  final String title;
}

/// Шматок пояснення. У тексті **зірочки** виділяють жирним.
sealed class GrammarBlock {
  const GrammarBlock();
}

class GText extends GrammarBlock {
  const GText(this.text);
  final String text;
}

/// На що звернути увагу, типова помилка українців.
class GTip extends GrammarBlock {
  const GTip(this.text);
  final String text;
}

/// Таблиця: перший рядок — заголовки.
class GTable extends GrammarBlock {
  const GTable(this.rows);
  final List<List<String>> rows;
}

/// Приклад з перекладом, його можна послухати.
class GEx extends GrammarBlock {
  const GEx(this.text, this.uk);
  final String text;
  final String uk;

  /// Файл названо за текстом: зміниться приклад — знадобиться новий запис.
  String get asset => 'assets/audio/t_${accentKey(text)}.ogg';
}

class GrammarTopic {
  const GrammarTopic({
    required this.id,
    required this.part,
    required this.level,
    required this.title,
    required this.titleUk,
    required this.blocks,
  });

  final String id;
  final GrammarPart part;

  /// Рівень, на якому тема потрібна: A1…B2.
  final String level;
  final String title;
  final String titleUk;
  final List<GrammarBlock> blocks;
}

/// Теми поточного видання.
const List<GrammarTopic> grammarTopics = isDe
    ? deGrammar
    : isFr
    ? frGrammar
    : isEs
    ? esGrammar
    : isIt
    ? itGrammar
    : enGrammar;
