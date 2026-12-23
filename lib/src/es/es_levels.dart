/// Рівні Vymova ES (окремо від words.dart, щоб зміни ES не зачіпали
/// спільний код і CI збирав лише іспанське видання).
library;

import '../words.dart';

const esLevels = <Level>[
  Level('0', 'Рівень 0', 'Перші 50 слів'),
  Level('A1', 'Рівень A1', 'Слова на кожен день'),
];
