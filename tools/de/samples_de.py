"""Приклади німецьких голосів Piper для Vymova DE.

Завантажує всі німецькі голоси Piper (de_DE, de_AT, de_CH) і для кожного
записує samples_de/<голос>.wav: слово, два речення і скоромовку.
Ліцензії голосів записує у samples_de/_licenses.txt.
"""
import sys
import wave
from pathlib import Path

from piper_tts import PiperVoice, SynthesisConfig
from piper_tts.download_voices import download_voice, get_voices

HERE = Path(__file__).resolve().parent
VOICES_DIR = HERE / 'voices'
OUT = HERE / 'samples_de'

TEXTS = [
    'der Bahnhof.',
    'Entschuldigung, wo ist der Bahnhof?',
    'Ich möchte zwölf Brötchen und einen Kaffee, bitte.',
    'Fischers Fritz fischt frische Fische.',
]
MAX_SPEAKERS = 4  # для голосів з багатьма дикторами беремо перших кількох


def synth(voice: PiperVoice, cfg: SynthesisConfig) -> bytes:
    pcm = b''
    rate = voice.config.sample_rate
    silence = b'\x00\x00' * int(rate * 0.5)
    for text in TEXTS:
        for chunk in voice.synthesize(text, syn_config=cfg):
            pcm += chunk.audio_int16_bytes
        pcm += silence
    return pcm


def write_wav(path: Path, pcm: bytes, rate: int) -> None:
    with wave.open(str(path), 'wb') as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(rate)
        w.writeframes(pcm)


def main() -> None:
    VOICES_DIR.mkdir(exist_ok=True)
    OUT.mkdir(exist_ok=True)
    all_voices = get_voices()
    german = sorted(k for k in all_voices if k.startswith('de_'))
    print(f'Німецьких голосів: {len(german)}')
    licenses = []
    for name in german:
        info = all_voices[name]
        try:
            download_voice(name, VOICES_DIR)
            voice = PiperVoice.load(VOICES_DIR / f'{name}.onnx')
        except Exception as e:  # noqa: BLE001
            print(f'  {name}: не вдалося ({e})')
            continue
        n = int(info.get('num_speakers', 1) or 1)
        speakers = list((info.get('speaker_id_map') or {}).items())[:MAX_SPEAKERS]
        if n <= 1 or not speakers:
            speakers = [(None, None)]
        for spk_name, spk_id in speakers:
            label = name if spk_name is None else f'{name}__{spk_name}'
            cfg = SynthesisConfig(speaker_id=spk_id)
            write_wav(OUT / f'{label}.wav', synth(voice, cfg),
                      voice.config.sample_rate)
            print(f'  {label}')
        licenses.append(f'{name}: dataset={info.get("dataset", "?")}')
    (OUT / '_licenses.txt').write_text('\n'.join(licenses), encoding='utf-8')
    print(f'\nГотово. Послухай файли в папці {OUT}')


if __name__ == '__main__':
    sys.exit(main())
