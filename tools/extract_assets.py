# -*- coding: utf-8 -*-
"""Extract .rsrc (version/icon/manifest), carve embedded assets, verify byte-faithful rebuild."""
import os, struct, json, hashlib, re

SRC   = r'D:\Desktop\cs\test.dll'
ROOT  = r'D:\Desktop\cs\NL_re'
RECON = os.path.join(ROOT, '_recon')
PAYL  = os.path.join(ROOT, 'payloads')
RES   = os.path.join(ROOT, 'resources')
ASSET = os.path.join(ROOT, 'assets')
for d in (RECON, PAYL, RES, ASSET, os.path.join(RES,'raw')):
    os.makedirs(d, exist_ok=True)

data = open(SRC,'rb').read(); N = len(data)
u16 = lambda o: struct.unpack_from('<H', data, o)[0]
u32 = lambda o: struct.unpack_from('<I', data, o)[0]
pe = u32(0x3c); nsec = u16(pe+6); optsz = u16(pe+20)
numdd = u32(pe+24+108); ddoff = pe+24+112
datadirs = [(u32(ddoff+i*8), u32(ddoff+i*8+4)) for i in range(numdd)]
secoff = pe+24+optsz
sections = []
for i in range(nsec):
    o = secoff+i*40
    sections.append(dict(name=data[o:o+8].rstrip(b'\x00').decode('latin1'),
        vsize=u32(o+8), vaddr=u32(o+12), rsize=u32(o+16), raddr=u32(o+20)))
def rva2off(rva):
    for s in sections:
        span = max(s['vsize'], s['rsize'])
        if s['vaddr'] <= rva < s['vaddr']+span:
            return s['raddr']+(rva-s['vaddr'])
    return None

# ---------- 1. byte-faithful rebuild manifest + verify ----------
first = min(s['raddr'] for s in sections if s['rsize'])
header = data[:first]
open(os.path.join(PAYL,'_header.bin'),'wb').write(header)
last_end = max(s['raddr']+s['rsize'] for s in sections if s['rsize'])
overlay = data[last_end:]
if overlay: open(os.path.join(PAYL,'_overlay.bin'),'wb').write(overlay)
manifest = dict(size=N, header='payloads/_header.bin', header_len=len(header),
    overlay=('payloads/_overlay.bin' if overlay else None), overlay_off=last_end,
    orig_sha256=hashlib.sha256(data).hexdigest(),
    sections=[dict(name=s['name'], raddr=s['raddr'], rsize=s['rsize'],
        payload=('payloads/'+re.sub(r'[^A-Za-z0-9_]','_',s['name'].lstrip('.'))+'.bin') if s['rsize'] else None)
        for s in sections])
json.dump(manifest, open(os.path.join(RECON,'rebuild_manifest.json'),'w'), indent=2)
buf = bytearray(N); buf[:len(header)] = header
for s in sections:
    if s['rsize']:
        buf[s['raddr']:s['raddr']+s['rsize']] = data[s['raddr']:s['raddr']+s['rsize']]
if overlay: buf[last_end:] = overlay
print('REBUILD-VERIFY', 'OK' if bytes(buf)==data else 'MISMATCH')

# ---------- 2. .rsrc resources ----------
RT = {1:'CURSOR',2:'BITMAP',3:'ICON',4:'MENU',5:'DIALOG',6:'STRING',8:'FONT',9:'ACCEL',
      10:'RCDATA',11:'MSGTABLE',12:'GRP_CURSOR',14:'GRP_ICON',16:'VERSION',24:'MANIFEST'}
