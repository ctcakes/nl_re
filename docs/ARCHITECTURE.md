# neverwin-v2 — architecture / 架构

> 中文：本文梳理 `test.dll` 的身份、工具链、子系统（D3D11+ImGui 渲染 / 输入 / WinHTTP 网络 / Lua 引擎）、
> 模块化节布局、运行时数据流、导出接口与资源。下文表格/数据为通用记法。
> English: this document covers `test.dll`'s identity, toolchain, subsystems (D3D11+ImGui render /
> input / WinHTTP net / Lua engine), the modular section layout, runtime data flow, the export
> interface, and resources. Tables below are language-neutral.


## 1. Identity & toolchain

| Property | Value |
|---|---|
| Original file | `test.dll` (32,558,592 bytes) |
| sha256 | `6910478d289feb5c82fb545c6cfc49f485f80b73aab6d613891c081ec514b188` |
| Type | Native PE32+ DLL, x86-64 (not .NET / not managed) |
| ImageBase | `0x180000000` |
| Entry (RVA) | `0x19E0110` |
| PDB | `E:\Projects\neverwin-v2\bin\x64\Release\neverwin.pdb` |
| Toolchain | Microsoft VS2022 / MSVC (Rich header link ~`36256`) |
| Sections | 37 (6 standard + 31 custom/module/asset) |
| Product | Free **NeverLose** CS2 (Source 2) internal cheat module |

Evidence for product identity: endpoints `lua.neverlose.cc`, `neverlose.cc/tickets/`,
`spurdoverse.app ... utm_campaign=vaclive_nov26` (a "freenl" promo); strings `panorama` (x79),
`client.dll`, `engine2.dll`, `schemasystem`, `tier0`, `localize`; and a Dear ImGui FAQ URL.

## 2. Subsystems (from imports + strings)

| Subsystem | Evidence | Reconstructed in |
|---|---|---|
| **Render / overlay** | `d3d11!D3D11CreateDeviceAndSwapChain`, `D3DCOMPILER_47!D3DCompile`, ImGui strings | `src` → `Renderer` |
| **Input** | `user32` RawInput (`GetRawInputData`), `GetAsyncKeyState`, `ClipCursor`; `imm32` IME | `src` → `InputManager` |
| **Networking** | `winhttp` (Open/Connect/OpenRequest/SendRequest/ReadData/CrackUrl ...) | `src` → `NetClient` |
| **Scripting** | ~73 `lua_*` refs; scripts hosted at `lua.neverlose.cc`; CRT re-exported for FFI | `src` → `LuaEngine` |
| **System** | `advapi32` registry (HWID), `shell32` tray (`Shell_NotifyIconW`), `ole32` COM | folded into Core |

Note: the CS2 game modules (`client.dll`, `engine2.dll`, `schemasystem.dll`, `tier0.dll`) are **not**
imported — they are resolved at runtime (the module is injected into `cs2.exe`), which is why the
import table only lists OS + rendering + net DLLs.

## 3. Module / section architecture

The binary links each logical module into **dedicated, named PE sections** (see `MODULES.md` and
`SECTIONS.md`). This is a maintainability/integrity pattern: a module's code (`*Txt`), rodata
(`*Rod`), data (`*Dat`), debug (`*Dbg`) and proto-data (`*Pdt`) live together and can be updated or
hash-checked independently.

Observed modules: `nl` (`.nlart/.nlrt/.nlprof`), `lua`, `spu`, `rt5`, `kb5` (`.kb50`-`.kb54`),
`help`, `rel`, `uifix` (`.uifix/.fixdata`), plus big asset blobs `.cfx` (~1.7 MB) and
`.refmenu` (~15 MB, RWX — menu fonts/atlases/compiled resources).

## 4. Runtime data flow (reconstructed)

```
DllMain(PROCESS_ATTACH)
  └─ worker thread → Core::Start
       ├─ NetClient.Authenticate()     // HWID → neverlose.cc, session token
       ├─ NetClient.FetchLuaIndex()    // GET lua.neverlose.cc
       ├─ Renderer.Initialize()        // D3D11 device, D3DCompile shaders, ImGui
       ├─ InputManager.Initialize()    // raw input + IME hooks
       ├─ LuaEngine.Initialize()       // open state, register API, bind CRT re-exports
       └─ ModuleManager.LoadAll()       // spu/rt5/kb5/help/rel/nl/uifix
  per frame (hooked Present):
       Core::Tick → Input.Poll → Modules.Tick → Renderer.RenderMenu
  loader hook:
       NLUpdateProfile(ctx) → Net.DownloadProfile → Modules.ApplyProfile → Lua.ReloadScripts
```

## 5. Exported interface

Only **one** business export: `NLUpdateProfile` (ordinal 178, RVA `0x1C69130`). The other 177
exports are **re-exported UCRT** functions (`printf`/`scanf`/`sprintf` families) — the DLL statically
links the CRT and surfaces it so modules / compiled Lua can bind against a single runtime. Full list:
`EXPORTS.md` / `src/neverwin_full_exports.def`.

## 6. Resources & assets

- `.rsrc`: app **manifest** (`asInvoker`) + one **`RCDATA/201`** (~45 KB) custom `REDI`/`DATA`
  chunked blob (preserved at `resources/raw/RCDATA_10_201_1033.bin`).
- Carved from the image: 2 PNG + 9 JPG (UI banners/avatars) + 1 OTF font → `assets/`.
- Large opaque resources (`.refmenu`, `.cfx`, `.nlart`) kept as payloads.

## 7. Recovered-as-source vs kept-as-payload

| Recovered as source/structure | Kept as `.bin` payload (per task) |
|---|---|
| Export table (`.def`), public header | `.text` (5.5 MB native code) |
| Import map, subsystem interfaces | `.rdata` / `.data` |
| Module/section map, lifecycle | module sections (spu/rt5/kb5/help/rel/nl/uifix) |
| Resources (manifest/RCDATA), assets | `.refmenu` / `.cfx` / `.nlart` blobs |
| Build system, docs | everything else needed for byte-identical rebuild |

Per-function C++ recovery of the 5.5 MB `.text` is out of scope; Ghidra decompilation of key
functions (entry, `NLUpdateProfile`, net/render/string xrefs) is exported under `docs/decompiled/`.


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
