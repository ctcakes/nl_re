# Toolchain fingerprint (Rich header) / 编译器指纹

> 中文：从 PE Rich 头推断的 MSVC 工具链指纹。
> English: the MSVC toolchain fingerprint inferred from the PE Rich header.

The PE **Rich header** records the MSVC tools that produced each linked object (`_recon/meta.json`).
Decoded entries (prodid / build / count):

| prodid | build | count | note |
|---:|---:|---:|---|
| 265 | 36256 | 215 | dominant compiler/linker — **latest MSVC** (VS2022 17.14 / VS18 era) |
| 261 | 33145 | 194 | C++ compiler objects, VS2022 17.6-era |
| 261 | 35721 | 99 | C++ compiler objects, VS2022 17.11-era |
| 260 | 33145 | 85 | VS2022 17.6-era |
| 260 | 36260 | 61 | latest |
| 259 | 33145 | 35 | VS2022 17.6-era |
| 257 | 33145 | 23 | C compiler, VS2022 17.6-era |
| 260 | 35721 | 16 | VS2022 17.11-era |
| 259 | 35721 | 12 | VS2022 17.11-era |
| 147 | 30729 | 2 | **VS2008 (9.0) static-lib remnant** |
| 256/255/258 | 36256 | 1 each | latest utils |
| 1 | 0 | 285 | linker-generated / import thunks |
| 0 | 0 | 1 | Rich padding |

## Summary

- Linked with **recent MSVC** (linker build `36256` → VS2022 17.14 / VS18 era), consistent with the
  PDB path `E:\Projects\neverwin-v2\bin\x64\Release\neverwin.pdb` and the detected VS18 install.
- Objects come from **several MSVC versions** (`33145`, `35721`, `36256`) — typical of a project that
  links static libraries built at different times — plus a small **VS2008 (`30729`)** static-lib remnant.
- 285 linker/import records match the single `NLUpdateProfile` + 177 re-exported CRT + the OS imports.

> This fingerprint is why the reconstruction targets MSVC v143 (VS2022/VS18) — see `CMakeLists.txt`.


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
