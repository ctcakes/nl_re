# -*- coding: utf-8 -*-
"""Identify each unpacked embedded DLL by its content strings (they are export/PDB-stripped)."""
import os, re, glob, json

ROOT = r'D:\Desktop\cs\NL_re'

def strings(b, mn=6):
    return [x.decode('latin1') for x in re.findall(rb'[\x20-\x7e]{%d,}' % mn, b)]

def safe(s):
    return s.encode('ascii', 'replace').decode('ascii')

rows = []
for d in ('embedded_pe_cfx', 'embedded_pe_refmenu'):
    for f in sorted(glob.glob(os.path.join(ROOT, 'resources', 'unpacked', d, '*.dll'))):
        b = open(f, 'rb').read()
        ss = strings(b, 6)
        seen = set(); uniq = []
        for x in ss:
            if x not in seen:
                seen.add(x); uniq.append(x)
        dlls  = sorted(set(x for x in uniq if x.lower().endswith('.dll')))
        ident = [x for x in uniq if re.match(r'^[A-Za-z_][A-Za-z0-9_]{5,}$', x)][:14]
        rows.append(dict(group=d, file=os.path.basename(f), size=len(b), dlls=dlls, ident=ident))
        print(safe('%-20s %-20s %6dB  dll=%s  ident=%s' % (
            d, os.path.basename(f), len(b), dlls[:3], ident[:8])))

json.dump(rows, open(os.path.join(ROOT, '_recon', 'embedded_dlls.json'), 'w'), indent=2)
print('total embedded DLLs:', len(rows))
