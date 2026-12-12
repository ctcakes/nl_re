# -*- coding: utf-8 -*-
"""Decode the RCDATA/201 REDI/DATA container and peek the decompressed blobs."""
import os, struct, glob

ROOT = r'D:\Desktop\cs\NL_re'

def peek(path, label):
    b = open(path, 'rb').read()
    pr = sum(1 for c in b[:4096] if 32 <= c < 127 or c in (9,10,13)) / min(4096, max(1, len(b)))
    asc = ''.join(chr(c) if 32 <= c < 127 else '.' for c in b[:48])
    print('%s: %d bytes, head=%s | %s  printable~%.0f%%' % (label, len(b), b[:16].hex(), asc, pr*100))

print('== decompressed zlib blobs ==')
for d in ('rt5Rod_decompressed', 'spuRod_decompressed'):
    for f in glob.glob(os.path.join(ROOT, 'resources', 'unpacked', d, '*')):
        peek(f, os.path.join(d, os.path.basename(f)))

print('\n== RCDATA/201 (REDI/DATA chunks) ==')
rc = os.path.join(ROOT, 'resources', 'raw', 'RCDATA_10_201_1033.bin')
if os.path.exists(rc):
    b = open(rc, 'rb').read()
    print('size', len(b), 'header', b[:16].hex())
    # scan for 4-char ASCII tags followed by a plausible size dword
    i = 0; tags = []
    while i < len(b) - 8:
        tag = b[i:i+4]
        if all(65 <= c <= 90 or 97 <= c <= 122 for c in tag):   # AAAA ascii letters
            sz = struct.unpack_from('<I', b, i+4)[0]
            if 0 < sz < len(b):
                tags.append((hex(i), tag.decode('latin1'), sz))
                i += 8
                continue
        i += 1
    for off, tag, sz in tags[:40]:
        print('  @%-8s %s size=%d' % (off, tag, sz))
    print('  total tag-like chunks:', len(tags))
