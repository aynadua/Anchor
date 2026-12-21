import argparse
import glob
import hashlib
import io
import os
import struct
import subprocess
import sys
import zipfile

from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import padding
from cryptography.hazmat.primitives.serialization import pkcs12

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
STORED = {'resources.arsc'}
STAMP = (2024, 1, 1, 0, 0, 0)


def assemble_dex(out):
    jars = os.pathsep.join(glob.glob(os.path.join(ROOT, 'tools', '*.jar')))
    if not jars:
        sys.exit('tools/ is empty, run scripts/get_tools.sh first')
    subprocess.run(['java', '-cp', jars, 'org.jf.smali.Main', 'a', os.path.join(ROOT, 'native', 'smali'), '-o', out], check=True)


def entries(dex):
    app = os.path.join(ROOT, 'app')
    files = {'classes.dex': dex}
    for base, _, names in os.walk(app):
        for n in names:
            p = os.path.join(base, n)
            files[os.path.relpath(p, app).replace(os.sep, '/')] = p
    first = ['AndroidManifest.xml', 'classes.dex', 'resources.arsc']
    return [(k, files[k]) for k in first] + sorted((k, v) for k, v in files.items() if k not in first)


def build_zip(items):
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, 'w') as z:
        for name, path in items:
            zi = zipfile.ZipInfo(name, date_time=STAMP)
            zi.external_attr = 0o644 << 16
            if name in STORED:
                zi.compress_type = zipfile.ZIP_STORED
                pad = (-(buf.tell() + 30 + len(name.encode()))) % 4
                zi.extra = b'\x00' * pad
            else:
                zi.compress_type = zipfile.ZIP_DEFLATED
            with open(path, 'rb') as f:
                z.writestr(zi, f.read(), compresslevel=9)
    return buf.getvalue()


def lp(b):
    return struct.pack('<I', len(b)) + b


def digest(sections):
    chunks = []
    for sec in sections:
        for i in range(0, len(sec), 1 << 20):
            c = sec[i:i + (1 << 20)]
            chunks.append(hashlib.sha256(b'\xa5' + struct.pack('<I', len(c)) + c).digest())
    return hashlib.sha256(b'\x5a' + struct.pack('<I', len(chunks)) + b''.join(chunks)).digest()


def sign(z, keystore, password):
    eocd = z.rfind(b'PK\x05\x06')
    cd = struct.unpack('<I', z[eocd + 16:eocd + 20])[0]
    a, c, e = z[:cd], z[cd:eocd], bytearray(z[eocd:])
    e_dig = bytearray(e)
    e_dig[16:20] = struct.pack('<I', len(a))
    dig = digest([a, c, bytes(e_dig)])

    with open(keystore, 'rb') as f:
        key, cert, _ = pkcs12.load_key_and_certificates(f.read(), password.encode())
    cert_der = cert.public_bytes(serialization.Encoding.DER)
    pub = key.public_key().public_bytes(serialization.Encoding.DER, serialization.PublicFormat.SubjectPublicKeyInfo)

    alg = 0x0103
    signed = lp(lp(struct.pack('<I', alg) + lp(dig))) + lp(lp(cert_der)) + lp(b'')
    sig = key.sign(signed, padding.PKCS1v15(), hashes.SHA256())
    signer = lp(signed) + lp(lp(struct.pack('<I', alg) + lp(sig))) + lp(pub)
    pair = struct.pack('<Q', 4 + len(lp(lp(signer)))) + struct.pack('<I', 0x7109871a) + lp(lp(signer))
    size = len(pair) + 24
    block = struct.pack('<Q', size) + pair + struct.pack('<Q', size) + b'APK Sig Block 42'

    e[16:20] = struct.pack('<I', len(a) + len(block))
    return a + block + c + bytes(e)


def main():
    ap = argparse.ArgumentParser(description='Build and sign the Anchor APK')
    ap.add_argument('-o', '--out', default=os.path.join(ROOT, 'build', 'Anchor.apk'))
    ap.add_argument('--keystore', default=os.environ.get('ANCHOR_KEYSTORE'))
    ap.add_argument('--password', default=os.environ.get('ANCHOR_KEYSTORE_PASS'))
    args = ap.parse_args()
    if not args.keystore or not args.password:
        sys.exit('set ANCHOR_KEYSTORE and ANCHOR_KEYSTORE_PASS, or pass --keystore and --password')

    os.makedirs(os.path.dirname(os.path.abspath(args.out)), exist_ok=True)
    dex = os.path.join(os.path.dirname(os.path.abspath(args.out)), 'classes.dex')
    assemble_dex(dex)
    apk = sign(build_zip(entries(dex)), args.keystore, args.password)
    with open(args.out, 'wb') as f:
        f.write(apk)
    print(f'{args.out}  {len(apk) / 1e6:.1f} MB')


if __name__ == '__main__':
    main()
