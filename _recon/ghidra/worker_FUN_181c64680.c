
undefined8 FUN_181c64680(void)

{
  code cVar1;
  longlong *plVar2;
  longlong *plVar3;
  char cVar4;
  uint uVar5;
  int iVar6;
  code *pcVar7;
  code *pcVar8;
  code *pcVar9;
  longlong *plVar10;
  uint uVar11;
  longlong lVar12;
  char *pcVar13;
  code *pcVar14;
  char *pcVar15;
  code *pcVar16;
  bool bVar17;
  longlong *local_res10 [3];
  undefined1 local_298 [80];
  ushort local_248 [260];
  
  cVar4 = FUN_181c65bc0(local_298);
  if (cVar4 == '\0') {
    DAT_181c748b8 = s_Market_connection_unavailable_181c71d30;
    return 1;
  }
  lVar12 = 0x180000000;
  if (DAT_181c74028 != 0) {
    lVar12 = DAT_181c74028;
  }
  pcVar16 = (code *)0x0;
  pcVar9 = DAT_181c74e68;
  if (DAT_181c74e68 == (code *)0x0) {
    pcVar7 = (code *)(**(code **)(lVar12 + 0x56b180))(s_kernel32_dll_181c715d0);
    pcVar9 = pcVar16;
    if (pcVar7 != (code *)0x0) {
      pcVar8 = (code *)0x0;
      LOCK();
      bVar17 = DAT_181c74e68 != (code *)0x0;
      pcVar9 = pcVar7;
      if (bVar17) {
        pcVar8 = DAT_181c74e68;
        pcVar9 = DAT_181c74e68;
      }
      DAT_181c74e68 = pcVar9;
      UNLOCK();
      pcVar9 = pcVar7;
      if (bVar17) {
        pcVar9 = pcVar8;
      }
    }
    pcVar7 = pcVar16;
    if (pcVar9 == (code *)0x0) goto LAB_181c64735;
  }
  pcVar7 = (code *)(**(code **)(lVar12 + 0x56b1b0))(pcVar9,s_WaitForSingleObject_181c71d50);
LAB_181c64735:
  do {
    while ((DAT_181c746d0 == '\0' && (cVar4 = FUN_181c62910(), cVar4 == '\0'))) {
      DAT_181c748b8 = s_Open_the_website_launcher_to_aut_181c71d68;
      (*pcVar7)(DAT_181c748a0);
    }
    LOCK();
    bVar17 = DAT_181c74824 == 1;
    if (bVar17) {
      DAT_181c74824 = 2;
    }
    UNLOCK();
    pcVar13 = (char *)pcVar16;
    if (bVar17) {
      FUN_181c6ced0(local_248,0,0x200);
      pcVar9 = pcVar16;
      do {
        pcVar8 = pcVar9;
        if (999 < (uint)pcVar9) break;
        pcVar8 = (code *)(ulonglong)((uint)pcVar9 + 1);
        local_248[(longlong)pcVar9] = (ushort)(byte)pcVar9[0x181c71da0];
        pcVar9 = pcVar8;
      } while (pcVar8[0x181c71da0] != (code)0x0);
      local_248[(longlong)pcVar8] = 0;
      pcVar9 = pcVar16;
      cVar1 = DAT_181c74830;
      while ((uVar5 = (uint)pcVar8, cVar1 != (code)0x0 && (uVar5 < 1000))) {
        pcVar14 = (code *)(ulonglong)((int)pcVar9 + 1);
        local_248[(longlong)pcVar8] = (ushort)(byte)pcVar9[0x181c74830];
        cVar1 = pcVar14[0x181c74830];
        pcVar9 = pcVar14;
        pcVar8 = (code *)(ulonglong)(uVar5 + 1);
      }
      bVar17 = DAT_181c74898 != 2;
      local_248[(longlong)pcVar8] = 0;
      if (bVar17) {
        pcVar15 = s__enabled_0_181c71dd8;
        if (DAT_181c74898 == 1) {
          pcVar15 = s__enabled_1_181c71dc8;
        }
        cVar4 = *pcVar15;
        pcVar9 = (code *)0x0;
        goto joined_r0x000181c6482a;
      }
      pcVar15 = s__action_remove_181c71db8;
      pcVar9 = pcVar16;
      do {
        uVar5 = (uint)pcVar8;
        if (999 < uVar5) break;
        pcVar14 = (code *)(ulonglong)((int)pcVar9 + 1);
        uVar5 = uVar5 + 1;
        local_248[(longlong)pcVar8] = (ushort)(byte)pcVar15[(longlong)pcVar9];
        cVar4 = pcVar15[(longlong)pcVar14];
        pcVar9 = pcVar14;
        pcVar8 = (code *)(ulonglong)uVar5;
joined_r0x000181c6482a:
      } while (cVar4 != '\0');
      local_248[uVar5] = 0;
      iVar6 = FUN_181c63b40(local_298,u_POST_181c71de8,local_248,0);
      if ((iVar6 != 200) && (pcVar13 = s_Market_selection_could_not_be_sa_181c71e20, !bVar17)) {
        pcVar13 = s_Market_item_could_not_be_deleted_181c71df8;
      }
      DAT_181c74780 = 0;
      LOCK();
      DAT_181c74824 = 0;
      UNLOCK();
    }
    local_res10[0] = (longlong *)0x0;
    iVar6 = FUN_181c63b40(local_298,&DAT_181c71e80,u__api_extensions_format_wire_181c71e48,
                          local_res10);
    plVar3 = DAT_181c746c8;
    if (local_res10[0] == (longlong *)0x0) {
      if ((iVar6 - 0x191U & 0xfffffffd) == 0) {
        plVar10 = (longlong *)FUN_181c61a10(0x17c18);
        plVar3 = DAT_181c746c8;
        if (plVar10 != (longlong *)0x0) {
          *plVar10 = 0;
          *(undefined4 *)(plVar10 + 1) = 0;
          *(undefined4 *)(plVar10 + 2) = 0;
          plVar2 = DAT_181c746c8;
          LOCK();
          UNLOCK();
          plVar3 = plVar10;
          if (DAT_181c746c8 != (longlong *)0x0) {
            lVar12 = *DAT_181c746c8;
            pcVar9 = pcVar16;
            if (lVar12 != 0) {
              uVar5 = *(uint *)(DAT_181c746c8 + 1);
              pcVar8 = pcVar16;
              DAT_181c746c8 = plVar10;
              if (uVar5 != 0) {
                do {
                  uVar11 = (int)pcVar8 + 1;
                  pcVar8[lVar12] = (code)0x0;
                  pcVar8 = (code *)(ulonglong)uVar11;
                } while (uVar11 < uVar5);
              }
              FUN_181c61b00(*plVar2);
              plVar10 = DAT_181c746c8;
            }
            do {
              DAT_181c746c8 = plVar10;
              pcVar9[(longlong)plVar2] = (code)0x0;
              pcVar9 = pcVar9 + 1;
              plVar10 = DAT_181c746c8;
            } while (pcVar9 != (code *)0x17c18);
            FUN_181c61b00(plVar2);
            plVar3 = DAT_181c746c8;
          }
        }
        DAT_181c746c8 = plVar3;
        DAT_181c74780 = 0;
        pcVar9 = pcVar16;
        do {
          pcVar9[0x181c746d0] = (code)0x0;
          pcVar9 = pcVar9 + 1;
        } while (pcVar9 != (code *)0x41);
        DAT_181c748b8 = s_Website_session_expired_or_subsc_181c71ea8;
      }
      else if (iVar6 != 0x130) {
        DAT_181c74780 = 0;
        DAT_181c748b8 = s_Market_unavailable__check_the_we_181c71ee0;
      }
    }
    else {
      LOCK();
      DAT_181c746c8 = local_res10[0];
      UNLOCK();
      if (plVar3 != (longlong *)0x0) {
        lVar12 = *plVar3;
        pcVar9 = pcVar16;
        if (lVar12 != 0) {
          uVar5 = *(uint *)(plVar3 + 1);
          pcVar8 = pcVar16;
          if (uVar5 != 0) {
            do {
              uVar11 = (int)pcVar8 + 1;
              pcVar8[lVar12] = (code)0x0;
              pcVar8 = (code *)(ulonglong)uVar11;
            } while (uVar11 < uVar5);
          }
          FUN_181c61b00(*plVar3);
        }
        do {
          pcVar9[(longlong)plVar3] = (code)0x0;
          pcVar9 = pcVar9 + 1;
        } while (pcVar9 != (code *)0x17c18);
        FUN_181c61b00(plVar3);
      }
      DAT_181c748b8 = s_Website_library_connected_181c71e88;
    }
    if (((code *)pcVar13 != (code *)0x0) && ((iVar6 - 0x191U & 0xfffffffd) != 0)) {
      DAT_181c748b8 = pcVar13;
    }
    (*pcVar7)(DAT_181c748a0);
  } while( true );
}

