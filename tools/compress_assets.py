#!/usr/bin/env python3
"""Стискає звуки й картинки застосунку, щоб він був меншим.

- assets/audio/*.ogg: файли у форматі Vorbis (так їх пише make_audio.py)
  перекодовуються в Opus 24 кбіт/с, моно. Розширення .ogg лишається,
  тож код застосунку змінювати не треба. Файли, що вже в Opus, не чіпаються.
- assets/images/*.jpg і *.png: перетворюються на .webp (якість 80),
  а старий файл видаляється. Застосунок спершу шукає .webp.

Потрібен ffmpeg (з libopus і libwebp). Запуск: python3 tools/compress_assets.py
Скрипт також запускає CI перед збіркою, тож нові звуки стискаються самі.
"""
import os
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
AUDIO = ROOT / 'assets' / 'audio'
AUDIO_US = ROOT / 'assets' / 'audio_us'
AUDIO_DE = ROOT / 'assets' / 'audio_de'
AUDIO_FR = ROOT / 'assets' / 'audio_fr'
AUDIO_ES = ROOT / 'assets' / 'audio_es'
AUDIO_IT = ROOT / 'assets' / 'audio_it'
IMAGES = ROOT / 'assets' / 'images'
BITRATE = '24k'
WEBP_QUALITY = '80'


def is_vorbis(path: Path) -> bool:
    with open(path, 'rb') as f:
        head = f.read(64)
    return b'\x01vorbis' in head


def to_opus(path: Path) -> None:
    tmp = path.with_suffix('.tmp.ogg')
    subprocess.run(
        ['ffmpeg', '-v', 'error', '-y', '-i', str(path), '-map_metadata', '-1',
         '-c:a', 'libopus', '-b:a', BITRATE, '-ac', '1', str(tmp)],
        check=True)
    os.replace(tmp, path)


def to_webp(path: Path) -> None:
    out = path.with_suffix('.webp')
    subprocess.run(
        ['ffmpeg', '-v', 'error', '-y', '-i', str(path), '-map_metadata', '-1',
         '-c:v', 'libwebp', '-quality', WEBP_QUALITY, str(out)],
        check=True)
    path.unlink()


def main() -> int:
    audio = [p for p in sorted(AUDIO.glob('*.ogg')) + sorted(AUDIO_US.glob('*.ogg'))
             + sorted(AUDIO_DE.glob('*.ogg')) + sorted(AUDIO_FR.glob('*.ogg'))
             + sorted(AUDIO_ES.glob('*.ogg'))
             + sorted(AUDIO_IT.glob('*.ogg'))
             if is_vorbis(p)]
    images = sorted(p for p in IMAGES.iterdir()
                    if p.suffix.lower() in ('.jpg', '.jpeg', '.png'))
    print(f'Звуків у Vorbis: {len(audio)}, картинок jpg/png: {len(images)}')
    if not audio and not images:
        return 0
    with ThreadPoolExecutor(max_workers=os.cpu_count() or 2) as pool:
        list(pool.map(to_opus, audio))
        list(pool.map(to_webp, images))
    print('Готово')
    return 0


if __name__ == '__main__':
    sys.exit(main())
