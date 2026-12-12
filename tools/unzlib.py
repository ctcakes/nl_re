# -*- coding: utf-8 -*-
"""Find + decompress zlib streams in the section payloads and classify the output."""
import os, zlib, json

ROOT = r'D:\Desktop\cs\NL_re'
man  = json.load(open(os.path.join(ROOT, '_recon', 'rebuild_manifest.json'), encoding='utf-8'))
OUT  = os.path.join(ROOT, 'resources', 'unpacked')

def classify(blob):
    if blob[:4] == b'<svg': return 'svg'
    if blob[:8] == b'\x89PNG\r\n\x1a\n': return 'png'
    if blob[:3] == b'\xff\xd8\xff': return 'jpg'
    if blob[:4] in (b'OTTO', b'true') or blob[:4] == b'\x00\x01\x00\x00': return 'ttf'
    head = blob[:6000].decode('latin1', 'ignore')
    pr = sum(1 for c in blob if 32 <= c < 127 or c in (9, 10, 13)) / max(1, len(blob))
    if pr > 0.90:
        if 'function' in head or 'local ' in head: return 'lua'
        if blob[:1] in (b'{', b'['): return 'json'
        if '<svg' in head: return 'svg'
        return 'txt'
    return 'bin'

total = 0; bykind = {}; index = []
for s in man['sections']:
    if not s['payload']: continue
    b = open(os.path.join(ROOT, s['payload']), 'rb').read()
    outd = os.path.join(OUT, (s['name'].lstrip('.') or 'sec') + '_decompressed')
    i = 0; n = len(b)
    while i < n - 2:
        if b[i] == 0x78 and b[i+1] in (0x01, 0x9c, 0xda):
            try:
                dec = zlib.decompressobj()
                out = dec.decompress(b[i:]) + dec.flush()
                consumed = (n - i) - len(dec.unused_data)
            except Exception:
                i += 1; continue
            if len(out) >= 48 and consumed >= 8:
                k = classify(out)
                os.makedirs(outd, exist_ok=True)
                open(os.path.join(outd, 'z_%06X.%s' % (i, k)), 'wb').write(out)
                bykind[k] = bykind.get(k, 0) + 1; total += 1
                index.append(dict(section=s['name'], off=hex(i), out=len(out), kind=k))
                i += consumed
            else:
                i += 1
        else:
            i += 1

json.dump(index, open(os.path.join(ROOT, '_recon', 'zlib_index.json'), 'w'), indent=2)
print('decompressed %d streams: %s' % (total, bykind))
