# -*- coding: utf-8 -*-
"""Merge per-section Lua fragments into coherent files."""
import os, glob

ROOT = r'D:\Desktop\cs\NL_re'
D = os.path.join(ROOT, 'src', 'lua_scripts')
groups = {'lineup_library': 'helpDat_', 'refmenu_scripts': 'refmenu_', 'rdata_snippets': 'rdata_'}

for out, pref in groups.items():
    files = sorted(glob.glob(os.path.join(D, pref + '*.lua')))
    if not files:
        continue
    with open(os.path.join(D, out + '.lua'), 'wb') as o:
        for f in files:
            o.write(('-- ==== %s ====\n' % os.path.basename(f)).encode())
            o.write(open(f, 'rb').read())
            o.write(b'\n\n')
    print('merged %-18s <- %d parts' % (out + '.lua', len(files)))
