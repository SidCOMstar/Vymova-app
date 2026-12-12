import 'dart:io';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import 'pronunciation.dart';

/// Еталон (вбудований запис Kokoro, а якщо його нема, синтез мовлення
/// телефону en-GB), запис голосу і програвання.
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

  Future<void> init() async {
    _dir = Directory('${(await getTemporaryDirectory()).path}/recordings');
    await clearAll();
    await _dir!.create(recursive: true);
    await _tts.setLanguage('en-GB');
    await _tts.setSpeechRate(0.4);
    await _tts.awaitSpeakCompletion(true);
    // Модель вантажиться у фоні, щоб перше слово не чекало.
    pronunciation.warmUp();
  }

  Future<bool> hasMicPermission() => _recorder.hasPermission();

  /// Програє еталон: файл [asset] з assets/audio, або TTS телефону,
  /// якщо файлу нема чи він не відкрився.
  Future<void> speakReference(String text, {String? asset}) async {
    await _player.stop();
    await _tts.stop();
    if (asset != null && !_missingAssets.contains(asset)) {
      try {
        await _player.setAsset(asset);
        await _playToEnd();
        return;
      } catch (_) {
        _missingAssets.add(asset);
      }
    }
    await _tts.speak(text);
  }

  final _missingAssets = <String>{};

  Future<void> _playToEnd() async {
    final done = _player.playerStateStream
        .firstWhere((s) => s.processingState == ProcessingState.completed)
        .timeout(
          const Duration(seconds: 20),
          onTimeout: () => _player.playerState,
        );
    _player.play();
    await done;
    await _player.stop();
  }

  Future<void> startRecording() async {
    await _player.stop();
    await _tts.stop();
    await deleteLast();
    final path =
        '${_dir!.path}/rec_${DateTime.now().millisecondsSinceEpoch}.wav';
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
    await _tts.stop();
    await _player.stop();
  }

  /// Програє мій запис і чекає, поки він закінчиться.
  Future<void> playLast() async {
    final path = _lastRecording;
    if (path == null) return;
    await _tts.stop();
    await _player.setFilePath(path);
    await _playToEnd();
  }

  /// Мій запис, пауза, еталон.
  Future<void> playMineThenReference(String text, {String? asset}) async {
    await playLast();
    await Future<void>.delayed(const Duration(milliseconds: 500));
    await speakReference(text, asset: asset);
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
    await clearAll();
    await _recorder.dispose();
    await _player.dispose();
    await _tts.stop();
  }
}
