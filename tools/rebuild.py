# -*- coding: utf-8 -*-
"""Reassemble a byte-identical neverwin.dll from payloads/ + rebuild_manifest.json.
Usage: python rebuild.py [output.dll]
"""
import os, json, hashlib, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
man = json.load(open(os.path.join(ROOT, '_recon', 'rebuild_manifest.json'), encoding='utf-8'))
out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, 'build', 'neverwin_rebuilt.dll')
os.makedirs(os.path.dirname(out), exist_ok=True)

buf = bytearray(man['size'])
hdr = open(os.path.join(ROOT, man['header']), 'rb').read()
buf[:len(hdr)] = hdr
for s in man['sections']:
    if s['payload']:
        raw = open(os.path.join(ROOT, s['payload']), 'rb').read()
        buf[s['raddr']:s['raddr']+s['rsize']] = raw
if man.get('overlay'):
    ov = open(os.path.join(ROOT, man['overlay']), 'rb').read()
    buf[man['overlay_off']:] = ov

open(out, 'wb').write(buf)
h = hashlib.sha256(bytes(buf)).hexdigest()
print('wrote   :', out, '(%d bytes)' % len(buf))
print('sha256  :', h)
print('expected:', man['orig_sha256'])
print('RESULT  :', 'BYTE-IDENTICAL MATCH' if h == man['orig_sha256'] else 'MISMATCH')
sys.exit(0 if h == man['orig_sha256'] else 1)
