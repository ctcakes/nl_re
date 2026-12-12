
int NLUpdateProfile(longlong param_1)

{
  code cVar1;
  code cVar2;
  char cVar3;
  byte bVar4;
  uint uVar5;
  int iVar6;
  ulonglong uVar7;
  code *pcVar8;
  code *pcVar9;
  code *pcVar10;
  longlong lVar11;
  code *pcVar12;
  ulonglong uVar13;
  longlong lVar14;
  bool bVar15;
  
                    /* 0x1c69130  178  NLUpdateProfile */
  uVar5 = *(uint *)(param_1 + 0xc);
  *(uint *)(param_1 + 0xc) = uVar5 & 0xfffffeff;
  lVar11 = 0x180000000;
  if (DAT_181c74028 != 0) {
    lVar11 = DAT_181c74028;
  }
  iVar6 = (*(code *)(lVar11 + 0x11c2000))();
  *(uint *)(param_1 + 0xc) = uVar5;
  if ((iVar6 != 0) || ((uVar5 >> 8 & 1) == 0)) {
    return iVar6;
  }
  LOCK();
  bVar15 = DAT_181c74820 == 0;
  if (bVar15) {
    DAT_181c74820 = 1;
  }
  UNLOCK();
  if (!bVar15) {
    return 0;
  }
  pcVar12 = (code *)0x0;
  pcVar8 = pcVar12;
  if (*(longlong *)(param_1 + 0x8120) != 0x3230544b4d4c4e) {
    DAT_181c74820 = 0;
    return 0xd;
  }
  do {
    iVar6 = (int)pcVar8;
    cVar1 = *(code *)(param_1 + 0x8120 + (ulonglong)(iVar6 + 8));
    if ((9 < (byte)((char)cVar1 - 0x30U)) && (5 < (byte)((char)cVar1 + 0x9fU))) {
      DAT_181c74820 = 0;
      return 0xd;
    }
    cVar2 = *(code *)(param_1 + 0x8120 + (ulonglong)(iVar6 + 0x49));
    if ((9 < (byte)((char)cVar2 - 0x30U)) && (5 < (byte)((char)cVar2 + 0x9fU))) {
      DAT_181c74820 = 0;
      return 0xd;
    }
    pcVar8[0x181c746d0] = cVar1;
    pcVar8[0x181c74720] = cVar2;
    pcVar8 = (code *)(ulonglong)(iVar6 + 1U);
  } while (iVar6 + 1U < 0x40);
  DAT_181c74760 = 0;
  uVar13 = 0;
  DAT_181c74710 = 0;
  do {
    iVar6 = (int)uVar13;
    cVar3 = *(char *)(param_1 + 0x8120 + (ulonglong)(iVar6 + 0x8a));
    uVar7 = uVar13;
    pcVar8 = pcVar12;
    if (9 < (byte)(cVar3 - 0x30U)) {
LAB_181c6931e:
      (&DAT_181c74768)[uVar7] = 0;
      if ((int)uVar7 == 0) {
        DAT_181c74820 = 0;
        return 0xd;
      }
      goto LAB_181c69333;
    }
    (&DAT_181c74768)[uVar13] = cVar3;
    bVar4 = *(byte *)(param_1 + 0x8120 + (ulonglong)(iVar6 + 0x8b));
    uVar7 = (ulonglong)(iVar6 + 1);
    if ((bVar4 < 0x30) || (0x39 < bVar4)) goto LAB_181c6931e;
    (&DAT_181c74768)[uVar7] = bVar4;
    bVar4 = *(byte *)(param_1 + 0x8120 + (ulonglong)(iVar6 + 0x8c));
    uVar7 = (ulonglong)(iVar6 + 2);
    if ((bVar4 < 0x30) || (0x39 < bVar4)) goto LAB_181c6931e;
    (&DAT_181c74768)[uVar7] = bVar4;
    bVar4 = *(byte *)(param_1 + 0x8120 + (ulonglong)(iVar6 + 0x8d));
    uVar7 = (ulonglong)(iVar6 + 3);
    if ((bVar4 < 0x30) || (0x39 < bVar4)) goto LAB_181c6931e;
    (&DAT_181c74768)[uVar7] = bVar4;
    bVar4 = *(byte *)(param_1 + 0x8120 + (ulonglong)(iVar6 + 0x8e));
    uVar7 = (ulonglong)(iVar6 + 4);
    if ((bVar4 < 0x30) || (0x39 < bVar4)) goto LAB_181c6931e;
    uVar13 = (ulonglong)(iVar6 + 5U);
    (&DAT_181c74768)[uVar7] = bVar4;
  } while (iVar6 + 5U < 0xf);
  (&DAT_181c74768)[uVar13] = 0;
LAB_181c69333:
  do {
    pcVar8[param_1 + 0x8128] = (code)0x0;
    pcVar8 = pcVar8 + 1;
  } while (pcVar8 != (code *)0x92);
  lVar11 = DAT_181c74028;
  if (DAT_181c74028 == 0) {
    lVar11 = 0x180000000;
  }
  pcVar8 = DAT_181c74e68;
  if (DAT_181c74e68 == (code *)0x0) {
    pcVar9 = (code *)(**(code **)(lVar11 + 0x56b180))(s_kernel32_dll_181c715d0);
    pcVar8 = pcVar12;
    if (pcVar9 != (code *)0x0) {
      pcVar10 = (code *)0x0;
      LOCK();
      bVar15 = DAT_181c74e68 != (code *)0x0;
      pcVar8 = pcVar9;
      if (bVar15) {
        pcVar10 = DAT_181c74e68;
        pcVar8 = DAT_181c74e68;
      }
      DAT_181c74e68 = pcVar8;
      UNLOCK();
      pcVar8 = pcVar9;
      if (bVar15) {
        pcVar8 = pcVar10;
      }
    }
    pcVar9 = pcVar12;
    if (pcVar8 != (code *)0x0) goto LAB_181c69399;
  }
  else {
LAB_181c69399:
    pcVar9 = (code *)(**(code **)(lVar11 + 0x56b1b0))(pcVar8,s_CreateEventW_181c71f20);
  }
  DAT_181c748a0 = (*pcVar9)(0,0,0,0);
  if (DAT_181c748a0 == 0) {
    DAT_181c74820 = 0;
    return 8;
  }
  lVar11 = DAT_181c74028;
  if (DAT_181c74028 == 0) {
    lVar11 = 0x180000000;
  }
  pcVar8 = DAT_181c74e68;
  if (DAT_181c74e68 == (code *)0x0) {
    pcVar9 = (code *)(**(code **)(lVar11 + 0x56b180))(s_kernel32_dll_181c715d0);
    pcVar8 = pcVar12;
    if (pcVar9 != (code *)0x0) {
      pcVar10 = (code *)0x0;
      LOCK();
      bVar15 = DAT_181c74e68 != (code *)0x0;
      pcVar8 = pcVar9;
      if (bVar15) {
        pcVar10 = DAT_181c74e68;
        pcVar8 = DAT_181c74e68;
      }
      DAT_181c74e68 = pcVar8;
      UNLOCK();
      pcVar8 = pcVar9;
      if (bVar15) {
        pcVar8 = pcVar10;
      }
    }
    pcVar9 = pcVar12;
    if (pcVar8 != (code *)0x0) goto LAB_181c6941a;
  }
  else {
LAB_181c6941a:
    pcVar9 = (code *)(**(code **)(lVar11 + 0x56b1b0))(pcVar8,s_CreateThread_181c71f30);
  }
  lVar11 = (*pcVar9)(0,0,FUN_181c64680,0,0,0);
  if (lVar11 == 0) {
    DAT_181c74820 = 0;
    return 8;
  }
  lVar14 = DAT_181c74028;
  if (DAT_181c74028 == 0) {
    lVar14 = 0x180000000;
  }
  pcVar8 = DAT_181c74e68;
  if (DAT_181c74e68 == (code *)0x0) {
    pcVar9 = (code *)(**(code **)(lVar14 + 0x56b180))(s_kernel32_dll_181c715d0);
    pcVar8 = pcVar12;
    if (pcVar9 != (code *)0x0) {
      pcVar10 = (code *)0x0;
      LOCK();
      bVar15 = DAT_181c74e68 != (code *)0x0;
      pcVar8 = pcVar9;
      if (bVar15) {
        pcVar10 = DAT_181c74e68;
        pcVar8 = DAT_181c74e68;
      }
      DAT_181c74e68 = pcVar8;
      UNLOCK();
      pcVar8 = pcVar9;
      if (bVar15) {
        pcVar8 = pcVar10;
      }
    }
    if (pcVar8 == (code *)0x0) goto LAB_181c694aa;
  }
  pcVar12 = (code *)(**(code **)(lVar14 + 0x56b1b0))(pcVar8,s_CloseHandle_181c71700);
LAB_181c694aa:
  (*pcVar12)(lVar11);
  DAT_181c748b8 = s_Connecting_website_library____181c720f8;
  return 0;
}

