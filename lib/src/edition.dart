import 'package:flutter/services.dart' show appFlavor;

/// Видання застосунку. Обирається під час збірки:
///   flutter build apk --flavor uk    → Vymova (британська вимова)
///   flutter build apk --flavor usa   → Vymova USA (американська вимова)
///   flutter build apk --flavor de    → Vymova DE (німецька мова)
/// Код і екрани спільні. UK і USA мають спільні слова й картинки (USA —
/// з американськими замінами), а у Vymova DE свій німецький вміст
/// (lib/src/de/), свої звуки й модель розпізнавання.
/// VYMOVA_USA / VYMOVA_DE — щоб перевірити видання тестами:
/// flutter test --dart-define=VYMOVA_USA=true
const bool isUsa = appFlavor == 'usa' || bool.fromEnvironment('VYMOVA_USA');
const bool isDe = appFlavor == 'de' || bool.fromEnvironment('VYMOVA_DE');

/// Назва застосунку, як її бачить користувач.
const String appName = isDe
    ? 'Vymova DE'
    : isUsa
    ? 'Vymova USA'
    : 'Vymova';

/// Мова синтезу мовлення телефону (запасний голос, якщо нема запису).
const String ttsLanguage = isDe
    ? 'de-DE'
    : isUsa
    ? 'en-US'
    : 'en-GB';

/// Мова, яку вчимо, в орудному відмінку: «вчу англійську», «німецькою».
const String langName = isDe ? 'німецька' : 'англійська';
const String langInstr = isDe ? 'німецькою' : 'англійською';

/// Папка зі звуками: британські в assets/audio, американські в
/// assets/audio_us, німецькі в assets/audio_de (кожна лише у своєму виданні).
String audioAsset(String asset) {
  if (!asset.startsWith('assets/audio/')) return asset;
  final name = asset.substring('assets/audio/'.length);
  if (isDe) return 'assets/audio_de/$name';
  if (isUsa) return 'assets/audio_us/$name';
  return asset;
}

/// Ім'я файлу зі слова: лише a-z, 0-9 і _ (ä → ae, ß → ss).
String fileKey(String word) => word
    .toLowerCase()
    .replaceAll('ä', 'ae')
    .replaceAll('ö', 'oe')
    .replaceAll('ü', 'ue')
    .replaceAll('ß', 'ss')
    .replaceAll(RegExp('[^a-z0-9]'), '_');

/// Текст українською для Vymova USA: «британські» → «американські».
String usText(String uk) => uk
    .replaceAll('по-британськи', 'по-американськи')
    .replaceAll('британці', 'американці')
    .replaceAll('британськ', 'американськ')
    .replaceAll('Британ', 'Америк');

/// Текст українською для Vymova DE: «англійською» → «німецькою» тощо.
String deText(String uk) => uk
    .replaceAll('по-англійськи', 'по-німецьки')
    .replaceAll('по-британськи', 'по-німецьки')
    .replaceAll('англійськ', 'німецьк')
    .replaceAll('британці', 'німці')
    .replaceAll('британськ', 'німецьк')
    .replaceAll('Британією', 'Німеччиною')
    .replaceAll('Британ', 'Німеччин');

/// Текст для поточного видання.
String edText(String uk) => isDe
    ? deText(uk)
    : isUsa
    ? usText(uk)
    : uk;
