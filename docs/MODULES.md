# Module / section architecture

The original links each logical module into dedicated, named PE sections so modules can be updated and integrity-checked independently.

## `text`
- Sections: `.text`
- Role: Main native code: cheat core, Source2 (schemasystem/tier0) interaction, ImGui, net glue

## `rdata`
- Sections: `.rdata`
- Role: Read-only data / vtables / RTTI / string pool

## `data`
- Sections: `.data`
- Role: Mutable globals

## `pdata`
- Sections: `.pdata`
- Role: x64 exception unwind info (RUNTIME_FUNCTION)

## `fptable`
- Sections: `.fptable`
- Role: Function-pointer / dispatch table

## `rsrc`
- Sections: `.rsrc`
- Role: Win32 resources (app manifest + RCDATA/201 blob)

## `reloc`
- Sections: `.reloc`
- Role: Base relocations

## `nl`
- Sections: `.nlart`, `.nlprof`, `.nlrt`
- Role: NeverLose runtime group: .nlart (art/icons), .nlrt (runtime), .nlprof (profile/profiling)

## `uifix`
- Sections: `.uifix`, `.fixdata`
- Role: UI fix/patch module: .uifix (code) + .fixdata (data)

## `lua`
- Sections: `.luaTxt`, `.luaRod`, `.luaDbg`, `.luaDat`, `.luaPdt`
- Role: Lua scripting engine module: .luaTxt(code)/.luaRod(rodata)/.luaDbg/.luaDat/.luaPdt(proto)

## `spu`
- Sections: `.spuTxt`, `.spuRod`, `.spuDbg`, `.spuPdt`
- Role: Feature module "spu" with dedicated code+rodata+debug+protodata sections

## `rt5`
- Sections: `.rt5Txt`, `.rt5Rod`, `.rt5Dbg`, `.rt5Dat`, `.rt5Pdt`
- Role: Feature module "rt5" with dedicated code+rodata+data sections

## `kb5`
- Sections: `.kb50`, `.kb51`, `.kb52`, `.kb53`, `.kb54`
- Role: Module "kb5x": 5 variant sections .kb50-.kb54 (small code/data blocks)

## `help`
- Sections: `.helpTxt`, `.helpDat`
- Role: Help/encyclopedia module: .helpTxt (code) + .helpDat (data)

## `rel`
- Sections: `.relTxt`, `.relDat`
- Role: Module "rel": .relTxt (code) + .relDat (data)

## `cfx`
- Sections: `.cfx`
- Role: ~1.7MB config/effects blob (.cfx)

## `refmenu`
- Sections: `.refmenu`
- Role: ~15MB menu resource blob (fonts/atlases/compiled menu assets), RWX



---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
