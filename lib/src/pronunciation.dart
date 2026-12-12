import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sherpa_onnx/sherpa_onnx.dart' as so;

import 'pron_score.dart';

/// Офлайн-перевірка вимови: розпізнавач мовлення sherpa-onnx з моделлю
/// NeMo Conformer-CTC small (англійська), яка лежить в assets/asr.
///
/// Усе працює на телефоні, без інтернету. Запис читається з тимчасової
/// папки і нікуди не передається.
class PronunciationChecker {
  so.OfflineRecognizer? _recognizer;
  Future<bool>? _loading;
  bool _failed = false;

  /// Чи вдалося завантажити модель (false, поки не завантажено).
  bool get ready => _recognizer != null;

  /// Завантажує модель у фоні. Безпечно викликати кілька разів.
  Future<bool> warmUp() => _loading ??= _load();

  Future<bool> _load() async {
    if (_failed) return false;
    try {
      so.initBindings();
      final dir = Directory(
        '${(await getApplicationSupportDirectory()).path}/asr',
      );
      await dir.create(recursive: true);
      final model = await _copyAsset('assets/asr/model.int8.onnx', dir);
      final tokens = await _copyAsset('assets/asr/tokens.txt', dir);
      final config = so.OfflineRecognizerConfig(
        model: so.OfflineModelConfig(
          nemoCtc: so.OfflineNemoEncDecCtcModelConfig(model: model),
          tokens: tokens,
          numThreads: 2,
          debug: false,
        ),
      );
      _recognizer = await so.OfflineRecognizer.createAsync(config);
      return true;
    } catch (_) {
      // Нема моделі (локальна збірка без tools/get_asr_model.sh) або
      // телефон її не потягнув: просто працюємо без підказки.
      _failed = true;
      return false;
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
    final recognizer = _recognizer!;
    final address = recognizer.ptr.address;
    final config = recognizer.config;
    try {
      // Розпізнавання займає частку секунди, але робимо його не в
      // головному потоці, щоб інтерфейс не підвисав.
      final heard = await Isolate.run(() {
        so.initBindings();
        final r = so.OfflineRecognizer.fromPtr(
          ptr: Pointer.fromAddress(address),
          config: config,
        );
        final wave = so.readWave(wavPath);
        if (wave.samples.isEmpty) return '';
        // Тиша на краях допомагає розпізнавачу з короткими словами.
        final padded = Float32List(wave.samples.length + 8000)
          ..setRange(4000, 4000 + wave.samples.length, wave.samples);
        final stream = r.createStream();
        stream.acceptWaveform(samples: padded, sampleRate: wave.sampleRate);
        r.decode(stream);
        final text = r.getResult(stream).text;
        stream.free();
        return text;
      });
      return scorePronunciation(target, heard);
    } catch (_) {
      return null;
    }
  }
}
