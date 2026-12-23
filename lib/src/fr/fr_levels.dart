/// Рівні Vymova FR (окремо від words.dart, щоб зміни FR не зачіпали
/// спільний код і CI збирав лише французьке видання).
library;

import '../words.dart';

const frLevels = <Level>[
  Level('0', 'Рівень 0', 'Перші 50 слів'),
  Level('A1', 'Рівень A1', 'Слова на кожен день'),
];
