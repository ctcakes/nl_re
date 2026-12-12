
void FUN_181c61b00(longlong param_1)

{
  longlong lVar1;
  longlong lVar2;
  code *pcVar3;
  longlong lVar4;
  longlong lVar5;
  bool bVar6;
  
  if (param_1 == 0) {
    return;
  }
  lVar5 = 0x180000000;
  if (DAT_181c74028 != 0) {
    lVar5 = DAT_181c74028;
  }
  lVar4 = DAT_181c74e68;
  if (DAT_181c74e68 == 0) {
    lVar1 = (**(code **)(lVar5 + 0x56b180))();
    lVar4 = 0;
    if (lVar1 != 0) {
      lVar2 = 0;
      LOCK();
      bVar6 = DAT_181c74e68 != 0;
      lVar4 = lVar1;
      if (bVar6) {
        lVar2 = DAT_181c74e68;
        lVar4 = DAT_181c74e68;
      }
      DAT_181c74e68 = lVar4;
      UNLOCK();
      lVar4 = lVar1;
      if (bVar6) {
        lVar4 = lVar2;
      }
    }
    if (lVar4 == 0) {
      pcVar3 = (code *)0x0;
      goto LAB_181c61b7d;
    }
  }
  pcVar3 = (code *)(**(code **)(lVar5 + 0x56b1b0))(lVar4,s_VirtualFree_181c71730);
LAB_181c61b7d:
  (*pcVar3)(param_1,0,0x8000);
  return;
}

