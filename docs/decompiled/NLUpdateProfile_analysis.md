# `NLUpdateProfile` — recovered behavior

Decompiled in `NLUpdateProfile.c` (orig RVA `0x1C69130`, export ordinal 178),
signature `int NLUpdateProfile(void* ctx)`. `ctx` is a loader-supplied profile/license context.

## Reconstructed logic

1. **Flag gate** — read `ctx+0x0C` (u32), temporarily clear bit `0x100`, call an indirect init
   `*(base+0x11C2000)()`. If it returns nonzero, or bit `0x100` was clear, return that value.
   (`base` = `DAT_181c74028`, the module's resolved image base for manual-mapping; default `0x180000000`.)
2. **One-time guard** — atomically set `DAT_181c74820`; if already set, return 0.
3. **Magic** — `*(u64*)(ctx+0x8120)` must equal `0x3230544B4D4C4E` = ASCII **`NLMKT02`**; else return `0xD`.
4. **License keys** — 64 hex chars at `ctx+0x8128` → `DAT_181c746d0`; 64 hex chars at `ctx+0x8169`
   → `DAT_181c74720`. Any non-hex → `0xD`. (Two 256-bit hex keys: a signature/key pair.)
5. **Numeric field** — up to 15 decimal digits at `ctx+0x81aa` → `DAT_181c74768` (id/expiry).
6. **Scrub** — zero `0x92` bytes at `ctx+0x8128` (wipe keys from the caller buffer).
7. **Spawn worker** — dynamically resolve `kernel32!CreateEventW/CreateThread/CloseHandle`
   (indirect GetModuleHandle/GetProcAddress at `base+0x56b180` / `base+0x56b1b0`), create an event
   (`DAT_181c748a0`), start the main worker thread **`FUN_181c64680`**, close the handle.
8. **Status** — set `DAT_181c748b8 = "Connecting website library..."`; return 0.

Return codes: `0` ok · `0xD` bad format · `8` event/thread creation failed.

## Interpretation

`NLUpdateProfile` is the loader hand-off: it authenticates the user profile/license blob
(`NLMKT02` + two hex keys + numeric id), scrubs it from memory, and launches the cheat's main
thread. The reconstructed equivalent lives in `src/core.cpp` (`UpdateProfile` + `ValidateProfileBlob`
+ `WorkerThunk` + `RunWorker`).

`entry` (`entry.c`) is a standard CRT DLL entry wrapper: on `DLL_PROCESS_ATTACH` it runs the CRT/TLS
init guard (`FUN_1819df430`) then the real `DllMain` (`FUN_1804ed880`).


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
