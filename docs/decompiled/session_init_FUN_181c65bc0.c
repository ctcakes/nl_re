
undefined8 FUN_181c65bc0(longlong *param_1)

{
  longlong lVar1;
  longlong lVar2;
  code *pcVar3;
  longlong lVar4;
  longlong lVar5;
  bool bVar6;
  
  lVar4 = 0x180000000;
  if (DAT_181c74028 != 0) {
    lVar4 = DAT_181c74028;
  }
  lVar5 = DAT_181c74e68;
  if (DAT_181c74e68 == 0) {
    lVar1 = (**(code **)(lVar4 + 0x56b180))(s_kernel32_dll_181c715d0);
    lVar5 = 0;
    if (lVar1 != 0) {
      lVar2 = 0;
      LOCK();
      bVar6 = DAT_181c74e68 != 0;
      lVar5 = lVar1;
      if (bVar6) {
        lVar2 = DAT_181c74e68;
        lVar5 = DAT_181c74e68;
      }
      DAT_181c74e68 = lVar5;
      UNLOCK();
      lVar5 = lVar1;
      if (bVar6) {
        lVar5 = lVar2;
      }
    }
    if (lVar5 == 0) {
      return 0;
    }
  }
  pcVar3 = (code *)(**(code **)(lVar4 + 0x56b1b0))(lVar5,s_LoadLibraryW_181c715e0);
  if ((pcVar3 != (code *)0x0) && (lVar4 = (*pcVar3)(u_winhttp_dll_181c71aa8), lVar4 != 0)) {
    lVar4 = 0x180000000;
    if (DAT_181c74028 != 0) {
      lVar4 = DAT_181c74028;
    }
    lVar4 = (**(code **)(lVar4 + 0x56b180))(s_winhttp_dll_181c71ac0);
    if (lVar4 == 0) {
      *param_1 = 0;
    }
    else {
      lVar5 = 0x180000000;
      lVar1 = lVar5;
      if (DAT_181c74028 != 0) {
        lVar1 = DAT_181c74028;
      }
      lVar4 = (**(code **)(lVar1 + 0x56b1b0))(lVar4,s_WinHttpOpen_181c71ad0);
      *param_1 = lVar4;
      if (lVar4 != 0) {
        lVar4 = lVar5;
        if (DAT_181c74028 != 0) {
          lVar4 = DAT_181c74028;
        }
        lVar4 = (**(code **)(lVar4 + 0x56b180))(s_winhttp_dll_181c71ac0);
        if (lVar4 == 0) {
          param_1[1] = 0;
          return 0;
        }
        lVar1 = lVar5;
        if (DAT_181c74028 != 0) {
          lVar1 = DAT_181c74028;
        }
        lVar4 = (**(code **)(lVar1 + 0x56b1b0))(lVar4,s_WinHttpConnect_181c71ae0);
        param_1[1] = lVar4;
        if (lVar4 != 0) {
          lVar4 = lVar5;
          if (DAT_181c74028 != 0) {
            lVar4 = DAT_181c74028;
          }
          lVar4 = (**(code **)(lVar4 + 0x56b180))(s_winhttp_dll_181c71ac0);
          if (lVar4 == 0) {
            param_1[2] = 0;
            return 0;
          }
          lVar1 = lVar5;
          if (DAT_181c74028 != 0) {
            lVar1 = DAT_181c74028;
          }
          lVar4 = (**(code **)(lVar1 + 0x56b1b0))(lVar4,s_WinHttpOpenRequest_181c71af0);
          param_1[2] = lVar4;
          if (lVar4 != 0) {
            lVar4 = lVar5;
            if (DAT_181c74028 != 0) {
              lVar4 = DAT_181c74028;
            }
            lVar4 = (**(code **)(lVar4 + 0x56b180))(s_winhttp_dll_181c71ac0);
            if (lVar4 == 0) {
              param_1[3] = 0;
              return 0;
            }
            lVar1 = lVar5;
            if (DAT_181c74028 != 0) {
              lVar1 = DAT_181c74028;
            }
            lVar4 = (**(code **)(lVar1 + 0x56b1b0))(lVar4,s_WinHttpSendRequest_181c71b08);
            param_1[3] = lVar4;
            if (lVar4 != 0) {
              lVar4 = lVar5;
              if (DAT_181c74028 != 0) {
                lVar4 = DAT_181c74028;
              }
              lVar4 = (**(code **)(lVar4 + 0x56b180))(s_winhttp_dll_181c71ac0);
              if (lVar4 == 0) {
                param_1[4] = 0;
                return 0;
              }
              lVar1 = lVar5;
              if (DAT_181c74028 != 0) {
                lVar1 = DAT_181c74028;
              }
              lVar4 = (**(code **)(lVar1 + 0x56b1b0))(lVar4,s_WinHttpReceiveResponse_181c71b20);
              param_1[4] = lVar4;
              if (lVar4 != 0) {
                lVar4 = lVar5;
                if (DAT_181c74028 != 0) {
                  lVar4 = DAT_181c74028;
                }
                lVar4 = (**(code **)(lVar4 + 0x56b180))(s_winhttp_dll_181c71ac0);
                if (lVar4 == 0) {
                  param_1[5] = 0;
                  return 0;
                }
                lVar1 = lVar5;
                if (DAT_181c74028 != 0) {
                  lVar1 = DAT_181c74028;
                }
                lVar4 = (**(code **)(lVar1 + 0x56b1b0))(lVar4,s_WinHttpQueryHeaders_181c71b38);
                param_1[5] = lVar4;
                if (lVar4 != 0) {
                  lVar4 = lVar5;
                  if (DAT_181c74028 != 0) {
                    lVar4 = DAT_181c74028;
                  }
                  lVar4 = (**(code **)(lVar4 + 0x56b180))(s_winhttp_dll_181c71ac0);
                  if (lVar4 == 0) {
                    param_1[6] = 0;
                    return 0;
                  }
                  lVar1 = lVar5;
                  if (DAT_181c74028 != 0) {
                    lVar1 = DAT_181c74028;
                  }
                  lVar4 = (**(code **)(lVar1 + 0x56b1b0))(lVar4,s_WinHttpReadData_181c71b50);
                  param_1[6] = lVar4;
                  if (lVar4 != 0) {
                    lVar4 = lVar5;
                    if (DAT_181c74028 != 0) {
                      lVar4 = DAT_181c74028;
                    }
                    lVar4 = (**(code **)(lVar4 + 0x56b180))(s_winhttp_dll_181c71ac0);
                    if (lVar4 == 0) {
                      param_1[7] = 0;
                      return 0;
                    }
                    lVar1 = lVar5;
                    if (DAT_181c74028 != 0) {
                      lVar1 = DAT_181c74028;
                    }
                    lVar4 = (**(code **)(lVar1 + 0x56b1b0))(lVar4,s_WinHttpCloseHandle_181c71b60);
                    param_1[7] = lVar4;
                    if (lVar4 != 0) {
                      lVar4 = lVar5;
                      if (DAT_181c74028 != 0) {
                        lVar4 = DAT_181c74028;
                      }
                      lVar4 = (**(code **)(lVar4 + 0x56b180))(s_winhttp_dll_181c71ac0);
                      if (lVar4 == 0) {
                        param_1[8] = 0;
                        return 0;
                      }
                      lVar1 = lVar5;
                      if (DAT_181c74028 != 0) {
                        lVar1 = DAT_181c74028;
                      }
                      lVar4 = (**(code **)(lVar1 + 0x56b1b0))(lVar4,s_WinHttpSetTimeouts_181c71b78);
                      param_1[8] = lVar4;
                      if (lVar4 != 0) {
                        lVar4 = lVar5;
                        if (DAT_181c74028 != 0) {
                          lVar4 = DAT_181c74028;
                        }
                        lVar4 = (**(code **)(lVar4 + 0x56b180))(s_winhttp_dll_181c71ac0);
                        if (lVar4 == 0) {
                          param_1[9] = 0;
                          return 0;
                        }
                        if (DAT_181c74028 != 0) {
                          lVar5 = DAT_181c74028;
                        }
                        lVar4 = (**(code **)(lVar5 + 0x56b1b0))(lVar4,s_WinHttpSetOption_181c71b90);
                        param_1[9] = lVar4;
                        if (lVar4 != 0) {
                          return 1;
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  return 0;
}

