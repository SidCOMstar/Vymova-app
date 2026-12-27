import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sherpa_onnx/sherpa_onnx.dart' as so;

import 'edition.dart';
import 'pron_score.dart';

/// Офлайн-перевірка вимови: розпізнавач мовлення sherpa-onnx з моделлю
/// Zipformer small (англійська, ~28 МБ), яка лежить в assets/asr.
/// У Vymova DE — німецька NeMo FastConformer (~136 МБ) в assets/asr_de;
/// підказки (hotwords) вона не підтримує, тож там лише перший прохід.
/// У Vymova FR — французька Kroko (~68 МБ) в assets/asr_fr: потокова
/// модель (OnlineRecognizer), теж без підказок.
/// У Vymova ES — іспанська NeMo FastConformer (~136 МБ) в assets/asr_es,
/// працює так само, як німецька.
///
/// У Vymova IT — багатомовна NeMo FastConformer (~138 МБ) в assets/asr_it,
/// теж без підказок. Вона може відповісти кирилицею (див. it_sound.dart).
///
/// Два проходи: спершу розпізнавач слухає без підказки (так, як почув би
/// носій мови), а якщо не почув слово, то ще раз із підказкою очікуваного
/// слова. Упізнав лише з підказкою = «майже».
///
/// Усе працює на телефоні, без інтернету. Запис нікуди не передається.
class PronunciationChecker {
  /// Моделі NVIDIA NeMo: інший тип, без підказок.
  static const _isNemo = isDe || isEs || isIt;

  static const _suffix = isFr ? '.onnx' : '.int8.onnx';
  static const _files = [
    'encoder$_suffix',
    'decoder$_suffix',
    'joiner$_suffix',
    'tokens.txt',
  ];

  static const _assetDir = isDe
      ? 'assets/asr_de'
      : isFr
      ? 'assets/asr_fr'
      : isEs
      ? 'assets/asr_es'
      : isIt
      ? 'assets/asr_it'
      : 'assets/asr';

  so.OfflineRecognizer? _recognizer;

  /// Потоковий розпізнавач Vymova FR (решта видань має [_recognizer]).
  so.OnlineRecognizer? _online;
  Set<String> _tokens = const {};
  Future<bool>? _loading;

  /// Дані останнього запису для діагностики (Налаштування).
  String lastInfo = 'Ще не було запису';

  /// Завантажує модель у фоні. Безпечно викликати кілька разів.
  Future<bool> warmUp() => _loading ??= _load();

  Future<bool> _load() async {
    try {
      so.initBindings();
      final dir = Directory(
        '${(await getApplicationSupportDirectory()).path}/asr',
      );
      await dir.create(recursive: true);
      final paths = <String, String>{
        for (final f in _files) f: await _copyAsset('$_assetDir/$f', dir),
      };
      _tokens = (await File(paths['tokens.txt']!).readAsLines())
          .map((l) => l.split(' ').first)
          .where((t) => t.isNotEmpty)
          .toSet();
      if (isFr) {
        _online = await _createOnline(paths);
        return true;
      }
      final config = so.OfflineRecognizerConfig(
        model: so.OfflineModelConfig(
          transducer: so.OfflineTransducerModelConfig(
            encoder: paths['encoder$_suffix']!,
            decoder: paths['decoder$_suffix']!,
            joiner: paths['joiner$_suffix']!,
          ),
          tokens: paths['tokens.txt']!,
          modelType: _isNemo ? 'nemo_transducer' : '',
          numThreads: 2,
          debug: false,
        ),
        // Модель Vymova IT перевірено саме з greedy_search.
        decodingMethod: isIt ? 'greedy_search' : 'modified_beam_search',
        hotwordsScore: 4,
      );
      _recognizer = await so.OfflineRecognizer.createAsync(config);
      return true;
    } catch (_) {
      // Нема моделі (локальна збірка без tools/get_asr_model.sh) або
      // телефон її не потягнув: просто працюємо без підказки.
      return false;
    }
  }

  static Future<so.OnlineRecognizer> _createOnline(
    Map<String, String> paths,
  ) async {
    final config = onlineConfig(
      encoder: paths['encoder$_suffix']!,
      decoder: paths['decoder$_suffix']!,
      joiner: paths['joiner$_suffix']!,
      tokens: paths['tokens.txt']!,
    );
    // Модель відкривається помітний час: робимо це не в головному потоці.
    final address = await Isolate.run(() {
      so.initBindings();
      return so.OnlineRecognizer(config).ptr.address;
    });
    return so.OnlineRecognizer.fromPtr(
      ptr: Pointer.fromAddress(address),
      config: config,
    );
  }

