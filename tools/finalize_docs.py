# -*- coding: utf-8 -*-
"""Stamp a bilingual credit footer on every .md doc (idempotent)."""
import os, glob

ROOT = r'D:\Desktop\cs\NL_re'
MARK = '<!-- fable-credit -->'
FOOTER = ('\n\n---\n' + MARK + '\n'
          '> \u4e2d\u6587\uff1a\u672c\u9879\u76ee\u7684\u5168\u90e8\u9006\u5411\u4e0e\u8fd8\u539f\u7531 '
          '**Claude Fable 5.1 Max** \u5b8c\u6210\u3002\n'
          '> English: The entire reverse-engineering reconstruction of this project was completed by '
          '**Claude Fable 5.1 Max**.\n')

mds = glob.glob(os.path.join(ROOT, '**', '*.md'), recursive=True)
n = 0
for p in mds:
    t = open(p, encoding='utf-8', errors='replace').read()
    if MARK in t:
        continue
    with open(p, 'a', encoding='utf-8') as f:
        f.write(FOOTER)
    n += 1
print('stamped %d of %d markdown files' % (n, len(mds)))
