@echo off
REM Build the annotated architecture scaffold (Track B) with MSVC.
call "D:\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
if errorlevel 1 (
  echo [!] vcvars64 not found at VS18 path; trying BuildTools...
  call "D:\VS\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
)
cd /d D:\Desktop\cs\NL_re
if not exist build mkdir build
cl /nologo /std:c++20 /EHsc /W3 /LD /Fe:build\neverwin_scaffold.dll /Fobuild\ ^
   src\dllmain.cpp src\core.cpp src\subsystems.cpp src\modules.cpp src\payloads\*.cpp ^
   /I src /I include ^
   /link /DEF:src\neverwin.def /BASE:0x180000000 /FIXED:NO
echo EXITCODE=%ERRORLEVEL%
