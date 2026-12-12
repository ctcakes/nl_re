# Payload restoration (sections -> C++) / payload 还原

> 中文：37 节如何表示为 C++——34 节字节数组编入 DLL，仅 `.refmenu` 保留 `.bin`。
> English: how the 37 sections are represented in C++ — 34 as byte-array TUs compiled into the DLL;
> only `.refmenu` stays `.bin`.

How each of the 37 PE sections is represented. Generated/verified by `tools/embed_payloads.py`
(map: `_recon/payload_map.json`).

| Bucket | Count | How |
|---|---:|---|
| **Embedded as C++** | 34 | `src/payloads/pl_<name>.cpp` — verbatim `extern "C" const unsigned char[]` + size, listed in `payload_registry.{hpp,cpp}`, compiled into `neverwin_scaffold.dll` |
| **External `.bin`** | 1 | `.refmenu` (~15.7 MB) — kept in `payloads/refmenu.bin` (too large to embed comfortably), registered as `External`, reassembled byte-identically by `tools/rebuild.py` |
| **Empty** | 2 | `.luaDat`, `.kb53` — zero raw size (uninitialized data) |

Embedded byte total: **16,774,656** bytes across 34 TUs. Threshold = 6 MiB
(`THRESHOLD` in `embed_payloads.py`); the scaffold DLL is ~16.9 MB and compiles in ~12 s with MSVC 19.51.

## Code vs data (honesty note)

The task allows keeping non-trivially-decompilable native code as payloads. "Embedded as C++" here
means the **exact section bytes** are placed in a `const unsigned char[]` — it is a faithful,
compilable representation, **not** a re-authoring of the logic as C++ functions:

- **Code sections** (`.text`, `.uifix`, `.luaTxt`, `.spuTxt`, `.rt5Txt`, `.helpTxt`, `.relTxt`,
  `.kb5x`, `.nlrt`, `.cfx`) are preserved as exact x64 machine-code byte arrays. Re-expressing
  optimized x64 as behavior-identical C++ functions is not achievable, and these modules `call`
  directly into the main image (see `docs/disasm/*.asm`), so they are inseparable from `.text`.
- **Data sections** (`.rdata`, `.data`, `.nlart`, `.helpDat`, `*Rod`, `.rsrc`, `.reloc`, `.pdata`, ...)
  are exact bytes — the natural C++ form for resource/data.
- **100% behavior** is guaranteed by the Track A byte-identical rebuild (`tools/rebuild.py`).

For code-level understanding: `docs/disasm/` has real x64 disassembly of the module code sections,
and `docs/decompiled/` has Ghidra decompilation of key functions.

## Registry API (`src/payloads/payload_registry.hpp`)

```cpp
namespace nw {
  enum class PayloadKind { Embedded, External, Empty };
  struct PayloadEntry { const char* section; PayloadKind kind;
                        const unsigned char* data; unsigned long long size; const char* path; };
  const PayloadEntry* Payloads();
  std::size_t         PayloadCount();
  const PayloadEntry* FindPayload(const char* section);  // e.g. FindPayload(".refmenu")
}
```

## Regenerate

```powershell
python tools\embed_payloads.py      # regenerate src/payloads/*.cpp + registry
tools\build_scaffold.bat            # recompile (or: cmake --build build_cmake --config Release)
```


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
