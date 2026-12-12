# Networking & auth architecture (infrastructure)

Full entitlement chain recovered from the decompiles. This is the **licensing/session** plumbing,
not the cheat features.

## Session-file auth — `auth_check` (`FUN_181c62910`)

Reads the local session written by the neverlose.cc **website launcher**:
1. Resolves, via the module's own GetModuleHandle/GetProcAddress (`base+0x56b180` / `+0x56b1b0`):
   `LoadLibraryW`, `crypt32!CryptUnprotectData`, `GetEnvironmentVariableW`,
   `CreateFileW`/`ReadFile`/`GetFileSize`/`CloseHandle`, `LocalFree`.
2. Path = `%LOCALAPPDATA%\Nightless\Website library session…`.
3. `CreateFileW` → `GetFileSize` → `ReadFile` → **`CryptUnprotectData`** (DPAPI) to decrypt.
4. Validate the plaintext: magic **`NLWAUT1`** (length `0x8A` = 138) + two 64-char hex keys.
5. On success: key A → token `DAT_181c746d0`, key B → device `DAT_181c74720`, and
   date/build `DAT_181c74768` = `"20261129"` + `"01"`.

## HTTPS API client — `http_request` (`FUN_181c63b40`)

1. `WinHttpConnect` to **`neverlose.cc:443`** (`WINHTTP_FLAG_SECURE`), User-Agent *"Nightless Market 2"*,
   8s timeouts. (The WinHTTP function pointers live in the `param_1` table built by `session_init`.)
2. Request headers:
   - `Authorization: Bearer <token>`  (`DAT_181c746d0`)
   - `X-Nightless-Device: <device>`   (`DAT_181c74720`)
   - `X-Nightless-Build: <date>`       (`DAT_181c74768`)
   - `If-None-Match: <etag>`           (`DAT_181c74780`, when present)
3. `WinHttpSendRequest` → `ReceiveResponse` → `QueryHeaders`(status). On **200**: `ReadData` (≤ 32 MB),
   parse the wire body (`FUN_1820283f0`), store the response ETag. Returns the HTTP status.

## Worker loop (`worker_analysis.md`)

Polls `GET /api/extensions?format=wire`; **401/403** → session expired (keys cleared), **304** → unchanged,
**200** → extensions list stored.

## Chain

```
web login (neverlose.cc) -> website launcher writes DPAPI session file (NLWAUT1 + keys)
   -> auth_check decrypts + loads token/device
   -> http_request: Bearer API to neverlose.cc:443 (X-Nightless-* headers)
   -> worker: /api/extensions sync (subscription gated)
```

`session_init` (`FUN_181c65bc0`) builds the WinHTTP function-pointer table (WinHttpOpen + resolved
`WinHttp*` entries); `alloc`/`free` (`FUN_181c61a10`/`FUN_181c61b00`) are the module's heap wrappers.


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
