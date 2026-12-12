# -*- coding: utf-8 -*-
"""Infer human-meaningful names for each section payload from its content."""
import os, re, json

ROOT = r'D:\Desktop\cs\NL_re'
man = json.load(open(os.path.join(ROOT, '_recon', 'rebuild_manifest.json'), encoding='utf-8'))

def strings(b, mn=5):
    return re.findall(rb'[\x20-\x7e]{%d,}' % mn, b)

# sections whose purpose we most want to confirm
FOCUS = {'.spuTxt','.spuRod','.rt5Txt','.rt5Rod','.rt5Dat','.kb50','.kb51','.kb52','.kb54',
         '.helpTxt','.helpDat','.relTxt','.relDat','.cfx','.refmenu','.nlart','.nlrt','.nlprof',
         '.uifix','.fixdata','.luaRod','.luaTxt'}

report = {}
for s in man['sections']:
    name = s['name']; pay = s['payload']
    if not pay:
        continue
    b = open(os.path.join(ROOT, pay), 'rb').read()
    ss = [x.decode('latin1') for x in strings(b, 5)]
    seen = set(); uniq = []
    for x in ss:
        if x not in seen:
            seen.add(x); uniq.append(x)
    words = [x for x in uniq if re.search(r'[A-Za-z]{4,}', x)]
    report[name] = dict(size=len(b), nstr=len(ss), sample=words[:60])

json.dump(report, open(os.path.join(ROOT, '_recon', 'section_strings.json'), 'w'), indent=2)

# print focus sections (most informative for naming)
for s in man['sections']:
    name = s['name']
    if name not in FOCUS or name not in report:
        continue
    r = report[name]
    print('==== %-10s %8d bytes  %5d strings ====' % (name, r['size'], r['nstr']))
    for x in r['sample'][:22]:
        print('   ' + x[:110])
    print()
