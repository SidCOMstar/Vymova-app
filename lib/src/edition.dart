import 'package:flutter/services.dart' show appFlavor;

/// Видання застосунку. Обирається під час збірки:
///   flutter build apk --flavor uk    → Vymova (британська вимова)
///   flutter build apk --flavor usa   → Vymova USA (американська вимова)
///   flutter build apk --flavor de    → Vymova DE (німецька мова)
///   flutter build apk --flavor fr    → Vymova FR (французька мова)
///   flutter build apk --flavor es    → Vymova ES (іспанська мова)
///   flutter build apk --flavor it    → Vymova IT (італійська мова)
/// Код і екрани спільні. UK і USA мають спільні слова й картинки (USA —
/// з американськими замінами), а у Vymova DE, FR, ES і IT свій вміст
/// (lib/src/de/, lib/src/fr/, lib/src/es/, lib/src/it/), свої звуки й модель
/// розпізнавання. VYMOVA_USA / _DE / _FR / _ES / _IT — щоб перевірити видання тестами:
/// flutter test --dart-define=VYMOVA_USA=true
const bool isUsa = appFlavor == 'usa' || bool.fromEnvironment('VYMOVA_USA');
const bool isDe = appFlavor == 'de' || bool.fromEnvironment('VYMOVA_DE');
const bool isFr = appFlavor == 'fr' || bool.fromEnvironment('VYMOVA_FR');
const bool isEs = appFlavor == 'es' || bool.fromEnvironment('VYMOVA_ES');
const bool isIt = appFlavor == 'it' || bool.fromEnvironment('VYMOVA_IT');

/// Англійські видання: спільні слова, картинки й прогрес.
const bool isEnglish = !isDe && !isFr && !isEs && !isIt;

/// Назва застосунку, як її бачить користувач.
const String appName = isDe
    ? 'Vymova DE'
    : isFr
    ? 'Vymova FR'
    : isEs
    ? 'Vymova ES'
    : isIt
    ? 'Vymova IT'
    : isUsa
    ? 'Vymova USA'
    : 'Vymova';

/// Мова синтезу мовлення телефону (запасний голос, якщо нема запису).
const String ttsLanguage = isDe
    ? 'de-DE'
    : isFr
    ? 'fr-FR'
    : isEs
    ? 'es-ES'
    : isIt
    ? 'it-IT'
    : isUsa
    ? 'en-US'
    : 'en-GB';

/// Мова, яку вчимо, в орудному відмінку: «вчу англійську», «німецькою».
const String langName = isDe
    ? 'німецька'
    : isFr
    ? 'французька'
    : isEs
    ? 'іспанська'
    : isIt
    ? 'італійська'
    : 'англійська';
const String langInstr = isDe
    ? 'німецькою'
    : isFr
    ? 'французькою'
    : isEs
    ? 'іспанською'
    : isIt
    ? 'італійською'
    : 'англійською';

/// Папка зі звуками: британські в assets/audio, американські в
/// assets/audio_us, німецькі в assets/audio_de, французькі
/// в assets/audio_fr, іспанські в assets/audio_es, італійські
/// в assets/audio_it (кожна лише у своєму виданні).
String audioAsset(String asset) {
  if (!asset.startsWith('assets/audio/')) return asset;
  final name = asset.substring('assets/audio/'.length);
  if (isDe) return 'assets/audio_de/$name';
  if (isFr) return 'assets/audio_fr/$name';
  if (isEs) return 'assets/audio_es/$name';
  if (isIt) return 'assets/audio_it/$name';
  if (isUsa) return 'assets/audio_us/$name';
  return asset;
}

/// Ім'я файлу зі слова: лише a-z, 0-9 і _ (ä → ae, ß → ss; у Vymova FR і IT
/// ще é → e, у Vymova ES á → a, ñ → ny. У Vymova DE файли з é вже названо
/// через _: x_caf_.ogg).
String fileKey(String word) {
  final w = word
      .toLowerCase()
      .replaceAll('ä', 'ae')
      .replaceAll('ö', 'oe')
      .replaceAll('ü', 'ue')
      .replaceAll('ß', 'ss');
  final key = isEs
      ? foldAccents(w.replaceAll('ñ', 'ny'))
      : isFr || isIt
      ? foldAccents(w)
      : w;
  return key.replaceAll(RegExp('[^a-z0-9]'), '_');
}

/// Ключ слова, у якому видно й наголос: papa → papa, papá → papa1. Потрібен
/// тренажеру звуків і словничку читання Vymova ES та IT, де є обидва слова.
String accentKey(String word) => fileKey(
  isEs || isIt
      ? word.toLowerCase().replaceAllMapped(
          RegExp('[áéíóúàèìòù]'),
          (m) => '${foldAccents(m[0]!)}1',
        )
      : word,
);

/// Французькі, іспанські й італійські літери без значків: é → e, ç → c, œ → oe,
/// ñ → n (малі літери).
String foldAccents(String s) => s
    .replaceAll(RegExp('[àâá]'), 'a')
    .replaceAll('ç', 'c')
    .replaceAll(RegExp('[éèêë]'), 'e')
    .replaceAll(RegExp('[îïíì]'), 'i')
    .replaceAll(RegExp('[ôóò]'), 'o')
    .replaceAll('œ', 'oe')
    .replaceAll('ñ', 'n')
    .replaceAll(RegExp('[ùûúü]'), 'u')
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

/// Текст українською для Vymova ES: «англійською» → «іспанською» тощо.
String esText(String uk) => uk
    .replaceAll('по-англійськи', 'по-іспанськи')
    .replaceAll('по-британськи', 'по-іспанськи')
    .replaceAll('англійськ', 'іспанськ')
    .replaceAll('британці', 'іспанці')
    .replaceAll('британськ', 'іспанськ')
    .replaceAll('Британ', 'Іспан');

/// Текст українською для Vymova IT: «англійською» → «італійською» тощо.
String itText(String uk) => uk
    .replaceAll('по-англійськи', 'по-італійськи')
    .replaceAll('по-британськи', 'по-італійськи')
    .replaceAll('англійськ', 'італійськ')
    .replaceAll('британці', 'італійці')
    .replaceAll('британськ', 'італійськ')
    .replaceAll('Британ', 'Італ');

/// Текст для поточного видання.
String edText(String uk) => isDe
    ? deText(uk)
    : isFr
    ? frText(uk)
    : isEs
    ? esText(uk)
    : isIt
    ? itText(uk)
    : isUsa
    ? usText(uk)
    : uk;
