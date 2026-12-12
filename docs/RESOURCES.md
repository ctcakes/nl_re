# Unpacked resources (index) / 解包资源

> 中文：从各节解出的全部独立资源（SVG/字体/图片/内嵌 DLL/Lua）。
> English: all standalone resources unpacked from the sections (SVG / fonts / images / embedded DLLs / Lua).

Everything recoverable as standalone resources. Tools: `unpack_resources.py`, `extract_lua.py`,
`deep_unpack.py`, `unzlib.py`, `decode_containers.py`. Machine index: `_recon/unpacked_index.json`,
`_recon/zlib_index.json`.

## SVG vector icons (~337)
- `core_rodata/` — **187** (the main ImGui icon library)
- `embedded_pe_refmenu/` — 74
- `nl_svg_icons/` 3 (brand logos), `ui_fix/` 4 (T/CT team logos), `lua_editor/` 5, `feature_menu/` 1
- **66** more inside the embedded DLLs (`embedded_pe_*/*_res/`)

## Fonts (2) — `resources/unpacked/fonts/`
- `rdata_219380.otf` (44 KB), `rdata_223F50.ttf` (25 KB) — the ImGui menu fonts (stored in `.rdata`)

## Raster images
- `neverlose_profile/` — avatar JPEG
- `spurdo_ad/` — promo PNG banner
- `feature_menu/`, `core_code/`, `core_rodata/` — misc PNG/JPG

## Embedded DLLs (28) — see `docs/EMBEDDED_DLLS.md`
- `embedded_pe_cfx/` (3), `embedded_pe_refmenu/` (25), named by content

## Lua source (9) — see `src/lua_scripts/`
- the built-in `lineup` library (~80 KB) + bundled refmenu/rdata scripts

## Not resources (kept as payload / disasm)
- **`.refmenu` bulk (~14 MB)**: native menu/renderer code + pointer/index tables (entropy 5.87). The
  only two valid zlib streams decompressed to **345 KB of zero-padding** each — no hidden assets.
- **`RCDATA/201`** (45 KB): a small custom `REDI`/`DATA` chunk container (`resources/raw/`).

## Toolchain fingerprint
- Rich header: MSVC (VS2022 / VS18-era; linker build ~`36256`). Full data in `_recon/meta.json`.

> Net: the UI resource set (fonts + ~337 SVG icons + images + 28 embedded module DLLs + the Lua
> scripting library) is fully extracted. What remains in the binary is native code, which is kept as
> exact payloads and covered by `docs/disasm/` + `docs/decompiled/`.


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
