
/* WARNING: Function: __security_check_cookie replaced with injection: security_check_cookie */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulonglong FUN_18000da60(longlong *param_1)

{
  longlong lVar1;
  code *pcVar2;
  bool bVar3;
  int iVar4;
  ulonglong uVar5;
  longlong *plVar6;
  longlong *plVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 ****ppppuVar10;
  ulonglong uVar11;
  undefined1 *puVar12;
  undefined1 auStack_1d8 [8];
  undefined1 auStack_1d0 [24];
  char *local_1b8;
  undefined4 local_1b0;
  undefined8 ***local_1a8;
  undefined8 ***local_198;
  undefined8 uStack_190;
  undefined8 local_188;
  ulonglong local_180;
  undefined4 local_178;
  undefined4 local_174;
  undefined4 local_170;
  undefined4 local_16c;
  undefined8 local_168;
  undefined8 local_158;
  undefined4 local_150;
  undefined4 local_14c;
  undefined8 local_148;
  undefined8 uStack_140;
  undefined4 local_138;
  undefined1 local_134;
  undefined1 local_133 [235];
  ulonglong local_48;
  
  local_48 = DAT_180919500 ^ (ulonglong)auStack_1d8;
  if ((DAT_180ca1bd0 == param_1) && (DAT_180ca1bc8 != 0)) {
    uVar5 = CONCAT71((int7)(local_48 >> 8),1);
    puVar12 = auStack_1d8;
    goto LAB_18000dd3b;
  }
  puVar12 = auStack_1d8;
  if ((DAT_180ca0cdb == '\0') && (puVar12 = auStack_1d8, param_1 != (longlong *)0x0)) {
    FUN_18000d9e0();
    uStack_190 = 0;
    local_188 = 0;
    local_180 = 0xf;
    local_198 = (undefined8 ****)0x0;
    local_1a8 = &local_198;
    local_1b0 = 0x8000;
    local_1b8 = "vs_5_0";
    plVar6 = (longlong *)
             FUN_18036e5f0("\ncbuffer tracer : register(b0) {\n    float2 viewport;\n    float start_fade;\n    float end_fade;\n    float4 endpoints;\n    float4 perspective;\n    float4 color;\n    float4 shape;\n    float4 glow;\n    float4 quad01;\n    float4 quad23;\n};\n\nstruct vs_output {\n    float4 position : SV_Position;\n};\n\nvs_output vs_main(uint id : SV_VertexID) {\n    uint corner = id < 3 ? id : (id == 3 ? 0 : id - 2);\n    float2 p = corner == 0 ? quad01.xy : (corner == 1 ? quad01.zw : (corner == 2 ? quad23.xy : quad23.zw));\n    vs_output output;\n    output.position = float4(p / viewport * float2(2.0, -2.0) + float2(-1.0, 1.0), 0.0, 1.0);\n    return output;\n}\n\n// neverlose\'s PS 0xf07060 (tools/re/nl/shaders/f07060.txt), instruction for instruction.\nfloat4 ps_main(vs_output input) : SV_Target {\n    float2 p = input.position.xy;\n    float2 a = endpoints.xy;\n    float2 ab = endpoints.zw - endpoints.xy;\n    float len2 = dot(ab, ab);\n    float t = len2 > 0.0 ? saturate(dot(p - a, ab) / len2) : (shape.x >= shape.y ? 0.0 : 1.0);\n    float2 dv = p - (a + t * ab);\n    float d2 = dot(dv, dv);\n    float d = sqrt(d2);\n    float hw = lerp(shape.x, shape.y, t);\n    float gr = lerp(shape.z, shape.w, t);\n    float e = d - hw;\n    float aa = max(abs(ddx_coarse(e)) + abs(ddy_coarse(e)), 1.0);\n    float glow_a = saturate(1.0 - max(e, 0.0) / gr);\n    float core = saturate((hw - d) / aa + 0.5) - saturate((-d - hw) / aa + 0.5);\n    float w = max(lerp(perspective.x, perspective.y, t), 0.0);\n    float u = perspective.z + (t * perspective.y / w) * (perspective.w - perspective.z);\n    float fs = start_fade > 0.0 ? saturate(u / start_fade) : 1.0;\n    float fe = end_fade > 0.0 ? saturate((1.0 - u) / end_fade) : 1.0;\n    float fade = fs * fe;\n    float highlight = max(1.0 - d2 / max(hw * hw, 0.0), 0.0) * core * fade * color.a * 0.25;\n    float glow_t = (glow.x > 0.0 && gr > 0.0) ? glow_a * glow_a * glow_a * glow.x : 0.0;\n    float alpha = fade * max(glow_t, core) * color.a;\n    return float4(color.rgb * alpha + highlight * (1.0 - color.rgb), alpha);\n}\n"
                           ,0x7ee,"neverwin_nl_tracer","vs_main");
    if (plVar6 == (longlong *)0x0) {
LAB_18000dcce:
      DAT_180ca0cdb = '\x01';
      ppppuVar10 = &local_198;
      if (0xf < local_180) {
        ppppuVar10 = (undefined8 ****)local_198;
      }
      FUN_1802b2560("[error] tracers | shader: %s",ppppuVar10);
LAB_18000dcf2:
      uVar5 = 0;
    }
    else {
      local_1a8 = &local_198;
      local_1b0 = 0x8000;
      local_1b8 = "ps_5_0";
      plVar7 = (longlong *)
               FUN_18036e5f0("\ncbuffer tracer : register(b0) {\n    float2 viewport;\n    float start_fade;\n    float end_fade;\n    float4 endpoints;\n    float4 perspective;\n    float4 color;\n    float4 shape;\n    float4 glow;\n    float4 quad01;\n    float4 quad23;\n};\n\nstruct vs_output {\n    float4 position : SV_Position;\n};\n\nvs_output vs_main(uint id : SV_VertexID) {\n    uint corner = id < 3 ? id : (id == 3 ? 0 : id - 2);\n    float2 p = corner == 0 ? quad01.xy : (corner == 1 ? quad01.zw : (corner == 2 ? quad23.xy : quad23.zw));\n    vs_output output;\n    output.position = float4(p / viewport * float2(2.0, -2.0) + float2(-1.0, 1.0), 0.0, 1.0);\n    return output;\n}\n\n// neverlose\'s PS 0xf07060 (tools/re/nl/shaders/f07060.txt), instruction for instruction.\nfloat4 ps_main(vs_output input) : SV_Target {\n    float2 p = input.position.xy;\n    float2 a = endpoints.xy;\n    float2 ab = endpoints.zw - endpoints.xy;\n    float len2 = dot(ab, ab);\n    float t = len2 > 0.0 ? saturate(dot(p - a, ab) / len2) : (shape.x >= shape.y ? 0.0 : 1.0);\n    float2 dv = p - (a + t * ab);\n    float d2 = dot(dv, dv);\n    float d = sqrt(d2);\n    float hw = lerp(shape.x, shape.y, t);\n    float gr = lerp(shape.z, shape.w, t);\n    float e = d - hw;\n    float aa = max(abs(ddx_coarse(e)) + abs(ddy_coarse(e)), 1.0);\n    float glow_a = saturate(1.0 - max(e, 0.0) / gr);\n    float core = saturate((hw - d) / aa + 0.5) - saturate((-d - hw) / aa + 0.5);\n    float w = max(lerp(perspective.x, perspective.y, t), 0.0);\n    float u = perspective.z + (t * perspective.y / w) * (perspective.w - perspective.z);\n    float fs = start_fade > 0.0 ? saturate(u / start_fade) : 1.0;\n    float fe = end_fade > 0.0 ? saturate((1.0 - u) / end_fade) : 1.0;\n    float fade = fs * fe;\n    float highlight = max(1.0 - d2 / max(hw * hw, 0.0), 0.0) * core * fade * color.a * 0.25;\n    float glow_t = (glow.x > 0.0 && gr > 0.0) ? glow_a * glow_a * glow_a * glow.x : 0.0;\n    float alpha = fade * max(glow_t, core) * color.a;\n    return float4(color.rgb * alpha + highlight * (1.0 - color.rgb), alpha);\n}\n"
                             ,0x7ee,"neverwin_nl_tracer","ps_main");
      if (plVar7 == (longlong *)0x0) {
        (**(code **)(*plVar6 + 0x10))(plVar6);
        goto LAB_18000dcce;
      }
      lVar1 = *param_1;
      uVar8 = (**(code **)(*plVar6 + 0x20))();
      uVar9 = (**(code **)(*plVar6 + 0x18))(plVar6);
      local_1b8 = (char *)&DAT_180ca1bc0;
      iVar4 = (**(code **)(lVar1 + 0x60))(param_1,uVar9,uVar8,0);
      if (iVar4 < 0) {
LAB_18000dbe4:
        bVar3 = false;
      }
      else {
        lVar1 = *param_1;
        uVar8 = (**(code **)(*plVar7 + 0x20))(plVar7);
        uVar9 = (**(code **)(*plVar7 + 0x18))(plVar7);
        local_1b8 = (char *)&DAT_180ca1bc8;
        iVar4 = (**(code **)(lVar1 + 0x78))(param_1,uVar9,uVar8,0);
        if (iVar4 < 0) goto LAB_18000dbe4;
        bVar3 = true;
      }
      (**(code **)(*plVar6 + 0x10))(plVar6);
      (**(code **)(*plVar7 + 0x10))(plVar7);
      local_168 = 0;
      local_178 = 0x80;
      local_174 = 2;
      local_170 = 4;
      local_16c = 0x10000;
      if ((bVar3) &&
         (iVar4 = (**(code **)(*param_1 + 0x18))(param_1,&local_178,0,&DAT_180ca1bb8), -1 < iVar4))
      {
        bVar3 = true;
      }
      else {
        bVar3 = false;
      }
      local_158 = 0;
      FUN_180540170(local_133,0,0xe3);
      local_150 = 1;
      local_14c = 2;
      local_148 = _DAT_1808ad6f0;
      uStack_140 = _UNK_1808ad6f8;
      local_138 = 1;
      local_134 = 0xf;
      if ((!bVar3) ||
         (iVar4 = (**(code **)(*param_1 + 0xa0))(param_1,&local_158,&DAT_180ca1be0), iVar4 < 0)) {
        FUN_18000d9e0();
        DAT_180ca0cdb = '\x01';
        FUN_1802b2560("[error] tracers | D3D resources");
        goto LAB_18000dcf2;
      }
      uVar5 = 1;
      DAT_180ca1bd0 = param_1;
    }
    puVar12 = auStack_1d8;
    if (local_180 < 0x10) goto LAB_18000dd3b;
    uVar11 = local_180 + 1;
    ppppuVar10 = (undefined8 ****)local_198;
    if (0xfff < uVar11) {
      ppppuVar10 = (undefined8 ****)local_198[-1];
      if (0x1f < (ulonglong)((longlong)local_198 + (-8 - (longlong)ppppuVar10))) {
        pcVar2 = (code *)swi(0x29);
        local_48 = (*pcVar2)(5);
        puVar12 = auStack_1d0;
        goto LAB_18000dd39;
      }
      uVar11 = local_180 + 0x28;
    }
    thunk_FUN_1803d64e0(ppppuVar10,uVar11);
    puVar12 = auStack_1d8;
  }
  else {
LAB_18000dd39:
    uVar5 = local_48 & 0xffffffffffffff00;
  }
LAB_18000dd3b:
  *(undefined8 *)(puVar12 + -8) = 0x18000dd4a;
  return uVar5;
}

