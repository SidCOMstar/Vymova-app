import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import 'edition.dart';
import 'pronunciation.dart';

/// Еталон (вбудований запис Kokoro, а якщо його нема, синтез мовлення
/// телефону en-GB / en-US), запис голосу і програвання.
///
/// Записи живуть лише в тимчасовій папці: файл стирається при переході
/// до наступного слова, а вся папка очищується при старті й закритті.
class AudioService {
  final _tts = FlutterTts();
  final _recorder = AudioRecorder();
  final _player = AudioPlayer();
  Directory? _dir;
  String? _lastRecording;

  /// Офлайн-підказка: що почув розпізнавач мовлення.
  final pronunciation = PronunciationChecker();

  String? get lastRecording => _lastRecording;

  /// true, поки застосунок згорнутий (або екран вимкнено). Тоді жоден звук
  /// не грає і мікрофон не пише; екрани слухають це й зупиняють вправу.
  final hidden = ValueNotifier<bool>(false);
  AppLifecycleListener? _lifecycle;

  Future<void> init() async {
    _dir = Directory('${(await getTemporaryDirectory()).path}/recordings');
    await clearAll();
    await _dir!.create(recursive: true);
    await _tts.setLanguage(ttsLanguage);
    await _tts.setSpeechRate(0.4);
    await _tts.awaitSpeakCompletion(true);
    _lifecycle ??= AppLifecycleListener(
      onHide: _onHide,
      onShow: () => hidden.value = false,
    );
    // Модель вантажиться у фоні, щоб перше слово не чекало.
    pronunciation.warmUp();
  }

  Future<bool> hasMicPermission() => _recorder.hasPermission();

  /// Номер поточного звуку. Кожна нова команда (стоп, еталон, запис)
  /// збільшує його, і старий ланцюжок, що ще чекає (повільний телефон
  /// вантажить файл), бачить це і більше нічого не грає.
  int _gen = 0;
  Completer<void> _interrupted = Completer<void>();

  int _interrupt() {
    _gen++;
    if (!_interrupted.isCompleted) _interrupted.complete();
    _interrupted = Completer<void>();
    return _gen;
  }

  /// Програє еталон: файл [asset] з assets/audio, або TTS телефону,
  /// якщо файлу нема чи він не відкрився.
  Future<void> speakReference(String text, {String? asset}) =>
      _speak(_interrupt(), text, asset);

  /// Застосунок згорнули: усе зупиняємо одразу, навіть якщо екран
  /// ще чекає кінця звуку чи тиші в записі.
  Future<void> _onHide() async {
    hidden.value = true;
    _interrupt();
    await _player.stop();
    await _tts.stop();
    if (await _recorder.isRecording()) {
      // Недописаний запис видаляємо одразу, а не при закритті застосунку.
      final path = await _recorder.stop();
      if (path != null) {
        final f = File(path);
        if (await f.exists()) await f.delete();
      }
    }
    await deleteLast();
  }

  Future<void> _speak(int gen, String text, String? asset) async {
    if (hidden.value) return;
    if (asset != null) asset = audioAsset(asset);
    await _player.stop();
    await _tts.stop();
    if (gen != _gen) return;
    if (asset != null && !_missingAssets.contains(asset)) {
      try {
        await _player.setAsset(asset);
        if (gen != _gen) return;
        await _playToEnd(gen);
        return;
      } catch (_) {
        if (gen != _gen) return;
        _missingAssets.add(asset);
      }
    }
    await _tts.speak(text);
  }

  final _missingAssets = <String>{};

  Future<void> _playToEnd(int gen) async {
    final done = _player.playerStateStream
        .firstWhere((s) => s.processingState == ProcessingState.completed)
        .timeout(
          const Duration(seconds: 20),
          onTimeout: () => _player.playerState,
        );
    _player.play();
    await Future.any([done, _interrupted.future]);
    // Якщо тим часом почався інший звук, його не чіпаємо.
    if (gen == _gen) await _player.stop();
  }

  Future<void> startRecording() async {
    final gen = _interrupt();
    await _player.stop();
    await _tts.stop();
    await deleteLast();
    if (hidden.value) return;
    final path =
        '${_dir!.path}/rec_${DateTime.now().millisecondsSinceEpoch}.wav';
    // Поки чекали, застосунок могли згорнути: тоді не вмикаємо мікрофон.
    if (hidden.value || gen != _gen) return;
    await _recorder.start(
      const RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
        // Джерело для розпізнавання мовлення: телефон не «прикрашає»
        // звук шумозаглушенням, яке заважає розпізнавачу (Samsung).
        androidConfig: AndroidRecordConfig(
          audioSource: AndroidAudioSource.voiceRecognition,
        ),
      ),
      path: path,
    );
  }

  Future<String?> stopRecording() async {
    _lastRecording = await _recorder.stop();
    return _lastRecording;
  }

  /// Гучність мікрофона (dBFS) кожні 100 мс під час запису.
  Stream<Amplitude> amplitude() =>
      _recorder.onAmplitudeChanged(const Duration(milliseconds: 100));

  Future<void> stopAll() async {
    _interrupt();
    await _tts.stop();
    await _player.stop();
  }

  /// Програє мій запис і чекає, поки він закінчиться.
  Future<void> playLast() => _playLast(_interrupt());

  Future<void> _playLast(int gen) async {
    final path = _lastRecording;
    if (path == null || hidden.value) return;
    await _tts.stop();
    await _player.setFilePath(path);
    if (gen != _gen) return;
    await _playToEnd(gen);
  }

  /// Мій запис, пауза, еталон. Зупиняється, щойно почалося щось інше.
  Future<void> playMineThenReference(String text, {String? asset}) async {
    final gen = _interrupt();
    await _playLast(gen);
    if (gen != _gen) return;
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (gen != _gen) return;
    await _speak(gen, text, asset);
  }

  Future<void> deleteLast() async {
    final path = _lastRecording;
    _lastRecording = null;
    if (path != null) {
      final f = File(path);
      if (await f.exists()) await f.delete();
    }
  }

  Future<void> clearAll() async {
    _lastRecording = null;
    final dir = _dir;
    if (dir != null && await dir.exists()) {
      await dir.delete(recursive: true);
    }
  }

  Future<void> dispose() async {
    _lifecycle?.dispose();
    _interrupt();
    await clearAll();
    await _recorder.dispose();
    await _player.dispose();
    await _tts.stop();
  }
}
