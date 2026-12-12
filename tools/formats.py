# -*- coding: utf-8 -*-
"""Locate the NeverLose custom container magics and dump the profile header layout."""
import os, glob

ROOT = r'D:\Desktop\cs\NL_re'
MAGICS = [b'NLPROF1', b'NLUPD01', b'NLNLEV1', b'NLMKT02', b'NIGHT01', b'NLRelease', b'LineupRegister']

def dump(b, i, n=80):
    seg = b[i:i+n]
    return seg.hex() + ' | ' + ''.join(chr(c) if 32 <= c < 127 else '.' for c in seg)

files = glob.glob(os.path.join(ROOT, 'payloads', '*.bin')) + \
        glob.glob(os.path.join(ROOT, 'resources', 'unpacked', 'embedded_pe_*', '*.dll'))
print('== magic locations ==')
for f in files:
    b = open(f, 'rb').read()
    for mg in MAGICS:
        i = b.find(mg)
        if i >= 0:
            print('%-34s %-15s @%06X  %s' % (os.path.basename(f), mg.decode(), i, dump(b, i, 56)))

print('\n== .nlprof (neverlose_profile) header ==')
nb = open(os.path.join(ROOT, 'payloads', 'nlprof.bin'), 'rb').read()
for off in range(0, 192, 16):
    print('  %04X  %s' % (off, dump(nb, off, 16)))
