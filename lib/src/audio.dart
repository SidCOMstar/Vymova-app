import 'dart:io';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

/// Еталон (поки синтез мовлення телефону, en-GB), запис голосу і програвання.
///
/// Записи живуть лише в тимчасовій папці: файл стирається при переході
/// до наступного слова, а вся папка очищується при старті й закритті.
class AudioService {
  final _tts = FlutterTts();
  final _recorder = AudioRecorder();
  final _player = AudioPlayer();
  Directory? _dir;
  String? _lastRecording;

  String? get lastRecording => _lastRecording;

  Future<void> init() async {
    _dir = Directory('${(await getTemporaryDirectory()).path}/recordings');
    await clearAll();
    await _dir!.create(recursive: true);
    await _tts.setLanguage('en-GB');
    await _tts.setSpeechRate(0.4);
    await _tts.awaitSpeakCompletion(true);
  }

  Future<bool> hasMicPermission() => _recorder.hasPermission();

  Future<void> speakReference(String text) async {
    await _player.stop();
    await _tts.stop();
    await _tts.speak(text);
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

  /// Мій запис, пауза, еталон.
  Future<void> playMineThenReference(String text) async {
    await playLast();
    await Future<void>.delayed(const Duration(milliseconds: 500));
    await speakReference(text);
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
