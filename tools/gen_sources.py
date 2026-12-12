# -*- coding: utf-8 -*-
"""Generate reconstructed source stubs + docs from _recon/*.json (data-driven, faithful)."""
import os, json, re
from collections import OrderedDict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
R = os.path.join(ROOT, '_recon')
load = lambda n: json.load(open(os.path.join(R, n), encoding='utf-8'))
meta = load('meta.json'); secs = load('sections.json'); exps = load('exports.json'); imps = load('imports.json')
for d in ('src', os.path.join('include','neverwin'), 'docs'):
    os.makedirs(os.path.join(ROOT, d), exist_ok=True)

def modkey(name):
    n = name.lstrip('.')
    m = re.match(r'^(.*?)(Txt|Rod|Dbg|Dat|Pdt)$', n)
    if m and m.group(1): return m.group(1)
    if re.match(r'^kb5\d$', n): return 'kb5'
    if n in ('nlart','nlrt','nlprof'): return 'nl'
    if n in ('uifix','fixdata'): return 'uifix'
    return n

mods = OrderedDict()
for s in secs:
    mods.setdefault(modkey(s['name']), []).append(s['name'])

# ---- full export table .def ----
with open(os.path.join(ROOT,'src','neverwin_full_exports.def'),'w',encoding='utf-8') as f:
    f.write('; Full export table reconstructed from test.dll (neverwin-v2)\n')
    f.write('; 177 entries are re-exported UCRT; the single business export is NLUpdateProfile.\n')
    f.write('LIBRARY neverwin\nEXPORTS\n')
    for e in sorted(exps, key=lambda x: x['ordinal']):
        n = e['name'] or ('ord_%d' % e['ordinal'])
        if e['forwarder']:
            f.write('    %s=%s @%d\n' % (n, e['forwarder'], e['ordinal']))
        else:
            f.write('    %s @%d\n' % (n, e['ordinal']))

# ---- buildable stub .def ----
with open(os.path.join(ROOT,'src','neverwin.def'),'w',encoding='utf-8') as f:
    f.write('EXPORTS\n    NLUpdateProfile @178\n')

# ---- public header ----
with open(os.path.join(ROOT,'include','neverwin','neverwin.h'),'w',encoding='utf-8') as f:
    f.write('#pragma once\n')
    f.write('// neverwin-v2 reconstructed public interface (from test.dll).\n')
    f.write('// Native x64, ImageBase 0x180000000, VS2022/MSVC, DX11 + ImGui + WinHTTP + Lua.\n')
    f.write('#ifdef __cplusplus\nextern "C" {\n#endif\n')
    f.write('// Only non-CRT export (ordinal 178, orig RVA 0x1c69130).\n')
    f.write('// Loader-facing entry; exact signature not recoverable from binary.\n')
    f.write('__declspec(dllexport) int NLUpdateProfile(void* ctx);\n')
    f.write('#ifdef __cplusplus\n}\n#endif\n')

# ---- docs/EXPORTS.md ----
with open(os.path.join(ROOT,'docs','EXPORTS.md'),'w',encoding='utf-8') as f:
    f.write('# Exports (%d)\n\n' % len(exps))
    f.write('All but `NLUpdateProfile` are re-exported UCRT functions (statically-linked CRT surfaced for modules/Lua FFI).\n\n')
    f.write('| Ord | Name | RVA | Forwarder |\n|---:|---|---|---|\n')
    for e in sorted(exps, key=lambda x: x['ordinal']):
        f.write('| %d | `%s` | %s | %s |\n' % (e['ordinal'], e['name'], e['rva'], e['forwarder'] or ''))

# ---- docs/IMPORTS.md ----
roles = {'d3d11.dll':'Direct3D 11 — own device/swapchain for the ImGui overlay',
  'D3DCOMPILER_47.dll':'Runtime HLSL compilation (menu shaders)',
  'WINHTTP.dll':'HTTP(S) client — auth, update, fetch Lua scripts from lua.neverlose.cc',
  'USER32.dll':'Window class, raw input, clipboard, cursor clip, messages',
  'IMM32.dll':'IME composition (in-menu text input)',
  'GDI32.dll':'Device caps','ADVAPI32.dll':'Registry (HWID / config)',
  'SHELL32.dll':'Tray icon + ShellExecute','ole32.dll':'COM init',
  'KERNEL32.dll':'Core OS / CRT runtime'}
with open(os.path.join(ROOT,'docs','IMPORTS.md'),'w',encoding='utf-8') as f:
    f.write('# Imports\n\n')
    for dll, fns in imps.items():
        f.write('## %s (%d)\n%s\n\n' % (dll, len(fns), roles.get(dll,'')))
        f.write('`' + '`, `'.join(fns) + '`\n\n')

# ---- docs/SECTIONS.md ----
with open(os.path.join(ROOT,'docs','SECTIONS.md'),'w',encoding='utf-8') as f:
    f.write('# Sections (%d)\n\n' % len(secs))
    f.write('| Name | VA | VSize | RawSize | Flags | Entropy | Payload |\n|---|---|---:|---:|---|---:|---|\n')
    for s in secs:
        f.write('| `%s` | %s | %d | %d | %s | %s | %s |\n' % (s['name'], s['vaddr'], s['vsize'], s['rsize'], s['flags'], s['entropy'], s['payload'] or ''))

# ---- docs/MODULES.md ----
MOD = {
 'text':'Main native code: cheat core, Source2 (schemasystem/tier0) interaction, ImGui, net glue',
 'rdata':'Read-only data / vtables / RTTI / string pool',
 'data':'Mutable globals',
 'pdata':'x64 exception unwind info (RUNTIME_FUNCTION)',
 'fptable':'Function-pointer / dispatch table',
 'rsrc':'Win32 resources (app manifest + RCDATA/201 blob)',
 'reloc':'Base relocations',
 'nl':'NeverLose runtime group: .nlart (art/icons), .nlrt (runtime), .nlprof (profile/profiling)',
 'uifix':'UI fix/patch module: .uifix (code) + .fixdata (data)',
 'lua':'Lua scripting engine module: .luaTxt(code)/.luaRod(rodata)/.luaDbg/.luaDat/.luaPdt(proto)',
 'spu':'Feature module "spu" with dedicated code+rodata+debug+protodata sections',
 'rt5':'Feature module "rt5" with dedicated code+rodata+data sections',
 'kb5':'Module "kb5x": 5 variant sections .kb50-.kb54 (small code/data blocks)',
 'help':'Help/encyclopedia module: .helpTxt (code) + .helpDat (data)',
 'rel':'Module "rel": .relTxt (code) + .relDat (data)',
 'cfx':'~1.7MB config/effects blob (.cfx)',
 'refmenu':'~15MB menu resource blob (fonts/atlases/compiled menu assets), RWX',
}
with open(os.path.join(ROOT,'docs','MODULES.md'),'w',encoding='utf-8') as f:
    f.write('# Module / section architecture\n\n')
    f.write('The original links each logical module into dedicated, named PE sections so modules can be updated and integrity-checked independently.\n\n')
    for k, v in mods.items():
        f.write('## `%s`\n- Sections: %s\n- Role: %s\n\n' % (k, ', '.join('`%s`' % x for x in v), MOD.get(k, '(inferred)')))

print('gen_sources: wrote .def (%d exports), header, and 4 docs; modules=%d' % (len(exps), len(mods)))
