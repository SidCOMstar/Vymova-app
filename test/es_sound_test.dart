import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/es/es_sound.dart';
import 'package:repeat/src/pron_score.dart';

String _key(String s) => esWords(s).map(esSound).join();

void main() {
  test('однакові на слух слова мають однаковий ключ', () {
    for (final (a, b) in [
      ('vaca', 'baca'),
      ('hola', 'ola'),
      ('calle', 'caye'),
      ('queso', 'keso'),
      ('gente', 'jente'),
      ('caza', 'casa'),
      ('piscina', 'pisina'),
      ('mamá', 'mama'),
      ('sí', 'si'),
      ('dieciséis', '16'),
      ('treinta y dos', '32'),
      ('doscientos', '200'),
      ('las ocho', 'las 8'),
      ('la profesora', 'La Profra.'),
      ('el profesor', 'El Prof.'),
      ('el número', 'El No.'),
      ('la droguería', 'La doctor guería.'),
      ('escáner', 'Scáner'),
      ('claxon', 'Clackson'),
    ]) {
      expect(_key(a), _key(b), reason: '$a = $b');
    }
  });

  test('різні звуки лишаються різними', () {
    for (final (a, b) in [
      ('pero', 'perro'),
      ('caro', 'carro'),
      ('año', 'ano'),
      ('gato', 'jato'),
      ('guerra', 'jerra'),
      ('coche', 'coque'),
      ('mesa', 'misa'),
      ('hoja', 'olla'),
    ]) {
      expect(_key(a), isNot(_key(b)), reason: '$a ≠ $b');
    }
  });

  test('числа словами', () {
    expect(esNumber(0), 'cero');
    expect(esNumber(22), 'veintidós');
    expect(esNumber(31), 'treinta y uno');
    expect(esNumber(90), 'noventa');
    expect(esNumber(100), 'cien');
    expect(esNumber(101), 'ciento uno');
    expect(esNumber(500), 'quinientos');
    expect(esNumber(1000), 'mil');
    expect(esNumber(2026), 'dos mil veintiséis');
  });

  test('імена файлів без значків', () {
    expect(fileKey('niño'), 'ninyo');
    expect(fileKey('sándwich'), 'sandwich');
    expect(fileKey('pingüino'), 'pingueino');
  }, skip: isEs ? null : 'лише Vymova ES');

  test('оцінка у Vymova ES порівнює звуки', () {
    expect(scorePronunciation('la vaca', 'La baca.').score, 100);
    expect(scorePronunciation('el gato', 'elgato').score, 100);
    expect(scorePronunciation('perro', 'pero').score, lessThan(85));
    expect(scorePronunciation('el gato', 'buenos').verdict, PronVerdict.bad);
    // Скорочення, якими розпізнавач записує цілі слова.
    expect(scorePronunciation('el kilómetro', 'El Km.').score, 100);
    expect(scorePronunciation('el rúter', 'El Router.').score, 100);
    expect(scorePronunciation('gracias', '').score, 0);
  }, skip: isEs ? null : 'лише Vymova ES');
}
