# -*- coding: utf-8 -*-
"""NL_re reconstruction toolkit: parse test.dll, dump section payloads, recover architecture."""
import os, struct, json, hashlib, re, math
from collections import Counter, defaultdict

SRC   = r'D:\Desktop\cs\test.dll'
ROOT  = r'D:\Desktop\cs\NL_re'
RECON = os.path.join(ROOT, '_recon')
PAYL  = os.path.join(ROOT, 'payloads')
for d in (RECON, PAYL):
    os.makedirs(d, exist_ok=True)

data = open(SRC, 'rb').read()
N = len(data)

def u16(o): return struct.unpack_from('<H', data, o)[0]
def u32(o): return struct.unpack_from('<I', data, o)[0]
def u64(o): return struct.unpack_from('<Q', data, o)[0]

assert data[:2] == b'MZ', 'not MZ'
pe = u32(0x3C)
assert data[pe:pe+4] == b'PE\x00\x00', 'no PE sig'
machine = u16(pe+4)
nsec    = u16(pe+6)
tds     = u32(pe+8)
optsz   = u16(pe+20)
magic   = u16(pe+24)
is64    = magic == 0x20b
entry   = u32(pe+24+16)
imgbase = u64(pe+24+24) if is64 else u32(pe+24+28)
numdd   = u32(pe+24+(108 if is64 else 92))
ddoff   = pe+24+(112 if is64 else 96)
datadirs = [(u32(ddoff+i*8), u32(ddoff+i*8+4)) for i in range(numdd)]
secoff  = pe+24+optsz

DDNAME = ['Export','Import','Resource','Exception','Security','Reloc','Debug','Arch',
          'GlobalPtr','TLS','LoadConfig','BoundImport','IAT','DelayImport','CLR','Reserved']

sections = []
for i in range(nsec):
    o = secoff+i*40
    name = data[o:o+8].rstrip(b'\x00').decode('latin1')
    sections.append(dict(name=name, vsize=u32(o+8), vaddr=u32(o+12),
                         rsize=u32(o+16), raddr=u32(o+20), chars=u32(o+36)))

def rva2off(rva):
    for s in sections:
        span = max(s['vsize'], s['rsize'])
        if s['vaddr'] <= rva < s['vaddr']+span:
            return s['raddr'] + (rva - s['vaddr'])
    return None

def cstr(o, m=1024):
    if o is None: return ''
    e = o
    while e < N and data[e] != 0 and e-o < m: e += 1
    return data[o:e].decode('latin1','replace')

def entropy(b):
    if not b: return 0.0
    c = Counter(b); n = len(b); H = 0.0
    for v in c.values():
        p = v/n; H -= p*math.log2(p)
    return H

def chflags(ch):
    f = []
    if ch & 0x20:        f.append('CODE')
    if ch & 0x40:        f.append('IDATA')
    if ch & 0x80:        f.append('UDATA')
    if ch & 0x20000000:  f.append('EXEC')
    if ch & 0x40000000:  f.append('READ')
    if ch & 0x80000000:  f.append('WRITE')
    return '|'.join(f)

# ---- dump section payloads ----
sec_report = []
for s in sections:
    raw = data[s['raddr']:s['raddr']+s['rsize']] if s['rsize'] else b''
    fn = re.sub(r'[^A-Za-z0-9_]', '_', s['name'].lstrip('.')) or 'sec'
    rel = 'payloads/'+fn+'.bin'
    if raw:
        open(os.path.join(PAYL, fn+'.bin'), 'wb').write(raw)
    sec_report.append(dict(name=s['name'], vaddr=hex(s['vaddr']), vsize=s['vsize'],
        raddr=hex(s['raddr']), rsize=s['rsize'], chars=hex(s['chars']),
        flags=chflags(s['chars']), entropy=round(entropy(raw),3),
        sha256=hashlib.sha256(raw).hexdigest() if raw else '',
        payload=rel if raw else None))

# ---- exports ----
exports = []
erva, esize = datadirs[0] if len(datadirs) > 0 else (0,0)
if erva:
    eo = rva2off(erva)
    base  = u32(eo+16); nfunc = u32(eo+20); nname = u32(eo+24)
    afunc = rva2off(u32(eo+28)); aname = rva2off(u32(eo+32)); aord = rva2off(u32(eo+36))
    namemap = {}
    for i in range(nname):
        namemap[u16(aord+i*2)] = cstr(rva2off(u32(aname+i*4)))
    for i in range(nfunc):
        frva = u32(afunc+i*4)
        if frva == 0: continue
        fwd = cstr(rva2off(frva)) if (erva <= frva < erva+esize) else None
        exports.append(dict(ordinal=base+i, name=namemap.get(i), rva=hex(frva), forwarder=fwd))

# ---- imports ----
imports = defaultdict(list)
irva, isize = datadirs[1] if len(datadirs) > 1 else (0,0)
if irva:
    io = rva2off(irva); k = 0
    while True:
        b = io+k*20
        oft = u32(b); nmrva = u32(b+12); ft = u32(b+16)
        if oft == 0 and nmrva == 0 and ft == 0: break
        dll = cstr(rva2off(nmrva))
        to = rva2off((oft or ft)); j = 0
        while to is not None:
            val = u64(to+j*8)
            if val == 0: break
            if val & (1 << 63):
                imports[dll].append('#'+str(val & 0xffff))
            else:
                ho = rva2off(val & 0x7fffffffffffffff)
                imports[dll].append(cstr((ho+2) if ho is not None else None))
            j += 1
        k += 1

