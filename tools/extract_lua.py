# -*- coding: utf-8 -*-
"""Carve readable Lua source runs out of the section payloads into src/lua_scripts/."""
import os, re, json

ROOT = r'D:\Desktop\cs\NL_re'
man  = json.load(open(os.path.join(ROOT, '_recon', 'rebuild_manifest.json'), encoding='utf-8'))
OUTD = os.path.join(ROOT, 'src', 'lua_scripts')
os.makedirs(OUTD, exist_ok=True)

MARKS = [b'function', b'local ', b'\nend', b'return ', b'\n--', b'then', b'elseif']
def looks_lua(run):
    return sum(1 for m in MARKS if m in run) >= 3

index = []
for s in man['sections']:
    pay = s['payload']
    if not pay: continue
    b = open(os.path.join(ROOT, pay), 'rb').read()
    for m in re.finditer(rb'[\x09\x0a\x0d\x20-\x7e]{100,}', b):
        run = m.group(0)
        if looks_lua(run):
            nm = '%s_%06X.lua' % (s['name'].lstrip('.') or 'sec', m.start())
            open(os.path.join(OUTD, nm), 'wb').write(run)
            index.append(dict(section=s['name'], off=hex(m.start()), size=len(run), file=nm))

index.sort(key=lambda x: -x['size'])
json.dump(index, open(os.path.join(ROOT, '_recon', 'lua_index.json'), 'w'), indent=2)
total = sum(x['size'] for x in index)
print('lua chunks: %d  total %d bytes' % (len(index), total))
for x in index[:15]:
    print('  %-18s %7d bytes  (%s @ %s)' % (x['file'], x['size'], x['section'], x['off']))
