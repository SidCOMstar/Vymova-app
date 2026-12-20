"""Пакує audio_de/*.ogg в audio_de.zip, щоб передати все одним файлом."""
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
files = sorted((HERE / 'audio_de').glob('*.ogg'))
with zipfile.ZipFile(HERE / 'audio_de.zip', 'w', zipfile.ZIP_STORED) as z:
    for f in files:
        z.write(f, f.name)
print(f'audio_de.zip: {len(files)} файлів')
