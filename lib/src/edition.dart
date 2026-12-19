import 'package:flutter/services.dart' show appFlavor;

/// Видання застосунку. Обирається під час збірки:
///   flutter build apk --flavor uk    → Vymova (британська вимова)
///   flutter build apk --flavor usa   → Vymova USA (американська вимова)
/// Код, слова й картинки спільні; різні лише звуки, назва, іконка
/// та американські заміни слів.
/// VYMOVA_USA — щоб перевірити видання USA тестами:
/// flutter test --dart-define=VYMOVA_USA=true
const bool isUsa = appFlavor == 'usa' || bool.fromEnvironment('VYMOVA_USA');

/// Назва застосунку, як її бачить користувач.
const String appName = isUsa ? 'Vymova USA' : 'Vymova';

/// Мова синтезу мовлення телефону (запасний голос, якщо нема запису).
const String ttsLanguage = isUsa ? 'en-US' : 'en-GB';

/// Папка зі звуками Kokoro: британські в assets/audio,
/// американські в assets/audio_us (кожна потрапляє лише у своє видання).
String audioAsset(String asset) => isUsa && asset.startsWith('assets/audio/')
    ? 'assets/audio_us/${asset.substring('assets/audio/'.length)}'
    : asset;

/// Текст українською для Vymova USA: «британські» → «американські».
String usText(String uk) => uk
    .replaceAll('по-британськи', 'по-американськи')
    .replaceAll('британці', 'американці')
    .replaceAll('британськ', 'американськ')
    .replaceAll('Британ', 'Америк');
