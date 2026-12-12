# Restored payload names / 还原的 payload 命名

> 中文：根据每节的内容推断出的可读名称。
> English: human-meaningful names inferred per section from its content.

Meaningful names inferred from each section's **content** (strings, embedded files, disassembly).
Machine map: `_recon/section_strings.json`, `_recon/unpacked_index.json`. Friendly names are also
carried in the C++ payload registry (`src/payloads/payload_registry.*`).

| Section | Restored name | What it actually is | Unpacked to `resources/unpacked/` |
|---|---|---|---|
| `.text` | `core_code` | Main native code (cheat core) | (disasm/decompile only) |
| `.rdata` | `core_rodata` | Read-only data **+ the SVG icon library** | 187 SVG, 5 JPG |
| `.data` | `core_data` | Mutable globals | — |
| `.pdata` | `exception_unwind` | x64 unwind info | — |
| `.rsrc` | `win32_resources` | App manifest + `RCDATA/201` | (resources/raw) |
| `.reloc` | `base_relocations` | Base relocations | — |
| `.fptable` | `func_ptr_table` | Function-pointer table | — |
| `.nlart` | `nl_svg_icons` | NeverLose SVG logos/art (`t_logo`/`ct_logo`) | 3 SVG |
| `.nlrt` | `neverlose_runtime` | Runtime data (binary) | — |
| `.nlprof` | `neverlose_profile` | **User profile**: username `viera1337` + avatar JPEG + `NLRelease.dll` | 1 JPG (avatar) |
| `.uifix` / `.fixdata` | `ui_fix` | UI patch: Source2 light-entity schema (`C_BarnLight`…) + team-logo SVG + `NLUPD01` | 4 SVG |
| `.luaTxt`…`.luaPdt` | `lua_editor` | In-menu **Lua script editor** (code + UI strings/icons, `nl-editor-`) | 5 SVG |
| `.spuTxt`…`.spuPdt` | `spurdo_ad` | **Spurdo promo-banner** module (`banner.dll`): PNG banner + spurdoverse link | 1 PNG |
| `.rt5Txt`…`.rt5Pdt` | `feature_menu` | **Feature menu** (AIMBOT/COMMON/EXTENSIONS tabs) + Source2 entity schema + Lua search | 1 SVG, 1 PNG |
| `.kb50`…`.kb54` | `menu_input` | **Menu keyboard/input** module (`menu_input.dll`, `MenuKeyboardFeed`/`MenuInputStats`) | — |
| `.helpTxt` | `feature_help_code` | Feature labels/help (`ANTI AIM`/`ragebot`/`force_shot`/`Expired`) | — |
| `.helpDat` | `lua_lineup_library` | **Lua source**: built-in `lineup` library injected into every Lua state | `.lua` (src/lua_scripts) |
| `.relTxt` / `.relDat` | `release` | `NLRelease` module | — |
| `.cfx` | `embedded_pe_cfx` | **Embedded PE/DLL** (uses `C:\neverwin\scripts\`, VirtualAlloc self-map) | 3 DLL |
| `.refmenu` | `embedded_pe_refmenu` | **Embedded module bundle**: ~25 DLLs + 74 SVG + textures | 25 DLL, 74 SVG, 1 JPG |

Note: `spu` = **Spurdo** (the free-build ad), `kb` = **keyboard/menu input**, `rt5`/`refmenu` carry the
menu/renderer, and `nlprof`/`nlrt`/`nlart` are the NeverLose profile/runtime/art group.


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
