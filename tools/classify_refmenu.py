# -*- coding: utf-8 -*-
"""Classify the unidentified bulk of .refmenu (entropy + known magics + raw peeks)."""
import os, math
from collections import Counter

b = open(r'D:\Desktop\cs\NL_re\payloads\refmenu.bin', 'rb').read()

def ent(x):
    if not x: return 0.0
    c = Counter(x); n = len(x)
    return -sum((v/n) * math.log2(v/n) for v in c.values())

print('total %d bytes, overall entropy %.2f' % (len(b), ent(b)))
for off in range(0, len(b), 2*1024*1024):
    blk = b[off:off+2*1024*1024]
    print('  @%08X  entropy %.2f' % (off, ent(blk)))

print('-- magic counts --')
for name, mg in [('DDS', b'DDS '), ('DXBC', b'DXBC'), ('zlib9c', b'\x78\x9c'), ('zlib01', b'\x78\x01'),
                 ('zlibda', b'\x78\xda'), ('gzip', b'\x1f\x8b'), ('zstd', b'\x28\xb5\x2f\xfd'),
                 ('LZ4', b'\x04\x22\x4d\x18'), ('PNG', b'\x89PNG'), ('OggS', b'OggS'),
                 ('RIFF', b'RIFF'), ('VPK', b'\x34\x12\xaa\x55'), ('MZ', b'MZ')]:
    c = b.count(mg)
    if c: print('  %-8s %d' % (name, c))

print('-- raw peeks --')
for off in (0x730000, 0x900000, 0xC00000, 0xE00000, 0xF00000):
    if off < len(b):
        seg = b[off:off+40]
        print('  @%08X %s | %s' % (off, seg.hex(),
              ''.join(chr(c) if 32 <= c < 127 else '.' for c in seg)))
