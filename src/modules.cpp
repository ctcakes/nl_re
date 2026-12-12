// modules.cpp - reconstructed module catalog + generic payload-backed module.
#include <windows.h>
#include <memory>
#include "modules.hpp"
#include "core.hpp"

namespace nw {

static void Log(const char* m) { OutputDebugStringA(m); }

// The module map recovered from the section layout of test.dll.
const std::vector<ModuleDesc>& ModuleManager::Catalog()
{
    static const std::vector<ModuleDesc> catalog = {
        { "nl",    { ".nlart", ".nlrt", ".nlprof" },
                   { "payloads/nlart.bin", "payloads/nlrt.bin", "payloads/nlprof.bin" },
                   "NeverLose runtime: art/icons, runtime, profiling" },
        { "uifix", { ".uifix", ".fixdata" },
                   { "payloads/uifix.bin", "payloads/fixdata.bin" },
                   "UI fix / runtime patch module" },
        { "lua",   { ".luaTxt", ".luaRod", ".luaDbg", ".luaDat", ".luaPdt" },
                   { "payloads/luaTxt.bin", "payloads/luaRod.bin", "payloads/luaDat.bin" },
                   "Lua scripting engine (code+rodata+protodata)" },
        { "spu",   { ".spuTxt", ".spuRod", ".spuDbg", ".spuPdt" },
                   { "payloads/spuTxt.bin", "payloads/spuRod.bin" },
                   "feature module 'spu'" },
        { "rt5",   { ".rt5Txt", ".rt5Rod", ".rt5Dbg", ".rt5Dat", ".rt5Pdt" },
                   { "payloads/rt5Txt.bin", "payloads/rt5Rod.bin", "payloads/rt5Dat.bin" },
                   "feature module 'rt5'" },
        { "kb5",   { ".kb50", ".kb51", ".kb52", ".kb53", ".kb54" },
                   { "payloads/kb50.bin", "payloads/kb51.bin", "payloads/kb52.bin", "payloads/kb54.bin" },
                   "module 'kb5x' (5 variant blocks)" },
        { "help",  { ".helpTxt", ".helpDat" },
                   { "payloads/helpTxt.bin", "payloads/helpDat.bin" },
                   "help / encyclopedia module" },
        { "rel",   { ".relTxt", ".relDat" },
                   { "payloads/relTxt.bin", "payloads/relDat.bin" },
                   "module 'rel'" },
    };
    return catalog;
}

// Generic module that owns a set of reconstructed payloads.
class PayloadModule : public IModule {
public:
    explicit PayloadModule(const ModuleDesc& d) : desc_(d) {}
    const char* Name() const override { return desc_.name; }
    void OnLoad(Core&) override {
        // Original maps/relocates the module's sections; here we note the payloads.
        Log((std::string("[mod] load ") + desc_.name + " (" + desc_.role + ")\n").c_str());
    }
    void OnUnload() override {}
    void OnTick(Core&) override {}
    void OnProfile(const Profile&) override {}
private:
    const ModuleDesc& desc_;
};

void ModuleManager::LoadAll(Core& core)
{
    for (const auto& d : Catalog()) {
        modules_.push_back(std::make_unique<PayloadModule>(d));
        modules_.back()->OnLoad(core);
    }
}
void ModuleManager::UnloadAll() { for (auto& m : modules_) m->OnUnload(); modules_.clear(); }
void ModuleManager::Tick(Core& core) { for (auto& m : modules_) m->OnTick(core); }
void ModuleManager::ApplyProfile(const Profile& p) { for (auto& m : modules_) m->OnProfile(p); }

} // namespace nw
