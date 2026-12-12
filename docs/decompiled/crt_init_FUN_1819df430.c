
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint FUN_1819df430(void)

{
  code *pcVar1;
  uint uVar2;
  int iVar3;
  HMODULE pHVar4;
  code *pcVar5;
  code *pcVar6;
  bool bVar7;
  undefined4 local_res8 [2];
  undefined4 local_res10 [2];
  
  if (DAT_1819e2010 == 2) {
    return 1;
  }
  LOCK();
  bVar7 = DAT_1819e2010 == 0;
  uVar2 = DAT_1819e2010;
  if (bVar7) {
    DAT_1819e2010 = 1;
    uVar2 = 0;
  }
  UNLOCK();
  if (!bVar7) {
    return uVar2 & 0xffffff00;
  }
  DAT_1819e2008 = GetProcAddress_exref;
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  pcVar5 = (code *)(*DAT_1819e2008)(pHVar4,s_VirtualProtect_1819e1298);
  pcVar1 = CreateFileW_exref;
  if (pcVar5 == (code *)0x0) {
    LOCK();
    UNLOCK();
    DAT_1819e2010 = 0;
    return 0;
  }
  DAT_1819e2018 = CreateFileW_exref;
  local_res8[0] = 0;
  local_res10[0] = 0;
  if ((CreateFileW_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&CreateFileW_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819df544:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = CreateFileW_exref;
    if (pcVar1 == CreateFileW_exref) {
      CreateFileW_exref = FUN_1819dbe60;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&CreateFileW_exref,8,local_res8[0],local_res10);
    if (pcVar6 != pcVar1) goto LAB_1819df544;
    _DAT_1819e2004 = _DAT_1819e2004 + 1;
    bVar7 = true;
  }
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e2020 = (*DAT_1819e2008)(pHVar4,s_CreateFileA_1819e1010);
  pcVar1 = CreateFile2_exref;
  local_res8[0] = 0;
  DAT_1819e2028 = CreateFile2_exref;
  local_res10[0] = 0;
  if ((CreateFile2_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&CreateFile2_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819df5d5:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = CreateFile2_exref;
    if (pcVar1 == CreateFile2_exref) {
      CreateFile2_exref = FUN_1819dbc90;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&CreateFile2_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819df5d5;
    bVar7 = true;
  }
  pcVar1 = CreateDirectoryW_exref;
  local_res8[0] = 0;
  DAT_1819e2030 = CreateDirectoryW_exref;
  local_res10[0] = 0;
  if ((CreateDirectoryW_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&CreateDirectoryW_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819df655:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = CreateDirectoryW_exref;
    if (pcVar1 == CreateDirectoryW_exref) {
      CreateDirectoryW_exref = FUN_1819dbbd0;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&CreateDirectoryW_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819df655;
    bVar7 = true;
  }
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e2038 = (*DAT_1819e2008)(pHVar4,s_CreateDirectoryA_1819e1048);
  pcVar1 = GetFileAttributesA_exref;
  local_res8[0] = 0;
  DAT_1819e2040 = GetFileAttributesA_exref;
  local_res10[0] = 0;
  if ((GetFileAttributesA_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&GetFileAttributesA_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819df6f6:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = GetFileAttributesA_exref;
    if (pcVar1 == GetFileAttributesA_exref) {
      GetFileAttributesA_exref = FUN_1819dc2f0;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&GetFileAttributesA_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819df6f6;
    bVar7 = true;
  }
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e2048 = (*DAT_1819e2008)(pHVar4,s_GetFileAttributesW_1819e1078);
  pcVar1 = GetFileAttributesExW_exref;
  local_res8[0] = 0;
  DAT_1819e2050 = GetFileAttributesExW_exref;
  local_res10[0] = 0;
  if ((GetFileAttributesExW_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&GetFileAttributesExW_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819df797:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = GetFileAttributesExW_exref;
    if (pcVar1 == GetFileAttributesExW_exref) {
      GetFileAttributesExW_exref = FUN_1819dc460;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&GetFileAttributesExW_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819df797;
    bVar7 = true;
  }
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e2058 = (*DAT_1819e2008)(pHVar4,s_GetFileAttributesExA_1819e10a8);
  pcVar1 = FindFirstFileW_exref;
  local_res8[0] = 0;
  DAT_1819e2060 = FindFirstFileW_exref;
  local_res10[0] = 0;
  if ((FindFirstFileW_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&FindFirstFileW_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819df838:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = FindFirstFileW_exref;
    if (pcVar1 == FindFirstFileW_exref) {
      FindFirstFileW_exref = FUN_1819dc230;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&FindFirstFileW_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819df838;
    bVar7 = true;
  }
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e2068 = (*DAT_1819e2008)(pHVar4,s_FindFirstFileA_1819e10d0);
  pcVar1 = FindFirstFileExW_exref;
  local_res8[0] = 0;
  DAT_1819e2070 = FindFirstFileExW_exref;
  local_res10[0] = 0;
  if ((FindFirstFileExW_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&FindFirstFileExW_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819df8d9:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = FindFirstFileExW_exref;
    if (pcVar1 == FindFirstFileExW_exref) {
      FindFirstFileExW_exref = FUN_1819dc150;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&FindFirstFileExW_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819df8d9;
    bVar7 = true;
  }
  pcVar1 = MoveFileExA_exref;
  local_res8[0] = 0;
  DAT_1819e2078 = MoveFileExA_exref;
  local_res10[0] = 0;
  if ((MoveFileExA_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&MoveFileExA_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819df959:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = MoveFileExA_exref;
    if (pcVar1 == MoveFileExA_exref) {
      MoveFileExA_exref = FUN_1819dd450;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&MoveFileExA_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819df959;
    bVar7 = true;
  }
  pcVar1 = MoveFileExW_exref;
  local_res8[0] = 0;
  DAT_1819e2080 = MoveFileExW_exref;
  local_res10[0] = 0;
  if ((MoveFileExW_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&MoveFileExW_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819df9d9:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = MoveFileExW_exref;
    if (pcVar1 == MoveFileExW_exref) {
      MoveFileExW_exref = FUN_1819dd5b0;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&MoveFileExW_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819df9d9;
    bVar7 = true;
  }
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e2088 = (*DAT_1819e2008)(pHVar4,s_MoveFileA_1819e1118);
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e2090 = (*DAT_1819e2008)(pHVar4,s_MoveFileW_1819e1128);
  pcVar1 = DeleteFileA_exref;
  local_res8[0] = 0;
  DAT_1819e2098 = DeleteFileA_exref;
  local_res10[0] = 0;
  if ((DeleteFileA_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&DeleteFileA_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819dfa9b:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = DeleteFileA_exref;
    if (pcVar1 == DeleteFileA_exref) {
      DeleteFileA_exref = FUN_1819dbf50;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&DeleteFileA_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819dfa9b;
    bVar7 = true;
  }
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e20a0 = (*DAT_1819e2008)(pHVar4,s_DeleteFileW_1819e1148);
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e20a8 = (*DAT_1819e2008)(pHVar4,s_RemoveDirectoryA_1819e1158);
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e20b0 = (*DAT_1819e2008)(pHVar4,s_RemoveDirectoryW_1819e1170);
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e20b8 = (*DAT_1819e2008)(pHVar4,s_CopyFileA_1819e1188);
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e20c0 = (*DAT_1819e2008)(pHVar4,s_CopyFileW_1819e1198);
  pcVar1 = CopyFile2_exref;
  local_res8[0] = 0;
  DAT_1819e20c8 = CopyFile2_exref;
  local_res10[0] = 0;
  if ((CopyFile2_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&CopyFile2_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819dfbc0:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = CopyFile2_exref;
    if (pcVar1 == CopyFile2_exref) {
      CopyFile2_exref = FUN_1819db6e0;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&CopyFile2_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819dfbc0;
    bVar7 = true;
  }
  pcVar1 = GetFullPathNameW_exref;
  local_res8[0] = 0;
  DAT_1819e20d0 = GetFullPathNameW_exref;
  local_res10[0] = 0;
  if ((GetFullPathNameW_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&GetFullPathNameW_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819dfc40:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = GetFullPathNameW_exref;
    if (pcVar1 == GetFullPathNameW_exref) {
      GetFullPathNameW_exref = FUN_1819dc6d0;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&GetFullPathNameW_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819dfc40;
    bVar7 = true;
  }
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e20d8 = (*DAT_1819e2008)(pHVar4,s_GetFullPathNameA_1819e11d0);
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e20e0 = (*DAT_1819e2008)(pHVar4,s_SetCurrentDirectoryW_1819e11e8);
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e20e8 = (*DAT_1819e2008)(pHVar4,s_SetCurrentDirectoryA_1819e1200);
  pcVar1 = LoadLibraryW_exref;
  local_res8[0] = 0;
  DAT_1819e20f0 = LoadLibraryW_exref;
  local_res10[0] = 0;
  if ((LoadLibraryW_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&LoadLibraryW_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819dfd23:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = LoadLibraryW_exref;
    if (pcVar1 == LoadLibraryW_exref) {
      LoadLibraryW_exref = FUN_1819dd260;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&LoadLibraryW_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819dfd23;
    bVar7 = true;
  }
  pcVar1 = LoadLibraryA_exref;
  local_res8[0] = 0;
  DAT_1819e20f8 = LoadLibraryA_exref;
  local_res10[0] = 0;
  if ((LoadLibraryA_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&LoadLibraryA_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819dfda3:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = LoadLibraryA_exref;
    if (pcVar1 == LoadLibraryA_exref) {
      LoadLibraryA_exref = FUN_1819dd000;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&LoadLibraryA_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819dfda3;
    bVar7 = true;
  }
  pcVar1 = LoadLibraryExW_exref;
  local_res8[0] = 0;
  DAT_1819e2100 = LoadLibraryExW_exref;
  local_res10[0] = 0;
  if ((LoadLibraryExW_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&LoadLibraryExW_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819dfe23:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = LoadLibraryExW_exref;
    if (pcVar1 == LoadLibraryExW_exref) {
      LoadLibraryExW_exref = FUN_1819dd180;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&LoadLibraryExW_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819dfe23;
    bVar7 = true;
  }
  pcVar1 = LoadLibraryExA_exref;
  local_res8[0] = 0;
  DAT_1819e2108 = LoadLibraryExA_exref;
  local_res10[0] = 0;
  if ((LoadLibraryExA_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&LoadLibraryExA_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819dfea3:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = LoadLibraryExA_exref;
    if (pcVar1 == LoadLibraryExA_exref) {
      LoadLibraryExA_exref = FUN_1819dd0a0;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&LoadLibraryExA_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819dfea3;
    bVar7 = true;
  }
  pcVar1 = ShellExecuteA_exref;
  local_res8[0] = 0;
  DAT_1819e2110 = ShellExecuteA_exref;
  local_res10[0] = 0;
  if ((ShellExecuteA_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&ShellExecuteA_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819dff23:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = ShellExecuteA_exref;
    if (pcVar1 == ShellExecuteA_exref) {
      ShellExecuteA_exref = FUN_1819ddd00;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&ShellExecuteA_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819dff23;
    bVar7 = true;
  }
  pcVar1 = ShellExecuteW_exref;
  local_res8[0] = 0;
  DAT_1819e2118 = ShellExecuteW_exref;
  local_res10[0] = 0;
  if ((ShellExecuteW_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&ShellExecuteW_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819dffa3:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = ShellExecuteW_exref;
    if (pcVar1 == ShellExecuteW_exref) {
      ShellExecuteW_exref = FUN_1819dde90;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&ShellExecuteW_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819dffa3;
    bVar7 = true;
  }
  pcVar1 = SetFileInformationByHandle_exref;
  local_res8[0] = 0;
  DAT_1819e2120 = SetFileInformationByHandle_exref;
  local_res10[0] = 0;
  if ((SetFileInformationByHandle_exref == (code *)0x0) ||
     (iVar3 = (*pcVar5)(&SetFileInformationByHandle_exref,8,4,local_res8), iVar3 == 0)) {
LAB_1819e0023:
    bVar7 = false;
  }
  else {
    LOCK();
    pcVar6 = SetFileInformationByHandle_exref;
    if (pcVar1 == SetFileInformationByHandle_exref) {
      SetFileInformationByHandle_exref = FUN_1819ddb20;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&SetFileInformationByHandle_exref,8,local_res8[0],local_res10);
    if ((pcVar6 != pcVar1) || (_DAT_1819e2004 = _DAT_1819e2004 + 1, !bVar7)) goto LAB_1819e0023;
    bVar7 = true;
  }
  pHVar4 = GetModuleHandleA(s_kernel32_dll_1819e12a8);
  DAT_1819e2128 = (*DAT_1819e2008)(pHVar4,s_SetLastError_1819e12b8);
  pcVar1 = DAT_1819e2008;
  local_res8[0] = 0;
  local_res10[0] = 0;
  if ((DAT_1819e2008 != (code *)0x0) &&
     (iVar3 = (*pcVar5)(&GetProcAddress_exref,8,4,local_res8), iVar3 != 0)) {
    LOCK();
    pcVar6 = GetProcAddress_exref;
    if (pcVar1 == GetProcAddress_exref) {
      GetProcAddress_exref = FUN_1819dc7a0;
      pcVar6 = pcVar1;
    }
    UNLOCK();
    (*pcVar5)(&GetProcAddress_exref,8,local_res8[0],local_res10);
    if ((pcVar6 == pcVar1) && (_DAT_1819e2004 = _DAT_1819e2004 + 1, bVar7)) {
      uVar2 = 1;
      DAT_1819e2010 = 2;
      goto LAB_1819e00c8;
    }
  }
  uVar2 = 0;
  DAT_1819e2010 = 3;
LAB_1819e00c8:
  LOCK();
  UNLOCK();
  return uVar2;
}

