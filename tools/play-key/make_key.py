r"""Створює ключ завантаження (upload key) для Google Play.

Запускати на своєму ПК (make_key.bat). Ключ НЕ потрапляє в репозиторій:
скрипт кладе його в папку kluch\ поруч і пише файл SEKRETY.txt з
текстом, який треба вставити в секрети GitHub.

Ключ: RSA 4096, сертифікат на 30 років, формат PKCS12, псевдонім "upload".
"""
import base64
import datetime
import secrets
import sys
from pathlib import Path

from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import rsa
from cryptography.hazmat.primitives.serialization import pkcs12
from cryptography.x509.oid import NameOID

ALIAS = 'upload'


def main() -> int:
    out = Path(sys.argv[1] if len(sys.argv) > 1 else 'kluch').resolve()
    store = out / 'vymova-upload.p12'
    if store.exists():
        print(f'Ключ уже існує: {store}\nНовий не створюю, щоб не загубити старий.')
        return 1
    out.mkdir(parents=True, exist_ok=True)

    password = secrets.token_urlsafe(24)
    key = rsa.generate_private_key(public_exponent=65537, key_size=4096)
    name = x509.Name([
        x509.NameAttribute(NameOID.COMMON_NAME, 'Vymova'),
        x509.NameAttribute(NameOID.COUNTRY_NAME, 'UA'),
    ])
    now = datetime.datetime.now(datetime.timezone.utc)
    cert = (x509.CertificateBuilder()
            .subject_name(name).issuer_name(name)
            .public_key(key.public_key())
            .serial_number(x509.random_serial_number())
            .not_valid_before(now - datetime.timedelta(days=1))
            .not_valid_after(now + datetime.timedelta(days=365 * 30))
            .sign(key, hashes.SHA256()))
    enc = (serialization.PrivateFormat.PKCS12.encryption_builder()
           .kdf_rounds(50000)
           .key_cert_algorithm(pkcs12.PBES.PBESv2SHA256AndAES256CBC)
           .hmac_hash(hashes.SHA256())
           .build(password.encode()))
    data = pkcs12.serialize_key_and_certificates(
        ALIAS.encode(), key, cert, None, enc)
    store.write_bytes(data)

    fp = cert.fingerprint(hashes.SHA256()).hex(':').upper()
    (out / 'SEKRETY.txt').write_text(
        'СЕКРЕТНО. Нікому не показуйте і не надсилайте в чат.\n'
        'Додайте в GitHub: репозиторій repeat → Settings → Secrets and variables\n'
        '→ Actions → New repository secret. Два секрети:\n\n'
        'Назва: UPLOAD_KEYSTORE_BASE64\nЗначення (увесь рядок нижче):\n'
        + base64.b64encode(data).decode() + '\n\n'
        'Назва: UPLOAD_KEYSTORE_PASSWORD\nЗначення:\n' + password + '\n\n'
        'Відбиток сертифіката (SHA-256), не секретний:\n' + fp + '\n',
        encoding='utf-8')
    print(f'Готово. Ключ: {store}\nДалі відкрийте {out / "SEKRETY.txt"}')
    print('Зробіть 2 резервні копії папки kluch (флешка + ще одне місце).')
    return 0


if __name__ == '__main__':
    sys.exit(main())
