#pragma once
// core.hpp - top-level orchestrator for the reconstructed neverwin-v2 architecture.
#include <windows.h>
#include <memory>
#include "subsystems.hpp"
#include "modules.hpp"

namespace nw {

// Core wires together the subsystems observed in test.dll:
//   - Renderer    : own D3D11 device + Dear ImGui overlay (imports d3d11, D3DCompiler_47)
//   - InputManager: raw input + IME (imports user32 RawInput, imm32)
//   - NetClient   : WinHTTP auth / update / Lua script fetch (imports winhttp)
//   - LuaEngine   : scripting VM; exposes CRT via the DLL's 177 re-exported CRT symbols
//   - ModuleManager: the section-backed feature modules (spu, rt5, kb5, help, rel, nl, uifix)
class Core {
public:
    static Core& Instance();

    void Start(HMODULE self);   // bootstrap (called from DllMain worker)
    void Stop();                // teardown (DLL_PROCESS_DETACH)
    void Tick();                // per-frame update (driven by Renderer present hook)

    // Reconstructed implementation of the single business export (ordinal 178).
    // Re-applies the active user profile/config fetched from neverlose.cc.
    int UpdateProfile(void* ctx);

    Renderer&      GetRenderer() { return *renderer_; }
    InputManager&  GetInput()    { return *input_; }
    NetClient&     GetNet()      { return *net_; }
    LuaEngine&     GetLua()      { return *lua_; }
    ModuleManager& GetModules()  { return *modules_; }

private:
    Core() = default;
    bool ValidateProfileBlob(const void* ctx) const;   // 'NLMKT02' magic + two hex license keys
    void RunWorker();                                   // main loop (orig FUN_181c64680)
    static DWORD WINAPI WorkerThunk(LPVOID self);

    HMODULE self_ = nullptr;
    bool running_ = false;
    HANDLE worker_ = nullptr;
    const char* status_ = nullptr;
    std::unique_ptr<Renderer>      renderer_;
    std::unique_ptr<InputManager>  input_;
    std::unique_ptr<NetClient>     net_;
    std::unique_ptr<LuaEngine>     lua_;
    std::unique_ptr<ModuleManager> modules_;
};

} // namespace nw
