/// Рівні Vymova IT (окремо від words.dart, щоб зміни IT не зачіпали
/// спільний код і CI збирав лише італійське видання).
library;

import '../words.dart';

const itLevels = <Level>[
  Level('0', 'Рівень 0', 'Перші 50 слів'),
  Level('A1', 'Рівень A1', 'Слова на кожен день'),
  Level('A2', 'Рівень A2', 'Passato prossimo, плани, робота і IT'),
  Level('B1', 'Рівень B1', 'Imperfetto, condizionale, побут, робота і ШІ'),
  Level('B2', 'Рівень B2', 'Ідіоми, congiuntivo, суспільство, IT і ШІ'),
];
