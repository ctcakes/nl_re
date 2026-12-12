# Byte coverage

Original `test.dll` = **32558592** bytes. Every byte belongs to a named, role-classified region;
the byte-identical rebuild (`tools/rebuild.py`) proves 100%% is accounted for.

## By role

| role | bytes | %% |
|---|---:|---:|
| native-code (+embedded) | 23384576 | 71.8% |
| data | 7768576 | 23.9% |
| resources | 1163776 | 3.6% |
| meta/unwind/reloc | 239616 | 0.7% |
| headers | 2048 | 0.0% |

## By section

| section | raw bytes | role |
|---|---:|---|
| `.text` | 5674496 | native-code (+embedded) |
| `.rdata` | 3857920 | data |
| `.data` | 3693568 | data |
| `.pdata` | 203776 | meta/unwind/reloc |
| `.fptable` | 512 | meta/unwind/reloc |
| `.rsrc` | 46592 | resources |
| `.reloc` | 35328 | meta/unwind/reloc |
| `.nlart` | 383488 | resources |
| `.uifix` | 131072 | native-code (+embedded) |
| `.fixdata` | 4096 | data |
| `.nlprof` | 73728 | resources |
| `.luaTxt` | 13312 | native-code (+embedded) |
| `.luaRod` | 3584 | resources |
| `.luaDbg` | 512 | data |
| `.luaDat` | 0 | data |
| `.luaPdt` | 512 | data |
| `.nlrt` | 204288 | data |
| `.spuTxt` | 1536 | native-code (+embedded) |
| `.spuRod` | 145408 | resources |
| `.spuDbg` | 512 | data |
| `.spuPdt` | 512 | data |
| `.rt5Txt` | 5120 | native-code (+embedded) |
| `.rt5Rod` | 146432 | resources |
| `.rt5Dbg` | 512 | data |
| `.rt5Dat` | 512 | data |
| `.rt5Pdt` | 512 | data |
| `.kb50` | 1024 | native-code (+embedded) |
| `.kb51` | 512 | data |
| `.kb52` | 512 | native-code (+embedded) |
| `.kb53` | 0 | data |
| `.kb54` | 512 | data |
| `.helpTxt` | 36864 | native-code (+embedded) |
| `.helpDat` | 364544 | resources |
| `.relTxt` | 4096 | native-code (+embedded) |
| `.relDat` | 4096 | data |
| `.cfx` | 1734656 | native-code (+embedded) |
| `.refmenu` | 15781888 | native-code (+embedded) |


---
<!-- fable-credit -->
> 中文：本项目的全部逆向与还原由 **Claude Fable 5.1 Max** 完成。
> English: The entire reverse-engineering reconstruction of this project was completed by **Claude Fable 5.1 Max**.
