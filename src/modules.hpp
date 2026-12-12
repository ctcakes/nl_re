#pragma once
// modules.hpp - the section-backed feature modules of neverwin-v2.
//
// In test.dll each logical module is linked into its own named PE sections so it can
// be updated / integrity-checked independently. The reconstructed project keeps each
// module's raw bytes as a payload (../payloads/<sec>.bin) and models the load/tick/
// apply-profile lifecycle here.
#include <string>
#include <vector>
#include <memory>
#include "subsystems.hpp"

namespace nw {

class Core;

struct ModuleDesc {
    const char*              name;        // logical module name
    std::vector<const char*> sections;    // original PE sections it owns
    std::vector<const char*> payloads;    // reconstructed .bin payload paths
    const char*              role;        // inferred responsibility
};

// IModule: lifecycle every feature module implements.
class IModule {
public:
    virtual ~IModule() = default;
    virtual const char* Name() const = 0;
    virtual void OnLoad(Core&) {}
    virtual void OnUnload() {}
    virtual void OnTick(Core&) {}
    virtual void OnProfile(const Profile&) {}
};

class ModuleManager {
public:
    void LoadAll(Core& core);          // instantiate + OnLoad every ModuleDesc
    void UnloadAll();
    void Tick(Core& core);
    void ApplyProfile(const Profile& p);

    static const std::vector<ModuleDesc>& Catalog();   // the reconstructed module map
private:
    std::vector<std::unique_ptr<IModule>> modules_;
};

} // namespace nw
