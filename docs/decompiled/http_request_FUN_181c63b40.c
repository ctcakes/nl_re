
/* WARNING: Type propagation algorithm not settling */

int FUN_181c63b40(undefined8 *param_1,undefined8 param_2,undefined8 param_3,longlong *param_4)

{
  short sVar1;
  char cVar2;
  int iVar3;
  longlong lVar4;
  longlong lVar5;
  longlong lVar6;
  longlong *plVar7;
  longlong lVar8;
  uint uVar9;
  ulonglong uVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  ulonglong uVar13;
  uint uVar14;
  ulonglong uVar15;
  uint local_res8 [2];
  ulonglong in_stack_fffffffffffff6f8;
  ulonglong uVar16;
  ulonglong in_stack_fffffffffffff700;
  undefined8 in_stack_fffffffffffff708;
  undefined4 uVar17;
  int local_8e8;
  int local_8e4 [3];
  longlong local_8d8;
  ushort local_8c8 [1104];
  
  uVar17 = (undefined4)((ulonglong)in_stack_fffffffffffff708 >> 0x20);
  lVar6 = 0;
  uVar16 = in_stack_fffffffffffff6f8 & 0xffffffff00000000;
  lVar4 = (*(code *)*param_1)(u_Nightless_Market_2_181c71ba8,4,0,0,uVar16);
  if (lVar4 == 0) {
    return 0;
  }
  uVar16 = CONCAT44((int)(uVar16 >> 0x20),15000);
  local_8d8 = lVar4;
  (*(code *)param_1[8])(lVar4,8000,8000,8000,uVar16);
  lVar5 = (*(code *)param_1[1])(lVar4,u_neverlose_cc_181c71bd0,0x1bb,0);
  if (lVar5 != 0) {
    in_stack_fffffffffffff700 = 0;
    uVar16 = 0;
    lVar6 = (*(code *)param_1[2])(lVar5,param_2,param_3,0,0,0,CONCAT44(uVar17,0x800000));
  }
  uVar15 = 0;
  uVar14 = 0;
  local_8e8 = 0;
  if (lVar6 == 0) goto LAB_181c64077;
  local_8e4[1] = 0;
  (*(code *)param_1[9])(lVar6,0x58,local_8e4 + 1,4);
  FUN_181c6ced0(local_8c8,0,0x898);
  uVar13 = uVar15;
  do {
    uVar12 = uVar13;
    if (999 < (uint)uVar13) break;
    uVar12 = (ulonglong)((uint)uVar13 + 1);
    cVar2 = s_Authorization__Bearer_181c71bf0[uVar12];
    local_8c8[uVar13] = (ushort)(byte)s_Authorization__Bearer_181c71bf0[uVar13];
    uVar13 = uVar12;
  } while (cVar2 != '\0');
  local_8c8[uVar12] = 0;
  uVar13 = uVar15;
  cVar2 = DAT_181c746d0;
  for (; (cVar2 != '\0' && ((uint)uVar12 < 1000)); uVar12 = (ulonglong)((uint)uVar12 + 1)) {
    uVar10 = (ulonglong)((int)uVar13 + 1);
    cVar2 = (&DAT_181c746d0)[uVar10];
    local_8c8[uVar12] = (ushort)(byte)(&DAT_181c746d0)[uVar13];
    uVar13 = uVar10;
  }
  local_8c8[uVar12] = 0;
  uVar13 = uVar15;
  do {
    uVar10 = uVar12;
    if (999 < (uint)uVar12) break;
    uVar11 = (ulonglong)((int)uVar13 + 1);
    uVar10 = (ulonglong)((uint)uVar12 + 1);
    cVar2 = s_X_Nightless_Device__181c71c08[uVar11];
    local_8c8[uVar12] = (ushort)(byte)s_X_Nightless_Device__181c71c08[uVar13];
    uVar13 = uVar11;
    uVar12 = uVar10;
  } while (cVar2 != '\0');
  local_8c8[uVar10] = 0;
  uVar13 = uVar15;
  cVar2 = DAT_181c74720;
  for (; (cVar2 != '\0' && ((uint)uVar10 < 1000)); uVar10 = (ulonglong)((uint)uVar10 + 1)) {
    uVar12 = (ulonglong)((int)uVar13 + 1);
    cVar2 = (&DAT_181c74720)[uVar12];
    local_8c8[uVar10] = (ushort)(byte)(&DAT_181c74720)[uVar13];
    uVar13 = uVar12;
  }
  local_8c8[uVar10] = 0;
  uVar13 = uVar15;
  do {
    uVar12 = uVar10;
    if (999 < (uint)uVar10) break;
    uVar11 = (ulonglong)((int)uVar13 + 1);
    uVar12 = (ulonglong)((uint)uVar10 + 1);
    cVar2 = s_X_Nightless_Build__181c71c20[uVar11];
    local_8c8[uVar10] = (ushort)(byte)s_X_Nightless_Build__181c71c20[uVar13];
    uVar13 = uVar11;
    uVar10 = uVar12;
  } while (cVar2 != '\0');
  local_8c8[uVar12] = 0;
  uVar13 = uVar15;
  cVar2 = DAT_181c74768;
  for (; (cVar2 != '\0' && ((uint)uVar12 < 1000)); uVar12 = (ulonglong)((uint)uVar12 + 1)) {
    uVar10 = (ulonglong)((int)uVar13 + 1);
    cVar2 = (&DAT_181c74768)[uVar10];
    local_8c8[uVar12] = (ushort)(byte)(&DAT_181c74768)[uVar13];
    uVar13 = uVar10;
  }
  local_8c8[uVar12] = 0;
  uVar13 = uVar15;
  do {
    uVar10 = uVar12;
    if (999 < (uint)uVar12) break;
    uVar11 = (ulonglong)((int)uVar13 + 1);
    uVar10 = (ulonglong)((uint)uVar12 + 1);
    cVar2 = (&DAT_181c71c38)[uVar11];
    local_8c8[uVar12] = (ushort)(byte)(&DAT_181c71c38)[uVar13];
    uVar13 = uVar11;
    uVar12 = uVar10;
  } while (cVar2 != '\0');
  local_8c8[uVar10] = 0;
  if ((param_4 != (longlong *)0x0) && (uVar13 = uVar15, DAT_181c74780 != 0)) {
    do {
      uVar12 = uVar10;
      if (999 < (uint)uVar10) break;
      uVar11 = (ulonglong)((int)uVar13 + 1);
      uVar12 = (ulonglong)((uint)uVar10 + 1);
      cVar2 = s_If_None_Match__181c71c40[uVar11];
      local_8c8[uVar10] = (ushort)(byte)s_If_None_Match__181c71c40[uVar13];
      uVar13 = uVar11;
      uVar10 = uVar12;
    } while (cVar2 != '\0');
    local_8c8[uVar12] = 0;
    uVar13 = uVar15;
    sVar1 = DAT_181c74780;
    for (; (uVar11 = uVar15, sVar1 != 0 && ((uint)uVar12 < 1000));
        uVar12 = (ulonglong)((uint)uVar12 + 1)) {
      uVar10 = (ulonglong)((int)uVar13 + 1);
      sVar1 = (&DAT_181c74780)[uVar10];
      local_8c8[uVar12] = (&DAT_181c74780)[uVar13];
      uVar13 = uVar10;
    }
    do {
      uVar10 = uVar12;
      if (999 < (uint)uVar12) break;
      uVar13 = (ulonglong)((int)uVar11 + 1);
      uVar10 = (ulonglong)((uint)uVar12 + 1);
      cVar2 = (&DAT_181c71c38)[uVar13];
      local_8c8[uVar12] = (ushort)(byte)(&DAT_181c71c38)[uVar11];
      uVar11 = uVar13;
      uVar12 = uVar10;
    } while (cVar2 != '\0');
    local_8c8[uVar10] = 0;
  }
  iVar3 = (*(code *)param_1[3])
                    (lVar6,local_8c8,uVar10,0,uVar16 & 0xffffffff00000000,
                     in_stack_fffffffffffff700 & 0xffffffff00000000,0);
  if ((iVar3 != 0) && (iVar3 = (*(code *)param_1[4])(lVar6,0), iVar3 != 0)) {
    local_8e4[2] = 4;
    iVar3 = (*(code *)param_1[5])(lVar6,0x20000013,0,&local_8e8,local_8e4 + 2,0);
    if (iVar3 == 0) {
      local_8e8 = 0;
    }
    else if ((local_8e8 == 200) && (param_4 != (longlong *)0x0)) {
      plVar7 = (longlong *)FUN_181c61a10(0x17c18);
      lVar4 = FUN_181c61a10(0x2000000);
      if (plVar7 == (longlong *)0x0) {
        if (lVar4 != 0) {
LAB_181c64027:
          if (uVar14 != 0) {
LAB_181c6402b:
            uVar16 = 0;
            do {
              *(undefined1 *)(uVar16 + lVar4) = 0;
              uVar9 = (int)uVar16 + 1;
              uVar16 = (ulonglong)uVar9;
            } while (uVar9 < uVar14);
          }
          FUN_181c61b00(lVar4);
        }
      }
      else if (lVar4 != 0) {
        while( true ) {
          local_8e4[0] = 0;
          uVar14 = (uint)uVar15;
          if (uVar14 == 0x2000000) break;
          iVar3 = (*(code *)param_1[6])(lVar6,uVar15 + lVar4,0x2000000 - uVar14);
          if (iVar3 == 0) goto LAB_181c64027;
          if (local_8e4[0] == 0) goto LAB_181c63fc1;
          uVar15 = (ulonglong)(uVar14 + local_8e4[0]);
        }
        local_res8[0] = local_res8[0] & 0xffffff00;
        iVar3 = (*(code *)param_1[6])(lVar6,local_res8,1,local_8e4);
        if ((iVar3 == 0) || (local_8e4[0] != 0)) goto LAB_181c6402b;
LAB_181c63fc1:
        cVar2 = FUN_1820283f0(lVar4,uVar15,plVar7 + 2);
        if (cVar2 == '\0') goto LAB_181c64027;
        *(uint *)(plVar7 + 1) = uVar14;
        *plVar7 = lVar4;
        *param_4 = (longlong)plVar7;
        local_res8[0] = 0xa0;
        iVar3 = (*(code *)param_1[5])(lVar6,0x36,0,&DAT_181c74780,local_res8,0);
        lVar4 = local_8d8;
        if (iVar3 == 0) {
          DAT_181c74780 = 0;
        }
        goto LAB_181c64059;
      }
      FUN_181c61b00(plVar7);
      local_8e8 = 0x1f6;
      lVar4 = local_8d8;
    }
  }
LAB_181c64059:
  lVar8 = 0;
  do {
    *(undefined1 *)((longlong)local_8c8 + lVar8) = 0;
    lVar8 = lVar8 + 1;
  } while (lVar8 != 0x898);
  (*(code *)param_1[7])(lVar6);
LAB_181c64077:
  if (lVar5 != 0) {
    (*(code *)param_1[7])(lVar5);
  }
  (*(code *)param_1[7])(lVar4);
  return local_8e8;
}

