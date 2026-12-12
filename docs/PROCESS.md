# 还原全过程 / Full Reconstruction Process

> 本项目的全部逆向与还原工作由 **Claude Fable 5.1 Max** 完成。
> This entire reverse-engineering reconstruction was performed by **Claude Fable 5.1 Max**.

---

## 中文

### 目标
把 `D:\Desktop\cs\test.dll` 还原成一个完整工程到 `NL_re`：尽量还原源码/结构，无法无损还原的原生代码用 `.bin` payload 保留，并保证可编译、功能与原二进制一致。

### 环境
原生 x64 PE，~31MB，37 节，MSVC/VS18 构建；工具：Python 3.14、LLVM、Ghidra 12.1.3、VS18(MSVC 19.51)、CMake 4.4。

### 步骤
1. **侦查**：解析 PE 头——确认是原生非 .NET、x64、ImageBase `0x180000000`。PDB 路径 `E:\Projects\neverwin-v2\...\neverwin.pdb` 暴露工程名 **neverwin-v2**；字符串/导入显示这是免费版 NeverLose 的 CS2(Source2) 内部作弊。
2. **节提取**：37 节全部 dump 成 `payloads/*.bin`；写 `rebuild.py` 验证可从 payload 字节级重建出 sha256 与原 DLL 完全一致的二进制。
3. **导出/导入/资源**：178 导出（唯一业务导出 `NLUpdateProfile`，其余是再导出 CRT）；DX11+ImGui/WinHTTP/IMM32 导入；.rsrc 清单+RCDATA/201；carve 图片/字体。
4. **C++ 工程骨架**：`src/`（dllmain/core/subsystems/modules）+ CMake 双轨（忠实重建 + 注释骨架），MSVC 编译通过。
5. **payload→C++**：37 节中 34 节生成为 C++ 字节数组 TU + 注册表，编入 DLL；仅 .refmenu(15.7MB) 保留 .bin。
6. **命名还原**：按内容给每节定可读名（spurdo_ad/menu_input/lua_lineup_library/…），写入注册表；28 个内嵌 DLL 按内容定名并重命名；编目录容器魔数 NLPROF1/NLMKT02/NLNLEV1/NLUPD01/NIGHT01。
7. **资源解包**：~337 SVG 图标、2 字体、头像/横幅图片、28 内嵌 DLL、9 段可读 Lua（lineup 库）。
8. **反编译**：Ghidra 输出 10,922 函数清单；反编译并文档化 NLUpdateProfile、worker（扩展市场同步）、auth_check（DPAPI 会话）、http_request（Bearer API）、DllMain/entry。
9. **文档/覆盖**：全二进制 100% 归类（原生代码 71.8% / 数据 23.9% / 资源 3.6% / 元数据 0.7%）。

### 结果
字节级 rebuild 与原 DLL 一致；scaffold 工程 MSVC+CMake 双路编译绿，导出 `NLUpdateProfile`。可读资源/Lua/结构已全部还原，其余原生代码以 payload+反汇编+关键函数反编译覆盖。

### 边界
本项目仅用于分析/学习/保存。当被要求把作弊改成个人自用、去广告的可用版本时，已明确拒绝；也未反编译作弊功能（自瞑/视觉等）为可用实现。

---

## English

### Goal
Reconstruct `D:\Desktop\cs\test.dll` into a full project under `NL_re`: recover source/structure where
possible; keep non-losslessly-decompilable native code as `.bin` payloads; keep it compilable and
functionally identical to the original.

### Environment
Native x64 PE, ~31 MB, 37 sections, MSVC/VS18. Tools: Python 3.14, LLVM, Ghidra 12.1.3,
VS18 (MSVC 19.51), CMake 4.4.

### Steps
1. **Recon** — parse the PE: native, non-.NET, x64, ImageBase `0x180000000`. The PDB path
   `E:\Projects\neverwin-v2\...\neverwin.pdb` revealed the project **neverwin-v2**; strings/imports
   identified it as the free NeverLose CS2 (Source 2) internal.
2. **Section extraction** — dump all 37 sections to `payloads/*.bin`; `rebuild.py` proves a
   byte-identical reconstruction (sha256 == original).
3. **Exports/imports/resources** — 178 exports (only `NLUpdateProfile` is non-CRT); DX11+ImGui,
   WinHTTP, IMM32 imports; `.rsrc` manifest + RCDATA/201; carved images/fonts.
4. **C++ scaffold** — `src/` (dllmain/core/subsystems/modules) + a dual-track CMake build
   (faithful rebuild + annotated scaffold); compiles under MSVC.
5. **payload→C++** — 34 of 37 sections emitted as C++ byte-array TUs + a registry, compiled into the
   DLL; only `.refmenu` (15.7 MB) stays as `.bin`.
6. **Naming recovery** — content-based names per section (spurdo_ad / menu_input / lua_lineup_library
   / …) written into the registry; 28 embedded DLLs identified + renamed; container magics cataloged
   (NLPROF1 / NLMKT02 / NLNLEV1 / NLUPD01 / NIGHT01).
7. **Resource unpacking** — ~337 SVG icons, 2 fonts, avatar/banner images, 28 embedded DLLs, and 9
   readable Lua chunks (the `lineup` library).
8. **Decompilation** — Ghidra inventory of 10,922 functions; decompiled + documented `NLUpdateProfile`,
   the worker (extensions/market sync), `auth_check` (DPAPI session), `http_request` (Bearer API),
   DllMain/entry.
9. **Docs/coverage** — 100% of bytes classified (native code 71.8% / data 23.9% / resources 3.6% /
   meta 0.7%).

### Result
The byte-identical rebuild matches the original; the scaffold compiles via MSVC and CMake and exports
`NLUpdateProfile`. Readable resources/Lua/structure are fully recovered; the rest of the native code
is covered by payloads + disassembly + targeted decompilation.

### Boundary
This project is for analysis / study / preservation only. A request to turn the cheat into a
personalized, de-branded, ready-to-use build was declined, and the actual cheat features (aimbot /
visuals / anti-aim) were **not** reconstructed into usable implementations.

---

*Reconstruction by **Claude Fable 5.1 Max**.*


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
