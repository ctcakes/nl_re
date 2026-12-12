# -*- coding: utf-8 -*-
"""Deep unpack: validated fonts (TTF/OTF) + recursive embedded-DLL resources + refmenu coverage."""
import os, re, struct, json, glob

ROOT = r'D:\Desktop\cs\NL_re'
man  = json.load(open(os.path.join(ROOT, '_recon', 'rebuild_manifest.json'), encoding='utf-8'))
UNP  = os.path.join(ROOT, 'resources', 'unpacked')
FONTS = os.path.join(UNP, 'fonts'); os.makedirs(FONTS, exist_ok=True)

KNOWN = {b'cmap', b'glyf', b'head', b'hhea', b'hmtx', b'loca', b'maxp', b'name', b'post',
         b'OS/2', b'cvt ', b'fpgm', b'prep', b'CFF ', b'GPOS', b'GSUB', b'kern', b'gasp'}

def sfnt_size(b, off):
    if off+12 > len(b): return 0
    num = struct.unpack_from('>H', b, off+4)[0]
    if num == 0 or num > 64: return 0
    end = 0; good = 0
    for k in range(num):
        e = off+12+16*k
        if e+16 > len(b): return 0
        tag = b[e:e+4]
        o = struct.unpack_from('>I', b, e+8)[0]
        l = struct.unpack_from('>I', b, e+12)[0]
        if tag in KNOWN: good += 1
        if o > len(b) or l > len(b) or o+l > len(b): return 0
        end = max(end, o+l)
    return end if good >= 3 else 0

def find_fonts(b):
    out = []
    for magic, ext in ((b'OTTO', 'otf'), (b'\x00\x01\x00\x00', 'ttf'), (b'true', 'ttf')):
        i = 0
        while True:
            i = b.find(magic, i)
            if i < 0: break
            sz = sfnt_size(b, i)
            if 4000 < sz < 20_000_000:
                out.append((i, (sz+3) & ~3, ext))
            i += 4
    return out

# 1) fonts across all sections
fc = 0
for s in man['sections']:
    if not s['payload']: continue
    b = open(os.path.join(ROOT, s['payload']), 'rb').read()
    for off, sz, ext in find_fonts(b):
        open(os.path.join(FONTS, '%s_%06X.%s' % (s['name'].lstrip('.'), off, ext)), 'wb').write(b[off:off+sz])
        fc += 1
print('fonts extracted:', fc)

# 2) recursive embedded-DLL resources (SVG + PNG)
rec = 0
for dll in glob.glob(os.path.join(UNP, 'embedded_pe_*', '*.dll')):
    b = open(dll, 'rb').read()
    sub = os.path.splitext(dll)[0] + '_res'
    got = []
    for m in re.finditer(rb'<svg\b[^>]*>.*?</svg>', b, re.DOTALL):
        got.append(('icon_%06X.svg' % m.start(), m.group(0)))
    pos = 0
    while True:
        i = b.find(b'\x89PNG\r\n\x1a\n', pos)
        if i < 0: break
        j = b.find(b'IEND\xaeB`\x82', i)
        if j < 0: break
        got.append(('img_%06X.png' % i, b[i:j+8])); pos = j+8
    if got:
        os.makedirs(sub, exist_ok=True)
        for nm, data in got:
            open(os.path.join(sub, nm), 'wb').write(data); rec += 1
print('recursive embedded resources:', rec)

# 3) refmenu coverage
rb = open(os.path.join(ROOT, 'payloads', 'refmenu.bin'), 'rb').read()
cov = sum(os.path.getsize(f) for f in glob.glob(os.path.join(UNP, 'embedded_pe_refmenu', '*')) if os.path.isfile(f))
fcov = sum(os.path.getsize(f) for f in glob.glob(os.path.join(FONTS, 'refmenu_*')))
print('refmenu: %d bytes; embedded+assets %d, fonts %d => %.1f%% classified'
      % (len(rb), cov, fcov, 100.0*(cov+fcov)/len(rb)))
