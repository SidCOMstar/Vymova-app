"""Пакує американську озвучку (папка audio_us) у два архіви
audio_us_1.zip і audio_us_2.zip, щоб передати її Claude.
Список потрібних файлів — need_us.txt.
"""
import os
import zipfile

here = os.path.dirname(os.path.abspath(__file__))
audio = os.path.join(here, 'audio_us')
names = [l.strip() for l in open(os.path.join(here, 'need_us.txt'), encoding='utf-8') if l.strip()]
have = [n for n in names if os.path.exists(os.path.join(audio, n))]
missing = [n for n in names if n not in set(have)]
half = len(have) // 2
for i, part in enumerate((have[:half], have[half:]), 1):
    out = os.path.join(here, f'audio_us_{i}.zip')
    with zipfile.ZipFile(out, 'w', zipfile.ZIP_STORED) as z:
        for n in part:
            z.write(os.path.join(audio, n), n)
    print(f'audio_us_{i}.zip: {len(part)} файлів, {os.path.getsize(out) // 1024 // 1024} МБ')
if missing:
    print(f'Ще не озвучено {len(missing)} файлів, наприклад {missing[0]}.')
    print('Запусти run_us.bat, а потім pack_us.bat ще раз.')
else:
    print('Усе готово. Напиши Claude, що архіви зібрано.')
