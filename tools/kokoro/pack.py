"""Пакує нову озвучку в один архів audio_new.zip, щоб її було легко передати.

Береться список файлів з need.txt (по одному імені в рядку). Якщо need.txt
немає, пакуються всі .ogg з папки audio, змінені за останні 24 години.
"""
import os
import sys
import time
import zipfile

here = os.path.dirname(os.path.abspath(__file__))
audio = os.path.join(here, 'audio')
need = os.path.join(here, 'need.txt')
out = os.path.join(here, 'audio_new.zip')

if os.path.exists(need):
    names = [l.strip() for l in open(need, encoding='utf-8') if l.strip()]
else:
    cutoff = time.time() - 24 * 3600
    names = sorted(f for f in os.listdir(audio)
                   if f.endswith('.ogg') and os.path.getmtime(os.path.join(audio, f)) > cutoff)

missing = [n for n in names if not os.path.exists(os.path.join(audio, n))]
with zipfile.ZipFile(out, 'w', zipfile.ZIP_STORED) as z:
    for n in names:
        p = os.path.join(audio, n)
        if os.path.exists(p):
            z.write(p, n)
print(f'Запаковано {len(names) - len(missing)} файлів у audio_new.zip '
      f'({os.path.getsize(out) // 1024 // 1024} МБ).')
if missing:
    print(f'Ще не озвучено {len(missing)} файлів, наприклад {missing[0]}.')
    print('Запусти run.bat, а потім pack.bat ще раз.')
else:
    print('Усе готово. Напиши Claude, що архів зібрано.')
