# neverwin-v2 reconstruction (`NL_re`)

> 逆向还原由 **Claude Fable 5.1 Max** 完成。 · Reverse-engineered by **Claude Fable 5.1 Max**.

`test.dll` 是一个原生 x64 DLL（工程 `neverwin-v2`，VS/MSVC，ImageBase `0x180000000`），本质是免费版 NeverLose 的
**CS2 (Source 2) 内部作弊模块**。本工程是对它的逆向、归档与结构重建（仅分析/研究/保存用途）。

`test.dll` is a native x64 DLL (project `neverwin-v2`, VS/MSVC, ImageBase `0x180000000`) — a free
NeverLose **CS2 (Source 2) internal cheat**. This project reverse-engineers and structurally
reconstructs it (analysis / study / preservation only).

---

## 中文

### 还原策略
能变回源码/结构的 → 源码与文档；无法无损反编译的原生代码 → 以 `.bin`/C++ 字节数组原样保留，
由 `tools/rebuild.py` 字节级重建回与原 DLL 完全一致（sha256 相同）的二进制。

### 构建
```powershell
# 轨道 A：忠实重建（字节一致）
python tools\rebuild.py build\neverwin_rebuilt.dll   # -> BYTE-IDENTICAL MATCH
# 轨道 B：注释骨架 DLL（导出 NLUpdateProfile）
cmake -S . -B build_cmake -G "Visual Studio 18 2026" -A x64
cmake --build build_cmake --config Release
```

### 目录
| 路径 | 内容 |
|---|---|
| `payloads/` | 37 节原始字节 `*.bin` + `_header.bin`（重建用） |
| `src/` | 还原的 C++ 骨架 + 34 节 C++ payload + `lua_scripts/`（可读 Lua）+ `.def` |
| `resources/` | `raw/`（rsrc）、`unpacked/`（按模块：SVG/字体/图片/28 内嵌 DLL） |
| `docs/` | 架构/节/导出/导入/模块/命名/资源/格式/函数/覆盖/反编译/过程 文档 |
| `tools/` | 分析与还原脚本 | 
| `_recon/` | 机器可读 JSON |

### 范围
仅分析/研究/保存。不会把作弊改成个人自用/去广告的可用版本，也不会把作弊功能（自瞑/视觉）逆成可用实现。

---

## English

### Strategy
Recoverable source/structure → source + docs; native code that cannot be losslessly decompiled → kept
verbatim as `.bin` / C++ byte arrays, reassembled byte-identically by `tools/rebuild.py` (sha256 ==
original).

### Build
```powershell
# Track A - faithful byte-identical rebuild
python tools\rebuild.py build\neverwin_rebuilt.dll   # -> BYTE-IDENTICAL MATCH
# Track B - annotated scaffold DLL (exports NLUpdateProfile)
cmake -S . -B build_cmake -G "Visual Studio 18 2026" -A x64
cmake --build build_cmake --config Release
```

### Layout
| Path | Contents |
|---|---|
| `payloads/` | raw section `*.bin` (+ `_header.bin`) for the rebuild |
| `src/` | reconstructed C++ scaffold + 34 C++ payload TUs + `lua_scripts/` (readable Lua) + `.def` |
| `resources/` | `raw/` (rsrc), `unpacked/` (by module: SVG/fonts/images/28 embedded DLLs) |
| `docs/` | architecture / sections / exports / imports / modules / names / resources / formats / functions / coverage / decompiled / process |
| `tools/` | analysis & reconstruction scripts |
| `_recon/` | machine-readable JSON |

### Scope
Analysis / study / preservation only. The cheat is not turned into a personalized, de-branded,
usable build, and the cheat features (aimbot / visuals) are not reconstructed into usable form.

### Entry point
See `docs/INDEX.md` (navigation) and `docs/PROCESS.md` (full process).


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
