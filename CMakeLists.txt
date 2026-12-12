cmake_minimum_required(VERSION 3.20)
project(neverwin_re LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# =============================================================================
# Track A - faithful reconstruction (the ".bin payload" path).
# Reassembles a BYTE-IDENTICAL neverwin.dll from payloads/ + rebuild_manifest.json.
# This preserves 100% of the original functionality (native code that cannot be
# losslessly decompiled to C++ is kept verbatim as section payloads).
# =============================================================================
find_program(PYTHON_EXE NAMES python python3 py)
add_custom_target(faithful_rebuild ALL
    COMMAND ${PYTHON_EXE} "${CMAKE_SOURCE_DIR}/tools/rebuild.py" "${CMAKE_BINARY_DIR}/neverwin_rebuilt.dll"
    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
    COMMENT "[A] Reassembling byte-identical neverwin.dll from payloads/")

# =============================================================================
# Track B - annotated architecture scaffold.
# A compilable DLL that mirrors the subsystem/module architecture of the original
# and exports NLUpdateProfile. Behavior bodies are documented stubs; the real
# bytes live in payloads/ (Track A).
# =============================================================================
file(GLOB NW_PAYLOAD_SRC CONFIGURE_DEPENDS src/payloads/*.cpp)
add_library(neverwin_scaffold SHARED
    src/dllmain.cpp
    src/core.cpp
    src/subsystems.cpp
    src/modules.cpp
    ${NW_PAYLOAD_SRC})
target_include_directories(neverwin_scaffold PRIVATE src include)
set_target_properties(neverwin_scaffold PROPERTIES OUTPUT_NAME neverwin_scaffold)

if (MSVC)
    target_compile_options(neverwin_scaffold PRIVATE /permissive- /W3 /EHsc)
    target_link_options(neverwin_scaffold PRIVATE "/DEF:${CMAKE_SOURCE_DIR}/src/neverwin.def")
    # Informational: match the original preferred image base.
    target_link_options(neverwin_scaffold PRIVATE /BASE:0x180000000 /FIXED:NO)
endif()

# Convenience: verify the reconstruction matches the original hash.
add_custom_target(verify
    COMMAND ${PYTHON_EXE} "${CMAKE_SOURCE_DIR}/tools/rebuild.py" "${CMAKE_BINARY_DIR}/neverwin_verify.dll"
    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
    COMMENT "Rebuild + sha256 compare against original test.dll")
