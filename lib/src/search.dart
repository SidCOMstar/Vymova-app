import 'edition.dart';
import 'words.dart';

/// Українська розкладка ЙЦУКЕН на тих самих клавішах, що й QWERTY.
const _enKeys = "qwertyuiop[]asdfghjkl;'zxcvbnm,.";
const _ukKeys = 'йцукенгшщзхїфівапролджєячсмитьбю';

String _swap(String q, String from, String to) {
  final b = StringBuffer();
  for (final ch in q.split('')) {
    final i = from.indexOf(ch);
    b.write(i < 0 ? ch : to[i]);
  }
  return b.toString();
}

/// Варіанти запиту: як набрано, а також якщо забув перемкнути розкладку
/// («вщп» → «dog», «rsn» → «кіт»).
List<String> searchVariants(String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return const [];
  return {q, _swap(q, _ukKeys, _enKeys), _swap(q, _enKeys, _ukKeys)}.toList();
}

/// Чи підходить слово під запит: англійською, українською, з будь-якою
/// розкладкою. Шукає і в реченні з цим словом.
bool wordMatches(Word w, String query) {
  final variants = searchVariants(query);
  if (variants.isEmpty) return true;
  final fields = [
    w.en.toLowerCase(),
    w.uk.toLowerCase(),
    w.sentence.toLowerCase(),
    w.sentenceUk.toLowerCase(),
  ];
  if (variants.any((v) => fields.any((f) => f.contains(v)))) return true;
  // Vymova FR, ES і IT: «ecole» знаходить «école», «pajaro» — «pájaro»,
  // «citta» — «città».
  return (isFr || isEs || isIt) &&
      variants.any((v) => fields.any((f) => foldAccents(f).contains(v)));
}
