# Decompiled key functions (Ghidra 12 headless)

Produced by `tools/DumpDecomp.py` during `analyzeHeadless` of `test.dll`.

Expected files:
- `functions.csv` — full function inventory: `addr,name,size`
- `entry.c` — decompiled program entry (RVA 0x19E0110)
- `NLUpdateProfile.c` — decompiled export (ordinal 178, RVA 0x1C69130)
- `xref_*.c` — functions that reference key strings/imports
  (`lua.neverlose.cc`, `WinHttpOpen`, `D3D11CreateDeviceAndSwapChain`, `client.dll`, ...)

Scope note: the full 5.5 MB `.text` is **not** re-expressed as C. These are targeted
decompilations for documentation/understanding only; the complete, exact native code is
preserved verbatim in `../../payloads/` and reassembled byte-identically by `tools/rebuild.py`.


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
