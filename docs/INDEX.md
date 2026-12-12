# NL_re — reconstruction index / 还原总索引

> 逆向还原由 **Claude Fable 5.1 Max** 完成。 · Reverse-engineered by **Claude Fable 5.1 Max**.

中文：`test.dll`（**neverwin-v2**，免费版 NeverLose CS2 内部作弊）的逆向与结构重建，仅分析/保存用途。
English: reverse-engineering + structural reconstruction of `test.dll` (**neverwin-v2**, a free
NeverLose CS2 internal). Analysis / preservation only.

## 构建 / Build
- `CMakeLists.txt` — Track A `faithful_rebuild`（字节一致 DLL）+ Track B `neverwin_scaffold`（注释骨架，导出 `NLUpdateProfile`）。也可用 `tools/build_scaffold.bat`。
- 已验证 / Verified: scaffold 编译通过（MSVC VS18 + CMake）；rebuild sha256 == original。

## 源码 / Source (`src/`)
- `dllmain.cpp`, `core.*`, `subsystems.*`, `modules.*` — 还原架构 / reconstructed architecture.
- `payloads/` — 34/37 节的 C++ 字节 TU + `payload_registry.*`（含还原名 / with restored names）。
- `lua_scripts/` — 可读 Lua / recovered readable Lua (`lineup_library.lua`, …).
- `neverwin.def` / `neverwin_full_exports.def` — 导出表 / export tables.

## 文档 / Docs (`docs/`)
| File | 中文 | English |
|---|---|---|
| `PROCESS.md` | 完整还原过程 | full reconstruction process |
| `ARCHITECTURE.md` | 子系统与数据流 | subsystems & data flow |
| `SECTIONS.md` / `MODULES.md` | 37 节 + 模块 | sections + module grouping |
| `EXPORTS.md` / `IMPORTS.md` | 导出/导入 | exports / imports |
| `PAYLOADS.md` / `PAYLOAD_NAMES.md` | payload 分类/命名 | payload buckets / restored names |
| `EMBEDDED_DLLS.md` | 28 内嵌 DLL | the 28 embedded DLLs |
| `RESOURCES.md` | 解包资源 | unpacked resources |
| `FORMATS.md` | 自定义魔数 | custom magics |
| `STRINGS.md` | 端点/关键字 | endpoints / keywords |
| `TOOLCHAIN.md` | 编译器指纹 | MSVC fingerprint |
| `FUNCTIONS.md` | 函数索引 | function index (10,922) |
| `COVERAGE.md` | 字节覆盖 | byte coverage |
| `decompiled/` | 关键函数反编译 | Ghidra C of key functions + analyses |
| `disasm/` | 模块反汇编 | x64 disassembly of module code |

## 工作区 / Workspace
- `payloads/` · `resources/{raw,unpacked,fonts}/` · `tools/` · `_recon/`（JSON）。


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
