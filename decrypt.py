import argparse, base64, hashlib, json
from pathlib import Path
from cryptography.hazmat.primitives.ciphers.aead import AESGCM
from cryptography.hazmat.primitives.kdf.pbkdf2 import PBKDF2HMAC
from cryptography.hazmat.primitives import hashes

ap = argparse.ArgumentParser()
ap.add_argument('--input', default='foldvec-source.zip.enc.json')
ap.add_argument('--output', default='foldvec-source.zip')
ap.add_argument('--password', required=True)
args = ap.parse_args()
obj = json.loads(Path(args.input).read_text(encoding='utf-8'))
salt = base64.b64decode(obj['kdf']['salt_b64'])
nonce = base64.b64decode(obj['aead']['nonce_b64'])
ct = base64.b64decode(obj['ciphertext_b64'])
kdf = PBKDF2HMAC(algorithm=hashes.SHA256(), length=32, salt=salt, iterations=int(obj['kdf']['iterations']))
key = kdf.derive(args.password.encode('utf-8'))
plain = AESGCM(key).decrypt(nonce, ct, obj['aead']['aad'].encode('utf-8'))
if hashlib.sha256(plain).hexdigest() != obj['plaintext']['sha256']:
    raise SystemExit('SHA256 mismatch')
Path(args.output).write_bytes(plain)
print('Decrypted OK ->', args.output)
