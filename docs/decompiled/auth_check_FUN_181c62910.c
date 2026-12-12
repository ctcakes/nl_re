
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

code * FUN_181c62910(void)

{
  code cVar1;
  uint uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  longlong lVar11;
  code *pcVar12;
  code *pcVar13;
  longlong lVar14;
  code *pcVar15;
  code *pcVar16;
  code *pcVar17;
  code *pcVar18;
  code *pcVar19;
  code *pcVar20;
  code *pcVar21;
  ulonglong uVar22;
  char *pcVar23;
  uint uVar24;
  longlong lVar25;
  longlong lVar26;
  bool bVar27;
  uint local_res8 [2];
  undefined8 local_res10;
  code *local_res18;
  wchar_t wStack_11058;
  wchar_t wStack_11056;
  wchar_t wStack_11054;
  wchar_t wStack_11052;
  wchar_t wStack_11050;
  wchar_t wStack_1104e;
  undefined1 auStack_11038 [4018];
  wchar_t awStack_10086 [32803];
  undefined8 uStack_40;
  
  uStack_40 = 0x181c62932;
  lVar11 = FUN_181c6f460();
  lVar11 = -lVar11;
  lVar25 = 0x180000000;
  if (DAT_181c74028 != 0) {
    lVar25 = DAT_181c74028;
  }
  pcVar13 = DAT_181c74e68;
  if (DAT_181c74e68 == (code *)0x0) {
    pcVar13 = *(code **)(lVar25 + 0x56b180);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c6296a;
    pcVar12 = (code *)(*pcVar13)();
    pcVar21 = (code *)0x0;
    pcVar13 = (code *)0x0;
    if (pcVar12 != (code *)0x0) {
      pcVar21 = (code *)0x0;
      LOCK();
      bVar27 = DAT_181c74e68 != (code *)0x0;
      pcVar13 = pcVar12;
      if (bVar27) {
        pcVar21 = DAT_181c74e68;
        pcVar13 = DAT_181c74e68;
      }
      DAT_181c74e68 = pcVar13;
      UNLOCK();
      pcVar13 = pcVar12;
      if (bVar27) {
        pcVar13 = pcVar21;
      }
    }
    if (pcVar13 == (code *)0x0) goto LAB_181c637b0;
  }
  pcVar21 = *(code **)(lVar25 + 0x56b1b0);
  *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c6299c;
  pcVar13 = (code *)(*pcVar21)(pcVar13,s_LoadLibraryW_181c715e0);
  pcVar21 = (code *)0x0;
  if (pcVar13 == (code *)0x0) goto LAB_181c637b0;
  if (DAT_181c74ef0 == 0) {
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c629b8;
    DAT_181c74ef0 = (*pcVar13)(u_crypt32_dll_181c71c50);
    pcVar21 = (code *)0x0;
    if (DAT_181c74ef0 == 0) goto LAB_181c637b0;
  }
  lVar25 = 0x180000000;
  lVar14 = 0x180000000;
  if (DAT_181c74028 != 0) {
    lVar14 = DAT_181c74028;
  }
  pcVar13 = *(code **)(lVar14 + 0x56b180);
  *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c629f1;
  lVar14 = (*pcVar13)(s_crypt32_dll_181c71c68);
  if (lVar14 == 0) {
    pcVar13 = (code *)0x0;
  }
  else {
    lVar26 = lVar25;
    if (DAT_181c74028 != 0) {
      lVar26 = DAT_181c74028;
    }
    pcVar13 = *(code **)(lVar26 + 0x56b1b0);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62a18;
    pcVar13 = (code *)(*pcVar13)(lVar14,s_CryptUnprotectData_181c71c78);
  }
  lVar14 = lVar25;
  if (DAT_181c74028 != 0) {
    lVar14 = DAT_181c74028;
  }
  pcVar21 = DAT_181c74e68;
  if (DAT_181c74e68 == (code *)0x0) {
    pcVar21 = *(code **)(lVar14 + 0x56b180);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62a4a;
    pcVar12 = (code *)(*pcVar21)();
    pcVar21 = (code *)0x0;
    if (pcVar12 != (code *)0x0) {
      pcVar15 = (code *)0x0;
      LOCK();
      bVar27 = DAT_181c74e68 != (code *)0x0;
      pcVar21 = pcVar12;
      if (bVar27) {
        pcVar15 = DAT_181c74e68;
        pcVar21 = DAT_181c74e68;
      }
      DAT_181c74e68 = pcVar21;
      UNLOCK();
      pcVar21 = pcVar12;
      if (bVar27) {
        pcVar21 = pcVar15;
      }
    }
    if (pcVar21 != (code *)0x0) goto LAB_181c62a6f;
    pcVar12 = (code *)0x0;
  }
  else {
LAB_181c62a6f:
    pcVar12 = *(code **)(lVar14 + 0x56b1b0);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62a7c;
    pcVar12 = (code *)(*pcVar12)(pcVar21,s_GetEnvironmentVariableW_181c71c90);
  }
  lVar14 = lVar25;
  if (DAT_181c74028 != 0) {
    lVar14 = DAT_181c74028;
  }
  pcVar21 = DAT_181c74e68;
  if (DAT_181c74e68 == (code *)0x0) {
    pcVar21 = *(code **)(lVar14 + 0x56b180);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62aa9;
    pcVar15 = (code *)(*pcVar21)();
    pcVar21 = (code *)0x0;
    if (pcVar15 != (code *)0x0) {
      pcVar16 = (code *)0x0;
      LOCK();
      bVar27 = DAT_181c74e68 != (code *)0x0;
      pcVar21 = pcVar15;
      if (bVar27) {
        pcVar16 = DAT_181c74e68;
        pcVar21 = DAT_181c74e68;
      }
      DAT_181c74e68 = pcVar21;
      UNLOCK();
      pcVar21 = pcVar15;
      if (bVar27) {
        pcVar21 = pcVar16;
      }
    }
    if (pcVar21 != (code *)0x0) goto LAB_181c62acf;
    pcVar15 = (code *)0x0;
  }
  else {
LAB_181c62acf:
    pcVar15 = *(code **)(lVar14 + 0x56b1b0);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62adc;
    pcVar15 = (code *)(*pcVar15)(pcVar21,s_CreateFileW_181c716d0);
  }
  lVar14 = lVar25;
  if (DAT_181c74028 != 0) {
    lVar14 = DAT_181c74028;
  }
  pcVar21 = DAT_181c74e68;
  if (DAT_181c74e68 == (code *)0x0) {
    pcVar21 = *(code **)(lVar14 + 0x56b180);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62b09;
    pcVar16 = (code *)(*pcVar21)();
    pcVar21 = (code *)0x0;
    if (pcVar16 != (code *)0x0) {
      pcVar17 = (code *)0x0;
      LOCK();
      bVar27 = DAT_181c74e68 != (code *)0x0;
      pcVar21 = pcVar16;
      if (bVar27) {
        pcVar17 = DAT_181c74e68;
        pcVar21 = DAT_181c74e68;
      }
      DAT_181c74e68 = pcVar21;
      UNLOCK();
      pcVar21 = pcVar16;
      if (bVar27) {
        pcVar21 = pcVar17;
      }
    }
    if (pcVar21 != (code *)0x0) goto LAB_181c62b2f;
    pcVar16 = (code *)0x0;
  }
  else {
LAB_181c62b2f:
    pcVar16 = *(code **)(lVar14 + 0x56b1b0);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62b3c;
    pcVar16 = (code *)(*pcVar16)(pcVar21,s_ReadFile_181c716e0);
  }
  lVar14 = lVar25;
  if (DAT_181c74028 != 0) {
    lVar14 = DAT_181c74028;
  }
  pcVar21 = DAT_181c74e68;
  if (DAT_181c74e68 == (code *)0x0) {
    pcVar21 = *(code **)(lVar14 + 0x56b180);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62b69;
    pcVar17 = (code *)(*pcVar21)();
    pcVar21 = (code *)0x0;
    if (pcVar17 != (code *)0x0) {
      pcVar18 = (code *)0x0;
      LOCK();
      bVar27 = DAT_181c74e68 != (code *)0x0;
      pcVar21 = pcVar17;
      if (bVar27) {
        pcVar18 = DAT_181c74e68;
        pcVar21 = DAT_181c74e68;
      }
      DAT_181c74e68 = pcVar21;
      UNLOCK();
      pcVar21 = pcVar17;
      if (bVar27) {
        pcVar21 = pcVar18;
      }
    }
    if (pcVar21 != (code *)0x0) goto LAB_181c62b8f;
    pcVar17 = (code *)0x0;
  }
  else {
LAB_181c62b8f:
    pcVar17 = *(code **)(lVar14 + 0x56b1b0);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62b9c;
    pcVar17 = (code *)(*pcVar17)(pcVar21,s_GetFileSize_181c71710);
  }
  lVar14 = lVar25;
  if (DAT_181c74028 != 0) {
    lVar14 = DAT_181c74028;
  }
  pcVar21 = DAT_181c74e68;
  if (DAT_181c74e68 == (code *)0x0) {
    pcVar21 = *(code **)(lVar14 + 0x56b180);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62bc9;
    pcVar18 = (code *)(*pcVar21)();
    pcVar21 = (code *)0x0;
    if (pcVar18 != (code *)0x0) {
      pcVar19 = (code *)0x0;
      LOCK();
      bVar27 = DAT_181c74e68 != (code *)0x0;
      pcVar21 = pcVar18;
      if (bVar27) {
        pcVar19 = DAT_181c74e68;
        pcVar21 = DAT_181c74e68;
      }
      DAT_181c74e68 = pcVar21;
      UNLOCK();
      pcVar21 = pcVar18;
      if (bVar27) {
        pcVar21 = pcVar19;
      }
    }
    if (pcVar21 != (code *)0x0) goto LAB_181c62bee;
    pcVar18 = (code *)0x0;
  }
  else {
LAB_181c62bee:
    pcVar18 = *(code **)(lVar14 + 0x56b1b0);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62bfb;
    pcVar18 = (code *)(*pcVar18)(pcVar21,s_CloseHandle_181c71700);
  }
  if (DAT_181c74028 != 0) {
    lVar25 = DAT_181c74028;
  }
  pcVar21 = DAT_181c74e68;
  if (DAT_181c74e68 == (code *)0x0) {
    pcVar21 = *(code **)(lVar25 + 0x56b180);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62c25;
    pcVar19 = (code *)(*pcVar21)();
    pcVar21 = (code *)0x0;
    if (pcVar19 != (code *)0x0) {
      pcVar20 = (code *)0x0;
      LOCK();
      bVar27 = DAT_181c74e68 != (code *)0x0;
      pcVar21 = pcVar19;
      if (bVar27) {
        pcVar20 = DAT_181c74e68;
        pcVar21 = DAT_181c74e68;
      }
      DAT_181c74e68 = pcVar21;
      UNLOCK();
      pcVar21 = pcVar19;
      if (bVar27) {
        pcVar21 = pcVar20;
      }
    }
    if (pcVar21 != (code *)0x0) goto LAB_181c62c4a;
    pcVar21 = (code *)0x0;
  }
  else {
LAB_181c62c4a:
    pcVar19 = *(code **)(lVar25 + 0x56b1b0);
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62c57;
    pcVar21 = (code *)(*pcVar19)(pcVar21,s_LocalFree_181c71ca8);
  }
  if (((((pcVar13 != (code *)0x0) && (pcVar12 != (code *)0x0)) && (pcVar15 != (code *)0x0)) &&
      ((pcVar16 != (code *)0x0 && (pcVar17 != (code *)0x0)))) &&
     ((pcVar18 != (code *)0x0 && (pcVar21 != (code *)0x0)))) {
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62cb3;
    local_res18 = pcVar21;
    pcVar21 = (code *)(*pcVar12)(u_LOCALAPPDATA_181c71cb8,awStack_10086 + 0x27,0x8000);
    iVar3 = (int)pcVar21;
    uVar22 = (ulonglong)pcVar21 & 0xffffffff;
    if ((iVar3 == 0) || (pcVar21 = (code *)(uVar22 + 0x27), (code *)0x8000 < pcVar21))
    goto LAB_181c637b0;
    awStack_10086[uVar22 + 0x27] = u__Nightless_Website_library_sessi_181c71ce0[0];
    awStack_10086[(ulonglong)(iVar3 + 1) + 0x27] = u__Nightless_Website_library_sessi_181c71ce0[1];
    awStack_10086[(ulonglong)(iVar3 + 2) + 0x27] = u__Nightless_Website_library_sessi_181c71ce0[2];
    awStack_10086[(ulonglong)(iVar3 + 3) + 0x27] = u__Nightless_Website_library_sessi_181c71ce0[3];
    awStack_10086[(ulonglong)(iVar3 + 4) + 0x27] = u__Nightless_Website_library_sessi_181c71ce0[4];
    awStack_10086[(ulonglong)(iVar3 + 5) + 0x27] = u__Nightless_Website_library_sessi_181c71ce0[5];
    awStack_10086[(ulonglong)(iVar3 + 6) + 0x27] = u__Nightless_Website_library_sessi_181c71ce0[6];
    awStack_10086[(ulonglong)(iVar3 + 7) + 0x27] = u__Nightless_Website_library_sessi_181c71ce0[7];
    awStack_10086[(ulonglong)(iVar3 + 8) + 0x27] = u__Nightless_Website_library_sessi_181c71ce0[8];
    awStack_10086[(ulonglong)(iVar3 + 9) + 0x27] = u__Nightless_Website_library_sessi_181c71ce0[9];
    awStack_10086[(ulonglong)(iVar3 + 10) + 0x27] = u__Nightless_Website_library_sessi_181c71ce0[10]
    ;
    awStack_10086[(ulonglong)(iVar3 + 0xb) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0xb];
    awStack_10086[(ulonglong)(iVar3 + 0xc) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0xc];
    awStack_10086[(ulonglong)(iVar3 + 0xd) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0xd];
    awStack_10086[(ulonglong)(iVar3 + 0xe) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0xe];
    awStack_10086[(ulonglong)(iVar3 + 0xf) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0xf];
    awStack_10086[(ulonglong)(iVar3 + 0x10) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x10];
    awStack_10086[(ulonglong)(iVar3 + 0x11) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x11];
    awStack_10086[(ulonglong)(iVar3 + 0x12) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x12];
    awStack_10086[(ulonglong)(iVar3 + 0x13) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x13];
    awStack_10086[(ulonglong)(iVar3 + 0x14) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x14];
    awStack_10086[(ulonglong)(iVar3 + 0x15) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x15];
    awStack_10086[(ulonglong)(iVar3 + 0x16) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x16];
    awStack_10086[(ulonglong)(iVar3 + 0x17) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x17];
    wStack_11058 = (wchar_t)u__Nightless_Website_library_sessi_181c71ce0._48_4_;
    awStack_10086[(ulonglong)(iVar3 + 0x18) + 0x27] = wStack_11058;
    wStack_11056 = SUB42(u__Nightless_Website_library_sessi_181c71ce0._48_4_,2);
    awStack_10086[(ulonglong)(iVar3 + 0x19) + 0x27] = wStack_11056;
    wStack_11054 = (wchar_t)u__Nightless_Website_library_sessi_181c71ce0._52_4_;
    awStack_10086[(ulonglong)(iVar3 + 0x1a) + 0x27] = wStack_11054;
    wStack_11052 = SUB42(u__Nightless_Website_library_sessi_181c71ce0._52_4_,2);
    awStack_10086[(ulonglong)(iVar3 + 0x1b) + 0x27] = wStack_11052;
    wStack_11050 = (wchar_t)u__Nightless_Website_library_sessi_181c71ce0._56_4_;
    awStack_10086[(ulonglong)(iVar3 + 0x1c) + 0x27] = wStack_11050;
    wStack_1104e = SUB42(u__Nightless_Website_library_sessi_181c71ce0._56_4_,2);
    awStack_10086[(ulonglong)(iVar3 + 0x1d) + 0x27] = wStack_1104e;
    awStack_10086[(ulonglong)(iVar3 + 0x1e) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x1e];
    *(undefined8 *)(&stack0xfffffffffffffff8 + lVar11) = 0;
    *(undefined4 *)(&stack0xfffffffffffffff0 + lVar11) = 0x80;
    awStack_10086[(ulonglong)(iVar3 + 0x1f) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x1f];
    *(undefined4 *)(&stack0xffffffffffffffe8 + lVar11) = 3;
    awStack_10086[(ulonglong)(iVar3 + 0x20) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x20];
    awStack_10086[(ulonglong)(iVar3 + 0x21) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x21];
    awStack_10086[(ulonglong)(iVar3 + 0x22) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x22];
    awStack_10086[(ulonglong)(iVar3 + 0x23) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x23];
    awStack_10086[(ulonglong)(iVar3 + 0x24) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x24];
    awStack_10086[(ulonglong)(iVar3 + 0x25) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x25];
    awStack_10086[(ulonglong)(iVar3 + 0x26) + 0x27] =
         u__Nightless_Website_library_sessi_181c71ce0[0x26];
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62fc7;
    pcVar21 = (code *)(*pcVar15)(awStack_10086 + 0x27,0x80000000,5,0);
    if (pcVar21 == (code *)0xffffffffffffffff) goto LAB_181c637b0;
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c62fdc;
    uVar2 = (*pcVar17)(pcVar21,0);
    pcVar12 = (code *)0x0;
    local_res8[0] = 0;
    if (uVar2 - 1 < 0x1000) {
      *(undefined8 *)(&stack0xffffffffffffffe8 + lVar11) = 0;
      *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c63010;
      iVar3 = (*pcVar16)(pcVar21,auStack_11038,uVar2,local_res8);
      if ((iVar3 != 0) && (local_res8[0] == uVar2)) {
        *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c63029;
        (*pcVar18)(pcVar21);
        *(uint *)((longlong)&local_res18 + lVar11) = uVar2;
        *(undefined1 **)(&stack0x00000020 + lVar11) = auStack_11038;
        *(longlong *)(&stack0xfffffffffffffff8 + lVar11) = (longlong)local_res8 + lVar11;
        *(undefined4 *)(&stack0xfffffffffffffff0 + lVar11) = 1;
        *(undefined8 *)(&stack0xffffffffffffffe8 + lVar11) = 0;
        *(undefined8 *)((longlong)local_res8 + lVar11) = 0;
        *(undefined8 *)((longlong)&local_res10 + lVar11) = 0;
        *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c63065;
        pcVar21 = (code *)(*pcVar13)((longlong)&local_res18 + lVar11,0,0,0);
        pcVar13 = pcVar12;
        do {
          auStack_11038[(longlong)pcVar13] = 0;
          pcVar13 = pcVar13 + 1;
        } while (pcVar13 != (code *)0x1000);
        if ((int)pcVar21 == 0) goto LAB_181c637b0;
        local_res10._0_4_ = *(uint *)((longlong)local_res8 + lVar11);
        pcVar23 = *(char **)((longlong)&local_res10 + lVar11);
        pcVar13 = (code *)(ulonglong)((uint)local_res10 == 0x8a);
        if ((uint)local_res10 == 0x8a) {
          pcVar21 = pcVar12;
          if (*pcVar23 == 'N') {
            pcVar21 = pcVar13;
          }
          pcVar13 = pcVar12;
          if (pcVar23[1] == 'L') {
            pcVar13 = pcVar21;
          }
          pcVar21 = pcVar12;
          if (pcVar23[2] == 'W') {
            pcVar21 = pcVar13;
          }
          pcVar13 = pcVar12;
          if (pcVar23[3] == 'A') {
            pcVar13 = pcVar21;
          }
          pcVar21 = pcVar12;
          if (pcVar23[4] == 'U') {
            pcVar21 = pcVar13;
          }
          pcVar15 = pcVar12;
          if (pcVar23[5] == 'T') {
            pcVar15 = pcVar21;
          }
          pcVar13 = pcVar12;
          if (pcVar23[6] == '1') {
            pcVar13 = pcVar15;
          }
          if (pcVar23[7] != '\0') {
            pcVar13 = (code *)0x0;
            goto LAB_181c6375c;
          }
        }
        pcVar21 = pcVar12;
        if ((char)pcVar13 != '\0') {
          do {
            iVar3 = (int)pcVar21;
            if (((9 < (byte)(pcVar23[iVar3 + 8] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 8] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x49] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x49] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 9] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 9] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x4a] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x4a] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 10] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 10] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x4b] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x4b] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0xb] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0xb] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x4c] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x4c] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0xc] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0xc] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x4d] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x4d] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0xd] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0xd] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x4e] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x4e] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0xe] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0xe] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x4f] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x4f] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0xf] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0xf] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x50] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x50] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            uVar2 = iVar3 + 0x10;
            cVar1 = ((code *)(ulonglong)uVar2)[(longlong)pcVar23];
            if (((9 < (byte)((char)cVar1 - 0x30U)) && (5 < (byte)((char)cVar1 + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x51] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x51] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0x11] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0x11] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x52] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x52] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0x12] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0x12] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x53] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x53] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0x13] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0x13] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x54] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x54] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0x14] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0x14] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x55] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x55] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0x15] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0x15] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x56] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x56] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0x16] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0x16] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x57] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x57] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            if (((9 < (byte)(pcVar23[iVar3 + 0x17] - 0x30U)) &&
                (5 < (byte)(pcVar23[iVar3 + 0x17] + 0x9fU))) ||
               ((9 < (byte)(pcVar23[iVar3 + 0x58] - 0x30U) &&
                (5 < (byte)(pcVar23[iVar3 + 0x58] + 0x9fU))))) {
              pcVar13 = (code *)0x0;
            }
            pcVar21 = (code *)(ulonglong)uVar2;
          } while (uVar2 < 0x40);
          if ((char)pcVar13 != '\0') {
            do {
              iVar3 = (int)pcVar12;
              uVar2 = iVar3 + 8;
              pcVar12[0x181c746d0] = (code)pcVar23[uVar2];
              pcVar12[0x181c74720] = (code)pcVar23[iVar3 + 0x49];
              uVar4 = iVar3 + 9;
              (&DAT_181c746d0)[iVar3 + 1U] = pcVar23[uVar4];
              (&DAT_181c74720)[iVar3 + 1U] = pcVar23[iVar3 + 0x4a];
              uVar5 = iVar3 + 10;
              (&DAT_181c746d0)[iVar3 + 2U] = pcVar23[uVar5];
              (&DAT_181c74720)[iVar3 + 2U] = pcVar23[iVar3 + 0x4b];
              uVar6 = iVar3 + 0xb;
              (&DAT_181c746d0)[iVar3 + 3U] = pcVar23[uVar6];
              (&DAT_181c74720)[iVar3 + 3U] = pcVar23[iVar3 + 0x4c];
              uVar7 = iVar3 + 0xc;
              (&DAT_181c746d0)[iVar3 + 4U] = pcVar23[uVar7];
              (&DAT_181c74720)[iVar3 + 4U] = pcVar23[iVar3 + 0x4d];
              uVar8 = iVar3 + 0xd;
              (&DAT_181c746d0)[iVar3 + 5U] = pcVar23[uVar8];
              (&DAT_181c74720)[iVar3 + 5U] = pcVar23[iVar3 + 0x4e];
              uVar9 = iVar3 + 0xe;
              (&DAT_181c746d0)[iVar3 + 6U] = pcVar23[uVar9];
              (&DAT_181c74720)[iVar3 + 6U] = pcVar23[iVar3 + 0x4f];
              uVar10 = iVar3 + 0xf;
              (&DAT_181c746d0)[iVar3 + 7U] = pcVar23[uVar10];
              (&DAT_181c74720)[iVar3 + 7U] = pcVar23[iVar3 + 0x50];
              uVar24 = iVar3 + 0x10;
              (&DAT_181c746d0)[uVar2] = pcVar23[uVar24];
              (&DAT_181c74720)[uVar2] = pcVar23[iVar3 + 0x51];
              (&DAT_181c746d0)[uVar4] = pcVar23[iVar3 + 0x11];
              (&DAT_181c74720)[uVar4] = pcVar23[iVar3 + 0x52];
              (&DAT_181c746d0)[uVar5] = pcVar23[iVar3 + 0x12];
              (&DAT_181c74720)[uVar5] = pcVar23[iVar3 + 0x53];
              (&DAT_181c746d0)[uVar6] = pcVar23[iVar3 + 0x13];
              (&DAT_181c74720)[uVar6] = pcVar23[iVar3 + 0x54];
              (&DAT_181c746d0)[uVar7] = pcVar23[iVar3 + 0x14];
              (&DAT_181c74720)[uVar7] = pcVar23[iVar3 + 0x55];
              (&DAT_181c746d0)[uVar8] = pcVar23[iVar3 + 0x15];
              (&DAT_181c74720)[uVar8] = pcVar23[iVar3 + 0x56];
              (&DAT_181c746d0)[uVar9] = pcVar23[iVar3 + 0x16];
              (&DAT_181c74720)[uVar9] = pcVar23[iVar3 + 0x57];
              (&DAT_181c746d0)[uVar10] = pcVar23[iVar3 + 0x17];
              pcVar12 = (code *)(ulonglong)uVar24;
              (&DAT_181c74720)[uVar10] = pcVar23[iVar3 + 0x58];
            } while (uVar24 < 0x40);
            DAT_181c74760 = 0;
            DAT_181c74710 = 0;
            _DAT_181c74768 = 0x36323032;
            _DAT_181c7476c = 0x39323131;
            _DAT_181c74770 = 0x3130;
            DAT_181c74772 = 0;
          }
        }
LAB_181c6375c:
        uVar22 = 0;
        if ((uint)local_res10 != 0) {
          do {
            uVar2 = (int)uVar22 + 1;
            pcVar23[uVar22] = '\0';
            uVar22 = (ulonglong)uVar2;
          } while (uVar2 < (uint)local_res10);
          pcVar23 = *(char **)((longlong)&local_res10 + lVar11);
        }
        *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c63788;
        (*local_res18)(pcVar23);
        return pcVar13;
      }
    }
    *(undefined8 *)((longlong)&uStack_40 + lVar11) = 0x181c63793;
    (*pcVar18)(pcVar21);
    pcVar21 = pcVar12;
    do {
      auStack_11038[(longlong)pcVar21] = 0;
      pcVar21 = pcVar21 + 1;
    } while (pcVar21 != (code *)0x1000);
  }
LAB_181c637b0:
  return (code *)((ulonglong)pcVar21 & 0xffffffffffffff00);
}

