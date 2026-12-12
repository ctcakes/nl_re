
undefined8 FUN_181c61a10(undefined8 param_1)

{
  longlong lVar1;
  longlong lVar2;
  code *UNRECOVERED_JUMPTABLE;
  undefined8 uVar3;
  longlong lVar4;
  longlong lVar5;
  bool bVar6;
  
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
      return 0;
    }
  }
  UNRECOVERED_JUMPTABLE = (code *)(**(code **)(lVar5 + 0x56b1b0))(lVar4,s_VirtualAlloc_181c71720);
  if (UNRECOVERED_JUMPTABLE == (code *)0x0) {
    return 0;
  }
                    /* WARNING: Could not recover jumptable at 0x000181c61aa0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar3 = (*UNRECOVERED_JUMPTABLE)(0,param_1,0x3000,4);
  return uVar3;
}

