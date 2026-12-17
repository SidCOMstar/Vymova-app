r"""Готує два маленькі файли для секретів GitHub, без зайвих символів.

Запуск: export_secrets.bat (поруч із папкою kluch). З'являться:
  kluch\1_UPLOAD_KEYSTORE_BASE64.txt   — тільки текст ключа, одним рядком
  kluch\2_UPLOAD_KEYSTORE_PASSWORD.txt — тільки пароль
Відкрийте файл, Ctrl+A, Ctrl+C і вставте в секрет GitHub.
"""
import base64
import sys
from pathlib import Path

kluch = Path(sys.argv[1] if len(sys.argv) > 1 else 'kluch').resolve()
store = kluch / 'vymova-upload.p12'
info = kluch / 'SEKRETY.txt'
if not store.exists() or not info.exists():
    print(f'Не знайшов {store} або {info}. Спершу запустіть make_key.bat.')
    sys.exit(1)

lines = [l.strip() for l in info.read_text(encoding='utf-8').splitlines()]
i = lines.index('Назва: UPLOAD_KEYSTORE_PASSWORD')
password = lines[i + 2]

(kluch / '1_UPLOAD_KEYSTORE_BASE64.txt').write_bytes(
    base64.b64encode(store.read_bytes()))
(kluch / '2_UPLOAD_KEYSTORE_PASSWORD.txt').write_bytes(password.encode())
print('Готово. У папці kluch два нові файли: 1_... і 2_...')
print('Кожен відкрийте, Ctrl+A, Ctrl+C і вставте у відповідний секрет GitHub.')
