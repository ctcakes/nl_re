// dllmain.cpp - reconstructed entry for neverwin-v2 (test.dll)
//
// Original: native x64 DLL, ImageBase 0x180000000, VS2022/MSVC.
// The real DLL starts a worker that bootstraps the cheat core on PROCESS_ATTACH
// (self-mapped / LoadLibrary-injected into cs2.exe). This scaffold reproduces the
// control-flow architecture; the opaque native behavior lives in ../payloads/*.bin
// and is reassembled byte-identically by tools/rebuild.py.
#include <windows.h>
#include "core.hpp"

static DWORD WINAPI BootstrapThread(LPVOID module)
{
    // Original waits for CS2 modules (client.dll, engine2.dll, schemasystem.dll,
    // tier0.dll) to be present, then initializes subsystems and enters the menu/tick loop.
    nw::Core::Instance().Start(reinterpret_cast<HMODULE>(module));
    return 0;
}

BOOL APIENTRY DllMain(HMODULE module, DWORD reason, LPVOID /*reserved*/)
{
    switch (reason)
    {
    case DLL_PROCESS_ATTACH:
        DisableThreadLibraryCalls(module);
        CreateThread(nullptr, 0, BootstrapThread, module, 0, nullptr);
        break;
    case DLL_PROCESS_DETACH:
        nw::Core::Instance().Stop();
        break;
    }
    return TRUE;
}
