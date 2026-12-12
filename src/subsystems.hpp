#pragma once
// subsystems.hpp - reconstructed subsystem interfaces.
// Each class maps to a concrete evidence set (imports + strings) from test.dll.
#include <cstdint>
#include <string>
#include <vector>

namespace nw {

using Blob = std::vector<uint8_t>;
struct Profile { Blob raw; };

// Renderer: imports d3d11!D3D11CreateDeviceAndSwapChain + D3DCompiler_47!D3DCompile.
// Creates its own device/swapchain, hooks Present + WndProc, draws a Dear ImGui menu
// (ocornut/imgui; menu resources in .refmenu ~15MB and .cfx ~1.7MB).
class Renderer {
public:
    void Initialize();     // create device, compile shaders (D3DCompile), init ImGui
    void Shutdown();
    void RenderMenu();     // build + draw ImGui frame
    void OnPresent();      // hooked IDXGISwapChain::Present
private:
    void* device_ = nullptr;
    void* swapchain_ = nullptr;
    bool  menu_open_ = false;
};

// InputManager: imports user32 (GetRawInputData, RegisterClassExA, ClipCursor,
// GetAsyncKeyState, PostMessageA ...) + imm32 (ImmGetContext/ImmSetCompositionWindow).
class InputManager {
public:
    void Initialize();
    void Shutdown();
    void Poll();           // drain raw input, update key state, feed ImGui/IME
};

// NetClient: imports winhttp (WinHttpOpen/Connect/OpenRequest/SendRequest/ReadData ...).
// Endpoints found in the binary: neverlose.cc (tickets/auth), lua.neverlose.cc (scripts).
class NetClient {
public:
    void    Authenticate();            // HWID -> session token
    void    FetchLuaIndex();           // enumerate purchased/free Lua scripts
    Blob    HttpsGet(const std::string& url);
    Profile DownloadProfile(void* ctx);
    void    Shutdown();
};

// LuaEngine: ~73 lua_* references. Hosts the user scripting API; the DLL re-exports
// the full CRT (printf/scanf/... ordinals 1-177) so compiled Lua/FFI can bind to it.
class Core;
class LuaEngine {
public:
    void Initialize(Core& core);
    void ReloadScripts();              // (re)load scripts fetched from lua.neverlose.cc
    void CallEvent(const char* name);  // paint / createmove / etc.
};

} // namespace nw
