import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/edition.dart';
import 'package:repeat/src/pron_score.dart';
import 'package:repeat/src/pronunciation.dart';
import 'package:sherpa_onnx/sherpa_onnx.dart' as so;

// Vymova FR, ES і IT порівнюють звуки, а не літери: їхні правила
// в fr_sound_test.dart, es_sound_test.dart та it_sound_test.dart.
const _letters = isFr || isEs || isIt
    ? 'порівнюються звуки, а не літери'
    : null;

void main() {
  test('exact word is 100', () {
    expect(scorePronunciation('dog', 'Dog.').score, 100);
    expect(scorePronunciation('dog', 'Dog.').verdict, PronVerdict.good);
  });
  test('tails are tolerated', () {
    expect(scorePronunciation('fast', 'faster').verdict, PronVerdict.good);
    expect(
      scorePronunciation('window', 'wind over').verdict,
      isNot(PronVerdict.bad),
    );
  }, skip: _letters);
  test('wrong word is bad', () {
    expect(scorePronunciation('cat', 'dog').verdict, PronVerdict.bad);
    expect(scorePronunciation('water', '').verdict, PronVerdict.bad);
  });
  test('sentence: fraction of words heard', () {
    final r = scorePronunciation('The dog is big.', 'the dog is pig');
    expect(r.score, greaterThanOrEqualTo(85));
    expect(
      scorePronunciation('My dog drinks hot tea.', 'my dog drinks hot').verdict,
      PronVerdict.close,
    );
    expect(
      scorePronunciation('The dog is big.', 'hello').verdict,
      PronVerdict.bad,
    );
  });

  test('hotword tokens', () {
    final tokens = {'▁do', '▁Do', 'or', '▁the', '▁dog', '▁I', '▁'};
    expect(toHotwords(['door'], tokens), '▁do or/▁Do or');
    // «The» великою літерою цими токенами не складеш: лишається одна.
    expect(toHotwords(['The dog.'], tokens), '▁the ▁dog :1.5');
    expect(toHotwords(['I do'], tokens), '▁I ▁do :1.5');
    expect(toHotwords(['x'], tokens), isNull);
    expect(toHotwords(['door', 'x'], tokens), isNull);
  }, skip: isEnglish ? null : 'підказки лише в англійської моделі');
  test('hinted result is capped at close', () {
    const plain = PronResult(heard: 'do', score: 67);
    final r = combineResults(
      plain,
      const PronResult(heard: 'door', score: 100),
    );
    expect(r.score, 84);
    expect(r.withHint, isTrue);
    expect(r.verdict, PronVerdict.close);
    expect(combineResults(plain, null), same(plain));
  });

  // Справжнє розпізнавання на ПК (лише коли є модель і тестові wav).
  final model = File('assets/asr/encoder.onnx');
  final wavDir = Platform.environment['REPEAT_WAVS'];
  test('recognizer on reference audio', () {
    so.initBindings();
    final r = so.OnlineRecognizer(
      onlineConfig(
        encoder: 'assets/asr/encoder.onnx',
        decoder: 'assets/asr/decoder.onnx',
        joiner: 'assets/asr/joiner.onnx',
        tokens: 'assets/asr/tokens.txt',
      ),
    );
    final tokens = File('assets/asr/tokens.txt')
        .readAsLinesSync()
        .map((l) => l.split(' ').first)
        .toSet();
    for (final f in Directory(wavDir!).listSync().whereType<File>()) {
      final samples = loadSamples(f.path)!;
      // ignore: avoid_print
      print(samples.info);
      final name = f.uri.pathSegments.last.replaceAll('.wav', '');
      final target = name == 's_dog' ? 'The dog reads a book.' : name;
      final plain = decodeOnline(r, samples);
      final hinted = decodeOnline(
        r,
        samples,
        hotwords: toHotwords([target], tokens)!,
      );
      // Чуже слово з підказкою не має проходити.
      final wrong = decodeOnline(
        r,
        samples,
        hotwords: toHotwords([name == 'green' ? 'milk' : 'green'], tokens)!,
      );
      final res = combineResults(
        scorePronunciation(target, plain),
        scorePronunciation(target, hinted),
      );
      // ignore: avoid_print
      print(
        '$name: "$plain" / hint "$hinted" -> ${res.score} '
        '${res.verdict}; as green: "$wrong"',
      );
      expect(
        scorePronunciation(name == 'green' ? 'milk' : 'green', wrong).verdict,
        isNot(PronVerdict.good),
      );
    }
    r.free();
  }, skip: !isEnglish || !model.existsSync() || wavDir == null);

  test('a short word that became another word is not good', () {
    for (final (said, heard) in [
      ('car', 'card'),
      ('can', "can't"),
      ('for', 'forty'),
      ('the', 'they'),
      ('see', 'seed'),
    ]) {
      expect(
        scorePronunciation(said, heard).verdict,
        PronVerdict.close,
        reason: '$said → $heard',
      );
    }
    for (final (said, heard) in [
      ('dog', 'doggy'),
      ('cat', 'cats'),
      ('fast', 'faster'),
      ('wind', 'windy'),
    ]) {
      expect(
        scorePronunciation(said, heard).verdict,
        PronVerdict.good,
        reason: '$said → $heard',
      );
    }
  }, skip: _letters);
}