leaves = []
try:
    rrva, rsz = datadirs[2]
    rbase = rva2off(rrva)
    def walk(off, path):
        nnamed = u16(off+12); nid = u16(off+14)
        for i in range(nnamed+nid):
            e = off+16+i*8
            namev = u32(e); offv = u32(e+4)
            if namev & 0x80000000:
                so = rbase+(namev & 0x7fffffff); ln = u16(so)
                nm = data[so+2:so+2+ln*2].decode('utf-16le','replace')
            else:
                nm = namev
            if offv & 0x80000000:
                walk(rbase+(offv & 0x7fffffff), path+[nm])
            else:
                de = rbase+offv; drva = u32(de); dsz = u32(de+4)
                leaves.append(dict(path=path+[nm], off=rva2off(drva), size=dsz))
    walk(rbase, [])
    for lf in leaves:
        if lf['off'] is None: continue
        t = lf['path'][0]; tn = RT.get(t, 'T'+str(t))
        nm = '_'.join(str(x) for x in lf['path'])
        open(os.path.join(RES,'raw', tn+'_'+nm+'.bin'),'wb').write(data[lf['off']:lf['off']+lf['size']])
    # manifest
    for lf in leaves:
        if lf['path'][0]==24 and lf['off']:
            open(os.path.join(RES,'neverwin.manifest'),'wb').write(data[lf['off']:lf['off']+lf['size']])
    # version info -> readable strings
    for lf in leaves:
        if lf['path'][0]==16 and lf['off']:
            vd = data[lf['off']:lf['off']+lf['size']]
            txt = vd.decode('utf-16le','replace')
            parts = [p for p in re.split('\x00+', txt) if len(p.strip())>1 and all(32<=ord(c)<127 for c in p)]
            open(os.path.join(RES,'version.txt'),'w',encoding='utf-8').write('\n'.join(parts))
    # icons -> .ico
    icons = {}; groups = []
    for lf in leaves:
        if lf['path'][0]==3 and lf['off']: icons[lf['path'][1]] = data[lf['off']:lf['off']+lf['size']]
        if lf['path'][0]==14 and lf['off']: groups.append(lf)
    for gi,g in enumerate(groups):
        gd = data[g['off']:g['off']+g['size']]; cnt = struct.unpack_from('<H',gd,4)[0]
        ico = bytearray(struct.pack('<HHH',0,1,cnt)); imgs=[]; off = 6+16*cnt
        for i in range(cnt):
            e = 6+14*i
            w=gd[e]; h=gd[e+1]; cc=gd[e+2]
            planes=struct.unpack_from('<H',gd,e+4)[0]; bc=struct.unpack_from('<H',gd,e+6)[0]
            iid=struct.unpack_from('<H',gd,e+12)[0]; img=icons.get(iid,b'')
            ico += struct.pack('<BBBBHHII',w,h,cc,0,planes,bc,len(img),off); imgs.append(img); off += len(img)
        for img in imgs: ico += img
        open(os.path.join(RES,'app_%d.ico'%gi),'wb').write(ico)
    print('RES leaves=%d icons=%d' % (len(leaves), len(groups)))
except Exception as e:
    print('RES-ERR', repr(e))

# ---------- 3. carve embedded assets ----------
carved = []
def save(kind, off, blob, ext):
    if len(blob) < 64: return
    p = os.path.join(ASSET, '%s_%06X.%s' % (kind, off, ext))
    open(p,'wb').write(blob); carved.append(dict(kind=kind, off=hex(off), size=len(blob)))
# PNG
i=0
while True:
    i = data.find(b'\x89PNG\r\n\x1a\n', i)
    if i<0: break
    j = data.find(b'IEND\xaeB`\x82', i)
    if j<0: break
    save('png', i, data[i:j+8], 'png'); i = j+8
# JPEG
i=0
while True:
    i = data.find(b'\xff\xd8\xff', i)
    if i<0: break
    j = data.find(b'\xff\xd9', i+3)
    if j<0: break
    blob = data[i:j+2]
    if len(blob) > 800: save('jpg', i, blob, 'jpg')
    i = j+2
# WOFF / WOFF2 (length at +8 BE)
for magic,ext in [(b'wOFF','woff'), (b'wOF2','woff2')]:
    i=0
    while True:
        i = data.find(magic, i)
        if i<0: break
        try:
            ln = struct.unpack_from('>I', data, i+8)[0]
            if 64 < ln < 20_000_000 and i+ln <= N: save('font', i, data[i:i+ln], ext)
        except: pass
        i += 4
# sfnt fonts: OTTO / 00010000 / true  (size = max(table offset+length))
def sfnt_size(off):
    num = struct.unpack_from('>H', data, off+4)[0]
    if num==0 or num>200: return 0
    end = 0
    for k in range(num):
        e = off+12+16*k
        o = struct.unpack_from('>I', data, e+8)[0]
        l = struct.unpack_from('>I', data, e+12)[0]
        if o > 30_000_000 or l > 30_000_000: return 0
        end = max(end, o+l)
    return end
for magic,ext in [(b'OTTO','otf')]:
    i=0
    while True:
        i = data.find(magic, i)
        if i<0: break
        try:
            sz = sfnt_size(i)
            if 2000 < sz < 20_000_000 and i+sz <= N: save('font', i, data[i:i+((sz+3)&~3)], ext)
        except: pass
        i += 4
json.dump(carved, open(os.path.join(RECON,'carved_assets.json'),'w'), indent=2)
from collections import Counter
c = Counter(x['kind']+'.'+x.get('ext','') if False else x['kind'] for x in carved)
print('CARVED', dict(Counter(x['kind'] for x in carved)), 'total', len(carved))
print('DONE')
