import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:repeat/src/pron_score.dart';
import 'package:sherpa_onnx/sherpa_onnx.dart' as so;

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
  });
  test('wrong word is bad', () {
    expect(scorePronunciation('cat', 'dog').verdict, PronVerdict.bad);
    expect(scorePronunciation('water', '').verdict, PronVerdict.bad);
  });
  test('sentence: fraction of words heard', () {
    final r = scorePronunciation('The dog is big.', 'the dog is pig');
    expect(r.score, greaterThanOrEqualTo(85));
    expect(
      scorePronunciation('The dog is big.', 'hello').verdict,
      PronVerdict.bad,
    );
  });

  // Справжнє розпізнавання на ПК (лише коли є модель і тестові wav).
  final model = File('assets/asr/model.int8.onnx');
  final wavDir = Platform.environment['REPEAT_WAVS'];
  test('recognizer on reference audio', () {
    so.initBindings();
    final r = so.OfflineRecognizer(
      so.OfflineRecognizerConfig(
        model: so.OfflineModelConfig(
          nemoCtc: so.OfflineNemoEncDecCtcModelConfig(model: model.path),
          tokens: 'assets/asr/tokens.txt',
          debug: false,
        ),
      ),
    );
    for (final f in Directory(wavDir!).listSync().whereType<File>()) {
      final wave = so.readWave(f.path);
      final padded = Float32List(wave.samples.length + 8000)
        ..setRange(4000, 4000 + wave.samples.length, wave.samples);
      final s = r.createStream();
      s.acceptWaveform(samples: padded, sampleRate: wave.sampleRate);
      r.decode(s);
      final text = r.getResult(s).text;
      s.free();
      final name = f.uri.pathSegments.last.replaceAll('.wav', '');
      final target = name == 's_dog' ? 'The dog reads a book.' : name;
      final res = scorePronunciation(target, text);
      // ignore: avoid_print
      print('$name -> "$text" ${res.score} ${res.verdict}');
    }
    r.free();
  }, skip: !model.existsSync() || wavDir == null);
}
