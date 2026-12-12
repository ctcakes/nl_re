# Embedded DLLs (inside `.cfx` / `.refmenu`) / 内嵌 DLL

> 中文：`.cfx`/`.refmenu` 内嵌的 28 个（被削掉导出/PDB 的）DLL，按内容定名。
> English: the 28 stripped DLLs embedded in `.cfx`/`.refmenu`, identified by content.

`.cfx` (`embedded_pe_cfx`, 3) and `.refmenu` (`embedded_pe_refmenu`, 25) carry **stripped 64-bit DLLs**
(no export name, no PDB). Identified by content strings (`_recon/embedded_dlls.json`).

| File (offset) | Size | Inferred identity | Evidence |
|---|---:|---|---|
| refmenu/716000 | 79K | **marketplace_profile** | magic `NLMKT02` (the blob `NLUpdateProfile` validates); `SDL3`/`bcrypt`/`crypt32` |
| refmenu/000000 | 76K | **extensions_nle_loader** | imports `extensions-nle.payload.dll`, `bcrypt`; magic `NLNLEV1` |
| refmenu/1CA000 | 22K | **cs2_schema_player_weapon** | imports `client.dll`; `C_BasePlayerPawn`, `m_hActiveWeapon`, `m_iHealth`, `m_iClip1`, `C_BasePlayerWeapon` |
| refmenu/14C000,20F000,38E000,40F000 | 57-59K | **source2_material_schema** (x4) | `m_InputDependencies`, `m_RelativeFilename`, `m_SearchPath`, `m_bOptional`, `IsGamma` |
| refmenu/5FB000,63C000,541000 | 19-37K | **extensions_installer** | `EXTENSIONS`, `sidebar_extensions_native_puzzle_aligned`, `ShellExecuteW`/`CopyFileW`/`DeleteFileW`, `SDL3` |
| refmenu/5BC000 | 27K | **extensions_ui** | `EXTENSIONS` / `Extensions` |
| refmenu/6D0000 | 53K | **module_night01** | magic `NIGHT01`; `bcrypt`/`shell32` |
| refmenu/ (12 more), cfx/ (3) | 4-20K | anonymous module stubs | only function prologues, no identifying strings |

## Notes

- **marketplace_profile** (`NLMKT02`) matches the magic checked by `NLUpdateProfile` (see
  `docs/decompiled/NLUpdateProfile_analysis.md`) — so the profile/license + marketplace flow is this
  embedded module.
- The **Source2 schema** DLLs (`cs2_schema_player_weapon`, `source2_material_schema`) carry CS2
  field/offset definitions the cheat uses to read game state (`client.dll` netvars, material params).
- The **extensions** DLLs implement the menu's `EXTENSIONS` tab: install/copy/delete extension files,
  `LoadLibraryW`, `ShellExecuteW`, bundling `SDL3.dll`.
- All are 64-bit, stripped; the large `.refmenu` also holds 74 SVG + a texture/JPEG (see
  `resources/unpacked/embedded_pe_refmenu/`).


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
