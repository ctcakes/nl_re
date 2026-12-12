# -*- coding: utf-8 -*-
"""Byte-coverage report: classify every section of the original into a role."""
import os, json

ROOT = r'D:\Desktop\cs\NL_re'
man  = json.load(open(os.path.join(ROOT, '_recon', 'rebuild_manifest.json'), encoding='utf-8'))
secs = json.load(open(os.path.join(ROOT, '_recon', 'sections.json'), encoding='utf-8'))

CODE = {'.text', '.uifix', '.luaTxt', '.spuTxt', '.rt5Txt', '.helpTxt', '.relTxt', '.kb50', '.kb52',
        '.cfx', '.refmenu'}  # .cfx/.refmenu are embedded PE bundles (code+data+resources)
RES  = {'.nlart', '.luaRod', '.spuRod', '.rt5Rod', '.helpDat', '.nlprof', '.rsrc'}
DATA = {'.rdata', '.data', '.nlrt', '.rt5Dat', '.relDat', '.fixdata', '.luaDat', '.luaPdt', '.luaDbg',
        '.spuDbg', '.spuPdt', '.rt5Dbg', '.rt5Pdt', '.kb51', '.kb53', '.kb54'}
META = {'.pdata', '.reloc', '.fptable'}
def role(n):
    if n in CODE: return 'native-code (+embedded)'
    if n in RES:  return 'resources'
    if n in DATA: return 'data'
    if n in META: return 'meta/unwind/reloc'
    return 'other'

total = man['size']
hdr = man['header_len']
agg = {}
rows = []
for s in secs:
    r = role(s['name'])
    agg[r] = agg.get(r, 0) + s['rsize']
    rows.append((s['name'], s['rsize'], r))
agg['headers'] = hdr

with open(os.path.join(ROOT, 'docs', 'COVERAGE.md'), 'w', encoding='utf-8') as o:
    o.write('# Byte coverage\n\n')
    o.write('Original `test.dll` = **%d** bytes. Every byte belongs to a named, role-classified region;\n' % total)
    o.write('the byte-identical rebuild (`tools/rebuild.py`) proves 100%% is accounted for.\n\n')
    o.write('## By role\n\n| role | bytes | %% |\n|---|---:|---:|\n')
    for k, v in sorted(agg.items(), key=lambda x: -x[1]):
        o.write('| %s | %d | %.1f%% |\n' % (k, v, 100.0*v/total))
    o.write('\n## By section\n\n| section | raw bytes | role |\n|---|---:|---|\n')
    for n, sz, r in rows:
        o.write('| `%s` | %d | %s |\n' % (n, sz, r))

print('coverage: total=%d' % total)
for k, v in sorted(agg.items(), key=lambda x: -x[1]):
    print('  %-26s %10d  %.1f%%' % (k, v, 100.0*v/total))