  /// Перевірка у Vymova FR: один прохід потоковою моделлю.
  Future<PronResult?> _checkOnline(String wavPath, String target) async {
    final address = _online!.ptr.address;
    final config = _online!.config;
    try {
      final (plain, info) = await Isolate.run(() {
        so.initBindings();
        final r = so.OnlineRecognizer.fromPtr(
          ptr: Pointer.fromAddress(address),
          config: config,
        );
        final audio = loadSamples(wavPath);
        if (audio == null) return ('', 'Порожній запис');
        return (decodeOnline(r, audio), audio.info);
      });
      lastInfo = '$info. Почуто: «$plain»';
      return scorePronunciation(target, plain);
    } catch (_) {
      return null;
    }
  }

  /// Модель має бути звичайним файлом: копіюємо з assets один раз.
  Future<String> _copyAsset(String asset, Directory dir) async {
    final data = await rootBundle.load(asset);
    final file = File('${dir.path}/${asset.split('/').last}');
    if (!await file.exists() || await file.length() != data.lengthInBytes) {
      await file.writeAsBytes(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
        flush: true,
      );
    }
    return file.path;
  }

  /// Розпізнає запис [wavPath] і порівнює з [target].
  /// Повертає null, якщо перевірка недоступна.
  Future<PronResult?> check(String wavPath, String target) async {
    if (!await warmUp()) return null;
    if (isFr) return _checkOnline(wavPath, target);
    final recognizer = _recognizer!;
    final address = recognizer.ptr.address;
    final config = recognizer.config;
    final hotword = _isNemo ? null : toHotword(target, _tokens);
    try {
      // Розпізнавання займає частку секунди, але робимо його не в
      // головному потоці, щоб інтерфейс не підвисав.
      final (plain, hinted, info) = await Isolate.run(() {
        so.initBindings();
        final r = so.OfflineRecognizer.fromPtr(
          ptr: Pointer.fromAddress(address),
          config: config,
        );
        final audio = loadSamples(wavPath);
        if (audio == null) return ('', null, 'Порожній запис');
        final plain = decodeSamples(r, audio);
        final hinted = hotword == null
            ? null
            : decodeSamples(r, audio, hotword: hotword);
        return (plain, hinted, audio.info);
      });
      lastInfo =
          '$info. Почуто: «$plain»'
          '${hinted == null ? '' : ', з підказкою: «$hinted»'}';
      final p = scorePronunciation(target, plain);
      if (p.verdict == PronVerdict.good || hinted == null) return p;
      return combineResults(p, scorePronunciation(target, hinted));
    } catch (_) {
      return null;
    }
  }

  /// Тренажер звуків: чи почув розпізнавач [target], чи його пару
  /// [other]. Спершу слухає без підказки; якщо не почув жодного з двох,
  /// то вдруге обирає між ними двома (підказка однакова для обох).
  Future<PairResult?> checkPair(
    String wavPath,
    String target,
    String other,
  ) async {
    // У Vymova FR тренажера звуків ще нема.
    if (isFr || !await warmUp()) return null;
    final recognizer = _recognizer!;
    final address = recognizer.ptr.address;
    final config = recognizer.config;
    // Моделі NeMo підказок не підтримують: лише звичайне розпізнавання.
    final ht = _isNemo ? null : toHotword(target, _tokens);
    final ho = _isNemo ? null : toHotword(other, _tokens);
    final hotwords = ht == null || ho == null ? null : '$ht/$ho';
    try {
      final (plain, hinted, info) = await Isolate.run(() {
        so.initBindings();
        final r = so.OfflineRecognizer.fromPtr(
          ptr: Pointer.fromAddress(address),
          config: config,
        );
        final audio = loadSamples(wavPath);
        if (audio == null) return ('', null, 'Порожній запис');
        final plain = decodeSamples(r, audio);
        final hinted =
            hotwords == null ||
                classifyPair(plain, target, other) != PairHeard.unclear
            ? null
            : decodeSamples(r, audio, hotword: hotwords);
        return (plain, hinted, audio.info);
      });
      lastInfo =
          '$info. Почуто: «$plain»'
          '${hinted == null ? '' : ', з вибором із двох: «$hinted»'}';
      final v = classifyPair(plain, target, other);
      if (v != PairHeard.unclear || hinted == null) {
        return PairResult(plain.trim(), v);
      }
      final hv = classifyPair(hinted, target, other);
      return PairResult(plain.trim(), hv, withHint: hv != PairHeard.unclear);
    } catch (_) {
      return null;
    }
  }
}

/// Запис, готовий для розпізнавача.
class LoadedAudio {
  LoadedAudio(this.samples, this.sampleRate, this.info);

  final Float32List samples;
  final int sampleRate;

  /// «16000 Гц, 1.2 с, гучність 35%» для діагностики.
  final String info;
}

