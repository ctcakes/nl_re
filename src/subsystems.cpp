// subsystems.cpp - structural stub implementations.
// Real behavior is in the native payloads (../payloads/*.bin). These stubs document
// the control flow and keep the scaffold DLL compilable/linkable with MSVC.
#include <windows.h>
#include "subsystems.hpp"

namespace nw {

static void Log(const char* m) { OutputDebugStringA(m); }

// ---- Renderer (d3d11 + D3DCompiler_47 + Dear ImGui) ----
void Renderer::Initialize() { Log("[render] D3D11 device + ImGui init; compile menu shaders\n"); }
void Renderer::Shutdown()   { Log("[render] shutdown\n"); }
void Renderer::RenderMenu() { /* ImGui frame built from .refmenu/.cfx resources */ }
void Renderer::OnPresent()  { /* hooked IDXGISwapChain::Present -> draw overlay */ }

// ---- InputManager (user32 raw input + imm32 IME) ----
void InputManager::Initialize() { Log("[input] register raw input + IME\n"); }
void InputManager::Shutdown()   { Log("[input] shutdown\n"); }
void InputManager::Poll()       { /* GetRawInputData -> key state -> ImGui/IME */ }

// ---- NetClient (winhttp) ----
void    NetClient::Authenticate()  { Log("[net] auth hwid -> neverlose.cc\n"); }
void    NetClient::FetchLuaIndex() { Log("[net] GET lua.neverlose.cc index\n"); }
Blob    NetClient::HttpsGet(const std::string&) { return {}; }
Profile NetClient::DownloadProfile(void*) { return Profile{}; }
void    NetClient::Shutdown()      { Log("[net] shutdown\n"); }

// ---- LuaEngine ----
void LuaEngine::Initialize(Core&)      { Log("[lua] open state; register neverlose API; bind CRT re-exports\n"); }
void LuaEngine::ReloadScripts()        { Log("[lua] reload scripts\n"); }
void LuaEngine::CallEvent(const char*) { /* dispatch script callbacks */ }

} // namespace nw
