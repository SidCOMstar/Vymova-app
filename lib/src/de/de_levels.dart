/// Рівні Vymova DE (окремо від words.dart, щоб зміни DE не зачіпали
/// спільний код і CI збирав лише німецьке видання).
library;

import '../words.dart';

const deLevels = <Level>[
  Level('0', 'Рівень 0', 'Перші 50 слів'),
  Level('A1', 'Рівень A1', 'Слова на кожен день'),
  Level('A2', 'Рівень A2', 'Perfekt, плани, робота і IT'),
  Level('B1', 'Рівень B1', 'Präteritum, Konjunktiv, побут, робота і ШІ'),
  Level('B2', 'Рівень B2', 'Ідіоми, Konjunktiv II, суспільство, IT і ШІ'),
];
