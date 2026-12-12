# NeverLose custom formats & magics / 自定义格式与魔数

> 中文：专有容器魔数目录（NLPROF1 / NLMKT02 / NLNLEV1 / NLUPD01 / NIGHT01 / LineupRegister）。
> English: catalog of the proprietary container magics (NLPROF1 / NLMKT02 / NLNLEV1 / NLUPD01 / NIGHT01 / LineupRegister).

Catalog of the proprietary container magics across the sections / embedded DLLs (`tools/formats.py`).

| Magic | Where | Meaning |
|---|---|---|
| `NLPROF1` | `.nlprof` @0 | **User-profile container** (see layout below). Holds avatar JPEG + username + a ref to `NLRelease.dll`'s export table. |
| `NLRelease.dll` | `.nlprof` @0x1171C | The **release module name** of this DLL, listed with its exports `NLUpdateProfile` + re-exported CRT. |
| `NLMKT02` | `.refmenu` / `marketplace_profile` DLL | **Marketplace module** — the same tag `NLUpdateProfile` validates at `ctx+0x8120`. |
| `NLNLEV1` | `.refmenu` / `extensions_nle_loader` DLL | **NLE (extensions) loader** version magic. |
| `NLUPD01` | `.uifix` @0x5014 | **UI update** module magic (patches UI / Source2 schema). |
| `NIGHT01` | `.refmenu` / `module_night01` DLL | A themed module; payload begins `--NIGHT01\n<svg…>` (Lua + SVG). |
| `LineupRegister` | `.helpDat` @0x20 | The C registrar that injects the Lua **`lineup`** library into each state ("no require/FFI/insecure needed"). |

## `NLPROF1` layout (`.nlprof`)

```
+0x00  "NLPROF1\0"
+0x08  u32 version        = 1
+0x0C  u32                = 0x200
+0x10  u32 count          = 2
+0x28  u32 avatar_size    = 0x19B0 (6576)      <- matches the extracted avatar JPEG
+0x30  6-byte id / hash   (be 31 6b 71 f3 aa)
 ...   avatar JPEG + username ("viera1337") stored later in the blob
+0x1171C  mini export table: NLRelease.dll / NLUpdateProfile / __swprintf_l / …
```

## Recovered Lua (merged)

`tools/merge_lua.py` combines the carved fragments into coherent files under `src/lua_scripts/`:
- `lineup_library.lua` (2 parts, the built-in `lineup` API)
- `refmenu_scripts.lua` (4 parts)
- `rdata_snippets.lua` (3 parts)

> Together with `docs/EMBEDDED_DLLS.md` and `docs/PAYLOAD_NAMES.md`, this completes the naming +
> format recovery: every section, embedded DLL, and container magic is identified.


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