# ---- debug / PDB ----
pdb = []
drva, dsize = datadirs[6] if len(datadirs) > 6 else (0,0)
if drva:
    do = rva2off(drva)
    for i in range(dsize//28):
        e = do+i*28
        typ = u32(e+12); ptr = u32(e+24)
        if typ == 2 and ptr and data[ptr:ptr+4] == b'RSDS':
            g = data[ptr+4:ptr+20]
            guid = '%08X-%04X-%04X-%s-%s' % (struct.unpack('<I',g[0:4])[0],
                   struct.unpack('<H',g[4:6])[0], struct.unpack('<H',g[6:8])[0],
                   g[8:10].hex().upper(), g[10:16].hex().upper())
            pdb.append(dict(guid=guid, age=u32(ptr+20), path=cstr(ptr+24)))

# ---- Rich header ----
rich = None
ridx = data.find(b'Rich', 0x40, pe)
if ridx != -1:
    key = u32(ridx+4)
    j = ridx-4; dans = None
    while j > 0x3c:
        if (u32(j) ^ key) == 0x536E6144:  # 'DanS'
            dans = j; break
        j -= 4
    if dans is not None:
        comp = []
        k = dans+16
        while k < ridx:
            cid = u32(k) ^ key; cnt = u32(k+4) ^ key
            comp.append(dict(prodid=cid >> 16, build=cid & 0xffff, count=cnt))
            k += 8
        rich = dict(key=hex(key), entries=comp)

# ---- Lua bytecode scan ----
lua = []
st = 0
while True:
    i = data.find(b'\x1bLua', st)
    if i == -1: break
    lua.append(dict(offset=hex(i), version=hex(data[i+4]) if i+4 < N else '?'))
    st = i+4

# ---- strings ----
strs = re.findall(rb'[\x20-\x7e]{5,}', data)
strset = []
seen = set()
for s in strs:
    t = s.decode('latin1')
    if t not in seen:
        seen.add(t); strset.append(t)
urls = sorted(x for x in seen if x.startswith('http'))
keywords = ['neverlose','NeverLose','nl.','lua_','luaL_','LuaJIT','luaopen','panorama',
            'client.dll','engine2.dll','GameOverlay','ImGui','D3D11','CreateDevice',
            'Present','WndProc','GetProcAddress','VMProtect','.pdb','vac','VAC',
            'cs2.exe','tier0','schemasystem','localize','steam']
kwhit = {}
raw_latin = data.decode('latin1')
for kw in keywords:
    c = raw_latin.count(kw)
    if c: kwhit[kw] = c

# ---- module grouping ----
SUF = ['Txt','Rod','Dbg','Dat','Pdt','art','rt','prof','fix','data','menu','ref']
modules = defaultdict(list)
for s in sections:
    nm = s['name'].lstrip('.')
    key = nm
    m = re.match(r'^([a-zA-Z]+?)(Txt|Rod|Dbg|Dat|Pdt)$', nm)
    if m: key = m.group(1)
    elif re.match(r'^kb5\d$', nm): key = 'kb5'
    elif nm in ('nlart','nlrt','nlprof'): key = 'nl'
    elif nm in ('uifix','fixdata'): key = 'uifix'
    elif nm in ('relTxt','relDat'): key = 'rel'
    modules[key].append(s['name'])

meta = dict(
    file=SRC, size=N, machine=hex(machine), is64=is64, magic=hex(magic),
    entry_rva=hex(entry), image_base=hex(imgbase), timestamp=tds,
    num_sections=nsec, data_dirs={DDNAME[i]: dict(rva=hex(v), size=sz)
        for i,(v,sz) in enumerate(datadirs) if v or sz},
    pdb=pdb, rich=rich, lua_chunks=lua, num_exports=len(exports),
    num_imports={k: len(v) for k,v in imports.items()},
    modules={k: v for k,v in modules.items()}, num_strings=len(strset), num_urls=len(urls))

json.dump(meta, open(os.path.join(RECON,'meta.json'),'w'), indent=2)
json.dump(sec_report, open(os.path.join(RECON,'sections.json'),'w'), indent=2)
json.dump(exports, open(os.path.join(RECON,'exports.json'),'w'), indent=2)
json.dump({k:v for k,v in imports.items()}, open(os.path.join(RECON,'imports.json'),'w'), indent=2)
open(os.path.join(RECON,'strings.txt'),'w',encoding='utf-8',errors='replace').write('\n'.join(strset))
open(os.path.join(RECON,'urls.txt'),'w',encoding='utf-8').write('\n'.join(urls))

# ---- stdout summary ----
P = print
P('== META =='); P('size=%d  sections=%d  entry=%s  base=%s  ts=%d' % (N,nsec,hex(entry),hex(imgbase),tds))
P('PDB:', pdb if pdb else 'none')
if rich:
    P('RICH entries:', len(rich['entries']))
    for e in rich['entries']: P('   prodid=%d build=%d count=%d' % (e['prodid'],e['build'],e['count']))
P('LUA chunks:', lua if lua else 'none')
P('== MODULES ==')
for k,v in modules.items(): P('  %-10s %s' % (k, v))
P('== IMPORTS ==')
for k,v in imports.items(): P('  %s (%d): %s' % (k,len(v), ', '.join(v[:12]) + (' ...' if len(v)>12 else '')))
P('== URL/endpoints (%d) ==' % len(urls))
for u in urls[:60]: P('  '+u)
P('== keyword hits ==')
for k,v in kwhit.items(): P('  %-14s %d' % (k,v))
P('== EXPORTS (%d) ==' % len(exports))
for e in exports: P('  %4d %-40s %s%s' % (e['ordinal'], e['name'], e['rva'], ('  -> '+e['forwarder']) if e['forwarder'] else ''))
P('DONE')
