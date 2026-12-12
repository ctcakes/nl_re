// core.cpp - reconstructed orchestrator + the NLUpdateProfile export.
#include "core.hpp"
#include "../include/neverwin/neverwin.h"
#include "payloads/payload_registry.hpp"
#include <atomic>
#include <cstring>

namespace nw {

static void Log(const char* msg) { OutputDebugStringA(msg); }

Core& Core::Instance() { static Core c; return c; }

void Core::Start(HMODULE self)
{
    if (running_) return;
    self_ = self;

    // Construction order mirrors the observed init sequence.
    net_      = std::make_unique<NetClient>();     // winhttp: auth + entitlement check first
    renderer_ = std::make_unique<Renderer>();      // d3d11 device + ImGui + present/wndproc hook
    input_    = std::make_unique<InputManager>();  // raw input + imm32
    lua_      = std::make_unique<LuaEngine>();      // scripting VM
    modules_  = std::make_unique<ModuleManager>(); // section-backed feature modules

    net_->Authenticate();           // POST hwid -> neverlose.cc, receive session
    net_->FetchLuaIndex();          // GET lua.neverlose.cc script index
    renderer_->Initialize();
    input_->Initialize();
    lua_->Initialize(*this);
    modules_->LoadAll(*this);       // registers spu/rt5/kb5/help/rel/nl/uifix

    running_ = true;
    auto nwPayloads = PayloadCount(); (void)nwPayloads;  // link embedded section payloads
    Log("[neverwin] core started\n");
}

void Core::Stop()
{
    if (!running_) return;
    running_ = false;
    if (modules_)  modules_->UnloadAll();
    if (renderer_) renderer_->Shutdown();
    if (input_)    input_->Shutdown();
    if (net_)      net_->Shutdown();
    Log("[neverwin] core stopped\n");
}

void Core::Tick()
{
    if (!running_) return;
    input_->Poll();
    modules_->Tick(*this);
    renderer_->RenderMenu();   // ImGui menu (data from .refmenu / .cfx)
}

// Reconstructed from docs/decompiled/NLUpdateProfile.c (orig RVA 0x1C69130, ordinal 178).
// The loader hands a profile/license context. Observed layout (offsets into ctx):
//   +0x0c   u32 flags  (bit 0x100 gates the one-time bootstrap)
//   +0x8120 u64 magic  == 'NLMKT02' (0x3230544B4D4C4E)
//   +0x8128 64 hex chars -> license key A
//   +0x8169 64 hex chars -> license key B
//   +0x81aa up to 15 digits -> numeric id/expiry
// First valid call validates the blob, then spawns the worker thread (the original
// dynamically resolves kernel32!CreateThread and runs FUN_181c64680).
bool Core::ValidateProfileBlob(const void* ctx) const
{
    const auto* p = static_cast<const unsigned char*>(ctx);
    unsigned long long magic;
    std::memcpy(&magic, p + 0x8120, sizeof(magic));
    if (magic != 0x3230544B4D4C4EULL) return false;         // 'NLMKT02'
    auto isHex = [](unsigned char c) { return (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f'); };
    for (int i = 0; i < 0x40; ++i)
        if (!isHex(p[0x8128 + i]) || !isHex(p[0x8169 + i])) return false;
    return true;
}

DWORD WINAPI Core::WorkerThunk(LPVOID self)
{
    static_cast<Core*>(self)->RunWorker();
    return 0;
}

void Core::RunWorker()
{
    // orig FUN_181c64680: install render/present hook, authenticate, then per-frame tick.
    while (running_) { Tick(); Sleep(1); }
}

int Core::UpdateProfile(void* ctx)
{
    if (!ctx) return 0xD;                                    // 0xD = bad format
    static std::atomic<bool> boot{ false };                 // orig atomic DAT_181c74820
    bool expected = false;
    if (!boot.compare_exchange_strong(expected, true)) return 0;  // already bootstrapped
    if (!ValidateProfileBlob(ctx)) { boot = false; return 0xD; }
    worker_ = CreateThread(nullptr, 0, &Core::WorkerThunk, this, 0, nullptr);
    if (!worker_) { boot = false; return 8; }               // 8 = thread/event creation failed
    status_ = "Connecting website library...";
    Log("[neverwin] profile validated; worker started\n");
    return 0;
}

} // namespace nw

// ---- exported symbol (ordinal 178 in the original) ----
extern "C" __declspec(dllexport) int NLUpdateProfile(void* ctx)
{
    return nw::Core::Instance().UpdateProfile(ctx);
}
