import 'package:flutter/services.dart' show appFlavor;

/// Видання застосунку. Обирається під час збірки:
///   flutter build apk --flavor uk    → Vymova (британська вимова)
///   flutter build apk --flavor usa   → Vymova USA (американська вимова)
///   flutter build apk --flavor de    → Vymova DE (німецька мова)
///   flutter build apk --flavor fr    → Vymova FR (французька мова)
/// Код і екрани спільні. UK і USA мають спільні слова й картинки (USA —
/// з американськими замінами), а у Vymova DE і Vymova FR свій вміст
/// (lib/src/de/, lib/src/fr/), свої звуки й модель розпізнавання.
/// VYMOVA_USA / VYMOVA_DE / VYMOVA_FR — щоб перевірити видання тестами:
/// flutter test --dart-define=VYMOVA_USA=true
const bool isUsa = appFlavor == 'usa' || bool.fromEnvironment('VYMOVA_USA');
const bool isDe = appFlavor == 'de' || bool.fromEnvironment('VYMOVA_DE');
const bool isFr = appFlavor == 'fr' || bool.fromEnvironment('VYMOVA_FR');

/// Англійські видання: спільні слова, картинки й прогрес.
const bool isEnglish = !isDe && !isFr;

/// Назва застосунку, як її бачить користувач.
const String appName = isDe
    ? 'Vymova DE'
    : isFr
    ? 'Vymova FR'
    : isUsa
    ? 'Vymova USA'
    : 'Vymova';

/// Мова синтезу мовлення телефону (запасний голос, якщо нема запису).
const String ttsLanguage = isDe
    ? 'de-DE'
    : isFr
    ? 'fr-FR'
    : isUsa
    ? 'en-US'
    : 'en-GB';

/// Мова, яку вчимо, в орудному відмінку: «вчу англійську», «німецькою».
const String langName = isDe
    ? 'німецька'
    : isFr
    ? 'французька'
    : 'англійська';
const String langInstr = isDe
    ? 'німецькою'
    : isFr
    ? 'французькою'
    : 'англійською';

/// Папка зі звуками: британські в assets/audio, американські в
/// assets/audio_us, німецькі в assets/audio_de, французькі
/// в assets/audio_fr (кожна лише у своєму виданні).
String audioAsset(String asset) {
  if (!asset.startsWith('assets/audio/')) return asset;
  final name = asset.substring('assets/audio/'.length);
  if (isDe) return 'assets/audio_de/$name';
  if (isFr) return 'assets/audio_fr/$name';
  if (isUsa) return 'assets/audio_us/$name';
  return asset;
}

/// Ім'я файлу зі слова: лише a-z, 0-9 і _ (ä → ae, ß → ss; у Vymova FR
/// ще é → e. У Vymova DE файли з é вже названо через _: x_caf_.ogg).
String fileKey(String word) {
  final w = word
      .toLowerCase()
      .replaceAll('ä', 'ae')
      .replaceAll('ö', 'oe')
      .replaceAll('ü', 'ue')
      .replaceAll('ß', 'ss');
  return (isFr ? foldAccents(w) : w).replaceAll(RegExp('[^a-z0-9]'), '_');
}

/// Французькі літери без значків: é → e, ç → c, œ → oe (малі літери).
String foldAccents(String s) => s
    .replaceAll(RegExp('[àâ]'), 'a')
    .replaceAll('ç', 'c')
    .replaceAll(RegExp('[éèêë]'), 'e')
    .replaceAll(RegExp('[îï]'), 'i')
    .replaceAll('ô', 'o')
    .replaceAll('œ', 'oe')
    .replaceAll(RegExp('[ùû]'), 'u')
    .replaceAll('’', "'");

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

/// Текст українською для Vymova FR: «англійською» → «французькою» тощо.
String frText(String uk) => uk
    .replaceAll('по-англійськи', 'по-французьки')
    .replaceAll('по-британськи', 'по-французьки')
    .replaceAll('англійськ', 'французьк')
    .replaceAll('британці', 'французи')
    .replaceAll('британськ', 'французьк')
    .replaceAll('Британ', 'Франц');

/// Текст для поточного видання.
String edText(String uk) => isDe
    ? deText(uk)
    : isFr
    ? frText(uk)
    : isUsa
    ? usText(uk)
    : uk;
