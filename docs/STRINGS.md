# Notable strings & endpoints / 关键字符串与端点

> 中文：关键字符串、网络端点与关键字频次。
> English: notable strings, network endpoints, and keyword frequencies.

Full dumps: `_recon/strings.txt` (all printable >=5), `_recon/urls.txt`.

## Network endpoints

| URL | Purpose |
|---|---|
| `https://lua.neverlose.cc` | Lua script API / marketplace (scripts fetched at runtime) |
| `https://neverlose.cc/tickets/` | Support / account |
| `https://discord.gg/e6KZkNkkSd` | Community invite |
| `https://spurdoverse.app/?utm_source=freenl&utm_medium=banner&utm_campaign=vaclive_nov26` | In-menu promo banner (identifies this as the **free** NL build, Nov-2026 VAC-live campaign) |
| `https://github.com/ocornut/imgui/blob/master/docs/FAQ.md#qa-usage` | Dear ImGui (bundled UI library) |

## Keyword frequency (whole-image scan)

| Keyword | Count | Meaning |
|---|---:|---|
| `panorama` | 79 | CS2 Panorama UI interaction |
| `lua_` | 73 | Lua C API usage (scripting engine) |
| `neverlose` / `NeverLose` | 45 / 1 | product brand |
| `steam` | 9 | Steam integration / paths |
| `ImGui` | 8 | Dear ImGui menu |
| `client.dll` | 7 | CS2 client module (resolved at runtime) |
| `tier0` | 7 | Source 2 tier0 (platform) |
| `localize` | 4 | Source 2 localization |
| `vac` / `VAC` | 4 / 1 | anti-cheat references |
| `Present` | 3 | hooked swapchain Present |
| `schemasystem` | 3 | Source 2 schema system (netvars/fields) |
| `engine2.dll` | 2 | CS2 engine module |
| `D3D11` | 2 | Direct3D 11 renderer |
| `LuaJIT` | 1 | (string present; engine references) |

## Interpretation

The combination (Panorama + schemasystem + tier0 + client.dll/engine2.dll, resolved dynamically)
confirms a **Source 2 (CS2) internal module**. Rendering is a self-owned **D3D11 + Dear ImGui**
overlay (hooked `Present`). Scripting is **Lua**, with scripts delivered from `lua.neverlose.cc`
(no `luac` bytecode is embedded in the image — the `\x1bLua` magic scan returned 0 hits). Networking
is **WinHTTP** for auth/update/script delivery.


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
