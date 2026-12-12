# Recovered Lua source

Readable Lua carved verbatim from the section payloads by `tools/extract_lua.py`
(index: `_recon/lua_index.json`). This is genuine source — the cheat's Lua scripting helpers.

| File | From section | Size | What |
|---|---|---:|---|
| `helpDat_000000.lua` | `.helpDat` (lua_lineup_library) | 41.5K | built-in `lineup` library, part 1 (`vec`/`angle`/`yaw`/`finite`/`command` helpers) |
| `helpDat_00E000.lua` | `.helpDat` | 40.1K | `lineup` library, part 2 |
| `refmenu_688A00.lua` | `.refmenu` | 17.1K | menu / default Lua bundled in refmenu |
| `refmenu_681000.lua` | `.refmenu` | 15.4K | menu / default Lua |
| `refmenu_684E00.lua` | `.refmenu` | 15.3K | menu / default Lua |
| `refmenu_67D800.lua` | `.refmenu` | 14.3K | menu / default Lua |
| `rdata_176C10.lua` | `.rdata` | 11.3K | Lua snippet in rodata |
| `rdata_175EC0.lua` | `.rdata` | 0.3K | Lua snippet |
| `rdata_17C220.lua` | `.rdata` | 0.3K | Lua snippet |

Note: a run may be a fragment where binary data split one logical script; concatenate same-section
runs by ascending offset if you need the whole chunk. The `lineup` library is injected into every
Lua state by `LineupRegister` (no `require`/FFI needed), exposing a safe movement/lineup API.


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
