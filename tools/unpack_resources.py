# -*- coding: utf-8 -*-
"""Unpack every recoverable resource from each section: embedded PE/DLLs, SVG, PNG, JPEG, Lua."""
import os, re, struct, json

ROOT = r'D:\Desktop\cs\NL_re'
man  = json.load(open(os.path.join(ROOT, '_recon', 'rebuild_manifest.json'), encoding='utf-8'))
OUT  = os.path.join(ROOT, 'resources', 'unpacked')

FRIENDLY = {
    '.text':'core_code', '.rdata':'core_rodata', '.data':'core_data', '.pdata':'exception_unwind',
    '.rsrc':'win32_resources', '.reloc':'base_relocations', '.fptable':'func_ptr_table',
    '.nlart':'nl_svg_icons', '.nlrt':'neverlose_runtime', '.nlprof':'neverlose_profile',
    '.uifix':'ui_fix', '.fixdata':'ui_fix_data',
    '.luaTxt':'lua_editor_code', '.luaRod':'lua_editor', '.luaDbg':'lua_editor_dbg',
    '.luaDat':'lua_editor_data', '.luaPdt':'lua_editor_pdt',
    '.spuTxt':'spurdo_ad_code', '.spuRod':'spurdo_ad', '.spuDbg':'spurdo_ad_dbg', '.spuPdt':'spurdo_ad_pdt',
    '.rt5Txt':'feature_menu_code', '.rt5Rod':'feature_menu', '.rt5Dat':'feature_menu_data',
    '.rt5Dbg':'feature_menu_dbg', '.rt5Pdt':'feature_menu_pdt',
    '.kb50':'menu_input_code', '.kb51':'menu_input', '.kb52':'menu_input_x2',
    '.kb53':'menu_input_x3', '.kb54':'menu_input_x4',
    '.helpTxt':'feature_help_code', '.helpDat':'lua_lineup_library',
    '.relTxt':'release_code', '.relDat':'release_data',
    '.cfx':'embedded_pe_cfx', '.refmenu':'embedded_pe_refmenu',
}
def friendly(n): return FRIENDLY.get(n, n.lstrip('.') or 'sec')

def pe_size(b, start):
    try:
        if b[start:start+2] != b'MZ': return None
        e = struct.unpack_from('<I', b, start+0x3c)[0]
        pe = start+e
        if pe+4 > len(b) or b[pe:pe+4] != b'PE\x00\x00': return None
        nsec  = struct.unpack_from('<H', b, pe+6)[0]
        optsz = struct.unpack_from('<H', b, pe+20)[0]
        soh   = struct.unpack_from('<I', b, pe+24+60)[0]  # SizeOfHeaders
        secoff = pe+24+optsz
        end = soh
        for i in range(nsec):
            o = secoff+i*40
            raw = struct.unpack_from('<I', b, o+16)[0]
            ptr = struct.unpack_from('<I', b, o+20)[0]
            end = max(end, ptr+raw)
        if end <= 0 or start+end > len(b): return None
        return end
    except Exception:
        return None

summary = []
for s in man['sections']:
    name, pay = s['name'], s['payload']
    if not pay: continue
    b = open(os.path.join(ROOT, pay), 'rb').read()
    fn = friendly(name)
    d  = os.path.join(OUT, fn)
    items = []
    def emit(sub, data):
        os.makedirs(d, exist_ok=True)
        open(os.path.join(d, sub), 'wb').write(data)
        items.append((sub, len(data)))

    # 1) embedded PE/DLLs
    pos = 0
    while True:
        i = b.find(b'MZ', pos)
        if i < 0: break
        sz = pe_size(b, i)
        if sz and sz > 4096:
            emit('embedded_%06X.dll' % i, b[i:i+sz]); pos = i+sz
        else:
            pos = i+2
    # 2) SVG
    for m in re.finditer(rb'<svg\b[^>]*>.*?</svg>', b, re.DOTALL):
        emit('icon_%06X.svg' % m.start(), m.group(0))
    # 3) PNG
    pos = 0
    while True:
        i = b.find(b'\x89PNG\r\n\x1a\n', pos)
        if i < 0: break
        j = b.find(b'IEND\xaeB`\x82', i)
        if j < 0: break
        emit('img_%06X.png' % i, b[i:j+8]); pos = j+8
    # 4) JPEG
    pos = 0
    while True:
        i = b.find(b'\xff\xd8\xff', pos)
        if i < 0: break
        j = b.find(b'\xff\xd9', i+3)
        if j < 0: break
        if j+2-i > 600: emit('img_%06X.jpg' % i, b[i:j+2])
        pos = j+2
    # 5) Lua source (text sections only; avoid core code/data)
    if name not in ('.text', '.rdata', '.data'):
        txt = b.decode('latin1', 'ignore')
        printable = sum(1 for c in b if 32 <= c < 127 or c in (9, 10, 13))
        if len(b) and printable/len(b) > 0.65 and 'local ' in txt and 'function' in txt and 'end' in txt:
            emit('script_%s.lua' % fn, b)

    if items:
        summary.append(dict(section=name, friendly=fn, items=items))
        kinds = {}
        for sub, _ in items:
            k = sub.split('.')[-1]; kinds[k] = kinds.get(k, 0) + 1
        print('%-10s -> %-22s : %s' % (name, fn, kinds))

json.dump(summary, open(os.path.join(ROOT, '_recon', 'unpacked_index.json'), 'w'), indent=2)
tot = sum(len(x['items']) for x in summary)
print('\nTOTAL extracted items: %d across %d sections' % (tot, len(summary)))
