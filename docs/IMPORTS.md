# Imports

## d3d11.dll (1)
Direct3D 11 — own device/swapchain for the ImGui overlay

`D3D11CreateDeviceAndSwapChain`

## USER32.dll (45)
Window class, raw input, clipboard, cursor clip, messages

`GetClipboardData`, `MapVirtualKeyA`, `EmptyClipboard`, `GetAsyncKeyState`, `RegisterClassExA`, `SetWindowLongPtrA`, `UnregisterClassA`, `ClipCursor`, `CreateWindowExA`, `PostMessageA`, `GetClipCursor`, `GetRawInputData`, `CallWindowProcA`, `GetCursorInfo`, `DestroyWindow`, `CloseClipboard`, `OpenClipboard`, `GetKeyNameTextA`, `FlashWindowEx`, `SetClipboardData`, `GetClassLongPtrW`, `GetForegroundWindow`, `DefWindowProcA`, `SetCapture`, `ReleaseDC`, `DefWindowProcW`, `GetKeyState`, `GetMessageExtraInfo`, `ScreenToClient`, `GetCapture`, `ClientToScreen`, `TrackMouseEvent`, `GetKeyboardLayout`, `LoadCursorW`, `SystemParametersInfoA`, `SetCursor`, `GetClientRect`, `IsWindowUnicode`, `ReleaseCapture`, `SetCursorPos`, `GetCursorPos`, `MessageBoxA`, `GetDC`, `MonitorFromWindow`, `LoadIconW`

## KERNEL32.dll (181)
Core OS / CRT runtime

