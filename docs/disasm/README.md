# Disassembly of module code sections

`llvm-objdump -d --section=<name> test.dll` for the small executable module sections
(`.uifix`, `.luaTxt`, `.spuTxt`, `.rt5Txt`, `.kb50`, `.kb52`, `.helpTxt`, `.relTxt`).
These are the exact x64 instructions of each module's code (the verbatim bytes also live in
`payloads/*.bin` and `src/payloads/pl_*.cpp`).

The full `.text` (5.4 MB) is intentionally not disassembled here; targeted Ghidra decompilation
of key functions is under `../decompiled/`.


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
