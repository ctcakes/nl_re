# -*- coding: utf-8 -*-
"""Build a categorized function index from the Ghidra functions.csv."""
import os, csv

ROOT = r'D:\Desktop\cs\NL_re'
src = os.path.join(ROOT, 'docs', 'decompiled', 'functions.csv')
rows = []
with open(src, newline='') as f:
    r = csv.reader(f); next(r, None)
    for a in r:
        if len(a) >= 3:
            try: sz = int(a[2])
            except ValueError: sz = 0
            rows.append((a[0], a[1], sz))

rows.sort(key=lambda x: -x[2])
total = len(rows); totsz = sum(x[2] for x in rows)
buckets = {'<=32': 0, '33-128': 0, '129-512': 0, '513-2048': 0, '>2048': 0}
for _, _, s in rows:
    if s <= 32: buckets['<=32'] += 1
    elif s <= 128: buckets['33-128'] += 1
    elif s <= 512: buckets['129-512'] += 1
    elif s <= 2048: buckets['513-2048'] += 1
    else: buckets['>2048'] += 1
named = sum(1 for _, n, _ in rows if not n.startswith('FUN_'))

with open(os.path.join(ROOT, 'docs', 'FUNCTIONS.md'), 'w', encoding='utf-8') as o:
    o.write('# Function index\n\n')
    o.write('**%d** functions, **%d** total code bytes; %d carry non-default names.\n\n' % (total, totsz, named))
    o.write('Source: `docs/decompiled/functions.csv` (Ghidra inventory).\n\n')
    o.write('## Size distribution\n\n| bucket (bytes) | count |\n|---|---:|\n')
    for k, v in buckets.items(): o.write('| %s | %d |\n' % (k, v))
    o.write('\n## 40 largest functions\n\n| addr | name | size |\n|---|---|---:|\n')
    for a, n, s in rows[:40]: o.write('| %s | `%s` | %d |\n' % (a, n, s))

print('functions=%d totbytes=%d named=%d buckets=%s' % (total, totsz, named, buckets))