`ReadConsoleW`, `EnumSystemLocalesW`, `GetUserDefaultLCID`, `IsValidLocale`, `LCMapStringW`, `CompareStringW`, `GetDateFormatW`, `LoadLibraryExW`, `GetConsoleMode`, `GetConsoleOutputCP`, `WriteFile`, `FlushFileBuffers`, `SetFilePointerEx`, `GetFileSizeEx`, `GetStdHandle`, `UnhandledExceptionFilter`, `IsDebuggerPresent`, `IsProcessorFeaturePresent`, `TerminateProcess`, `ExitProcess`, `ReadFile`, `SetStdHandle`, `FileTimeToSystemTime`, `SystemTimeToTzSpecificLocalTime`, `PeekNamedPipe`, `GetFileType`, `GetDriveTypeW`, `CreateFileW`, `FlsFree`, `FlsSetValue`, `FlsGetValue`, `GetCurrentThreadId`, `Sleep`, `VirtualProtect`, `GetModuleHandleA`, `GetTickCount64`, `ReleaseSRWLockExclusive`, `AcquireSRWLockExclusive`, `QueryPerformanceFrequency`, `ReleaseSRWLockShared`, `GetProcAddress`, `AcquireSRWLockShared`, `QueryPerformanceCounter`, `VirtualQuery`, `MultiByteToWideChar`, `GlobalAlloc`, `GlobalFree`, `GlobalLock`, `WideCharToMultiByte`, `GlobalUnlock`, `GetLastError`, `CloseHandle`, `CreateThread`, `GetLocalTime`, `MoveFileExA`, `DeleteFileA`, `HeapFree`, `HeapAlloc`, `GetProcessHeap`, `GetLocaleInfoW`, `GetTimeFormatW`, `GetSystemInfo`, `LoadLibraryW`, `GlobalMemoryStatusEx`, `GetModuleHandleW`, `GetTickCount`, `VirtualFree`, `VirtualAlloc`, `GetCurrentProcess`, `K32GetModuleInformation`, `GetSystemTimeAsFileTime`, `GetWindowsDirectoryA`, `SetEnvironmentVariableW`, `FlushInstructionCache`, `GetTimeZoneInformation`, `SetEvent`, `TerminateThread`, `LoadLibraryA`, `GetUserDefaultLocaleName`, `GetFileAttributesA`, `SizeofResource`, `FindResourceA`, `GetModuleHandleExA`, `LockResource`, `LoadResource`, `GetModuleFileNameW`, `RtlAddFunctionTable`, `RtlLookupFunctionEntry`, `FreeLibraryAndExitThread`, `ExitThread`, `DisableThreadLibraryCalls`, `Beep`, `FreeLibrary`, `RtlDeleteFunctionTable`, `OutputDebugStringA`, `GetLocaleInfoA`, `IsDBCSLeadByte`, `HeapCreate`, `Thread32Next`, `Thread32First`, `SuspendThread`, `ResumeThread`, `CreateToolhelp32Snapshot`, `HeapReAlloc`, `HeapDestroy`, `GetThreadContext`, `GetCurrentProcessId`, `SetThreadContext`, `OpenThread`, `RtlCaptureContext`, `RtlRestoreContext`, `RtlUnwindEx`, `RtlVirtualUnwind`, `RaiseException`, `SetLastError`, `InitializeCriticalSection`, `EnterCriticalSection`, `LeaveCriticalSection`, `DeleteCriticalSection`, `LoadLibraryExA`, `FormatMessageA`, `FlsAlloc`, `IsValidCodePage`, `GetACP`, `GetOEMCP`, `RtlUnwind`, `HeapSize`, `HeapQueryInformation`, `WriteConsoleW`, `InterlockedFlushSList`, `InitializeSListHead`, `GetStartupInfoW`, `SetUnhandledExceptionFilter`, `GetCPInfo`, `GetStringTypeW`, `LCMapStringEx`, `DecodePointer`, `EncodePointer`, `InitializeCriticalSectionEx`, `WaitForThreadpoolWorkCallbacks`, `GetModuleHandleExW`, `CloseThreadpoolWork`, `SubmitThreadpoolWork`, `CreateThreadpoolWork`, `FreeLibraryWhenCallbackReturns`, `GetCommandLineA`, `GetCommandLineW`, `GetEnvironmentStringsW`, `WaitForSingleObject`, `FreeEnvironmentStringsW`, `SetEndOfFile`, `GetLocaleInfoEx`, `RtlPcToFileHeader`, `InitOnceBeginInitialize`, `InitOnceComplete`, `SleepConditionVariableSRW`, `WakeAllConditionVariable`, `WakeConditionVariable`, `GetLogicalProcessorInformationEx`, `GetExitCodeThread`, `TryAcquireSRWLockExclusive`, `GetCurrentDirectoryW`, `CreateDirectoryW`, `FindClose`, `FindFirstFileW`, `FindFirstFileExW`, `FindNextFileW`, `GetFileAttributesExW`, `GetFileInformationByHandle`, `GetFinalPathNameByHandleW`, `GetFullPathNameW`, `SetFileInformationByHandle`, `SetFileTime`, `CreateFile2`, `AreFileApisANSI`, `CopyFile2`, `MoveFileExW`, `GetFileInformationByHandleEx`, `LocalFree`, `GetSystemTimePreciseAsFileTime`, `WaitForSingleObjectEx`

## GDI32.dll (1)
Device caps

`GetDeviceCaps`

## ADVAPI32.dll (4)
Registry (HWID / config)

`RegOpenKeyExW`, `RegCloseKey`, `RegGetValueW`, `RegQueryValueExW`

## SHELL32.dll (3)
Tray icon + ShellExecute

`ShellExecuteA`, `Shell_NotifyIconW`, `ShellExecuteW`

## ole32.dll (3)
COM init

`CoUninitialize`, `CoInitializeEx`, `CoCreateInstance`

## WINHTTP.dll (11)
HTTP(S) client — auth, update, fetch Lua scripts from lua.neverlose.cc

`WinHttpQueryDataAvailable`, `WinHttpCrackUrl`, `WinHttpConnect`, `WinHttpSetTimeouts`, `WinHttpSendRequest`, `WinHttpCloseHandle`, `WinHttpOpenRequest`, `WinHttpReadData`, `WinHttpQueryHeaders`, `WinHttpOpen`, `WinHttpReceiveResponse`

## IMM32.dll (4)
IME composition (in-menu text input)

`ImmSetCandidateWindow`, `ImmSetCompositionWindow`, `ImmReleaseContext`, `ImmGetContext`

## D3DCOMPILER_47.dll (1)
Runtime HLSL compilation (menu shaders)

`D3DCompile`



---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
