# Lifecycle decompiles

## worker `FUN_181c64680` — backend sync loop

Started by `NLUpdateProfile` via `CreateThread`. The networking / entitlement loop
(`worker_FUN_181c64680.c`).

1. `FUN_181c65bc0` — open the HTTP/market session (context on stack). Fail → status
   *"Market connection unavailable"*, return.
2. Resolve `kernel32!WaitForSingleObject` dynamically (`base+0x56b180` GetModuleHandle,
   `+0x56b1b0` GetProcAddress — the module's own import resolver).
3. Loop forever:
   - **Auth gate**: while not authenticated (`DAT_181c746d0==0` and `FUN_181c62910()` fails) →
     status *"Open the website launcher to authenticate"*, wait on event `DAT_181c748a0`.
   - **Market action**: if a pending action (`DAT_181c74824` 1→2): build a body from the item name
     (`DAT_181c71da0`) + field (`DAT_181c74830`) + `enabled=0/1` or `action=remove`; **POST** via
     `FUN_181c63b40`. Non-200 → *"Market selection could not be saved"* / *"… item could not be deleted"*.
   - **Sync**: **GET `/api/extensions?format=wire`** via `FUN_181c63b40`.
     - 401/403 (`0x191`/`0x193`) → session expired → clears the license keys, status
       *"Website session expired or subscription…"*.
     - not 304 (`0x130`) → *"Market unavailable, check the website"*.
     - success → store the extensions list (`DAT_181c746c8`), status *"Website library connected"*.
   - Wait on the event; repeat.

Helpers: `FUN_181c63b40` = WinHTTP request, `FUN_181c65bc0` = session init, `FUN_181c62910` = auth check.
This is the **subscription/entitlement + extensions-marketplace** sync; feature logic lives elsewhere
(`feature_menu`, Lua).

## `FUN_1804ed880` (real DllMain)

Thin wrapper: on `DLL_PROCESS_ATTACH` runs CRT init `FUN_1804edc50`, then the DllMain body
`FUN_1804ed740`. `entry` → `FUN_1819df430` (CRT/TLS guard) → `FUN_1804ed880`.


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