/// Підсилення тихого запису. Гучність міряємо за вікнами по 20 мс і беремо
/// ту, яку перевищує лише десята частина з них: один клац чи стук більше не
/// заважає підсилити тихий голос.
double recordingGain(Float32List s, int rate) {
  final size = max(1, rate ~/ 50);
  final peaks = <double>[];
  for (var i = 0; i + size <= s.length; i += size) {
    var p = 0.0;
    for (var j = i; j < i + size; j++) {
      final a = s[j].abs();
      if (a > p) p = a;
    }
    peaks.add(p);
  }
  if (peaks.isEmpty) return 1;
  peaks.sort();
  final level = peaks[((peaks.length - 1) * 0.9).floor()];
  return (0.35 / max(level, 1e-4)).clamp(1.0, 30.0);
}

/// Підсилений клац не вилітає за межі: усе вище 0,8 плавно стискається.
double softLimit(double v) {
  final a = v.abs();
  if (a <= 0.8) return v;
  final t = exp(-2 * (a - 0.8) / 0.2);
  return v.sign * (0.8 + 0.2 * (1 - t) / (1 + t));
}

/// Читає wav і підсилює тихий запис до однакової гучності. null, якщо
/// запис порожній. Частоту беремо з файлу: деякі телефони (Samsung)
/// можуть записати не 16 кГц, а розпізнавач сам перетворить частоту.
LoadedAudio? loadSamples(String wavPath) {
  final wave = so.readWave(wavPath);
  final s = wave.samples;
  final rate = wave.sampleRate;
  if (s.isEmpty || rate <= 0) return null;
  var peak = 0.0;
  for (final v in s) {
    final a = v.abs();
    if (a > peak) peak = a;
  }
  final gain = recordingGain(s, rate);
  // Тиша на краях (0,25 с і 0,5 с) допомагає з короткими словами.
  // Модель Vymova IT без секунди тиші з обох боків губить окремі слова.
  final pre = isIt ? rate : rate ~/ 4;
  final post = isIt ? rate : pre * 2;
  final out = Float32List(pre + s.length + post);
  for (var i = 0; i < s.length; i++) {
    out[pre + i] = softLimit(s[i] * gain);
  }
  final info =
      '$rate Гц, ${(s.length / rate).toStringAsFixed(1)} с, '
      'гучність ${(peak * 100).round()}%';
  return LoadedAudio(out, rate, info);
}

typedef _WithHotwordsNative = Pointer<Void> Function(
  Pointer<Void>,
  Pointer<Utf8>,
);
typedef _WithHotwords = Pointer<Void> Function(Pointer<Void>, Pointer<Utf8>);

_WithHotwords? _withHotwords;

/// Потік з підказкою: у Dart-обгортці sherpa-onnx цієї функції нема,
/// тому кличемо її з бібліотеки напряму.
so.OfflineStream _streamWithHotwords(so.OfflineRecognizer r, String hotword) {
  _withHotwords ??= DynamicLibrary.open('libsherpa-onnx-c-api.so')
      .lookupFunction<_WithHotwordsNative, _WithHotwords>(
        'SherpaOnnxCreateOfflineStreamWithHotwords',
      );
  final text = hotword.toNativeUtf8();
  final p = _withHotwords!(Pointer.fromAddress(r.ptr.address), text);
  calloc.free(text);
  if (p == nullptr) throw Exception('Failed to create stream');
  return so.OfflineStream(ptr: Pointer.fromAddress(p.address));
}

/// Розпізнає [audio]. З [hotword] розпізнавач чекає цей текст.
String decodeSamples(
  so.OfflineRecognizer r,
  LoadedAudio audio, {
  String? hotword,
}) {
  final stream = hotword == null
      ? r.createStream()
      : _streamWithHotwords(r, hotword);
  stream.acceptWaveform(samples: audio.samples, sampleRate: audio.sampleRate);
  r.decode(stream);
  final text = r.getResult(stream).text;
  stream.free();
  return text;
}

/// Налаштування потокової моделі Vymova FR.
so.OnlineRecognizerConfig onlineConfig({
  required String encoder,
  required String decoder,
  required String joiner,
  required String tokens,
}) => so.OnlineRecognizerConfig(
  model: so.OnlineModelConfig(
    transducer: so.OnlineTransducerModelConfig(
      encoder: encoder,
      decoder: decoder,
      joiner: joiner,
    ),
    tokens: tokens,
    numThreads: 2,
    debug: false,
  ),
  enableEndpoint: false,
);

/// Розпізнає [audio] потоковою моделлю: увесь запис одразу і секунда тиші,
/// щоб модель дослухала останній звук.
String decodeOnline(so.OnlineRecognizer r, LoadedAudio audio) {
  final stream = r.createStream();
  stream.acceptWaveform(samples: audio.samples, sampleRate: audio.sampleRate);
  stream.acceptWaveform(
    samples: Float32List(audio.sampleRate),
    sampleRate: audio.sampleRate,
  );
  stream.inputFinished();
  while (r.isReady(stream)) {
    r.decode(stream);
  }
  final text = r.getResult(stream).text;
  stream.free();
  return text;
}
