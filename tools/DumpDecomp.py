# Ghidra Jython post-script: dump function list + decompile key functions
from ghidra.app.decompiler import DecompInterface
from ghidra.util.task import ConsoleTaskMonitor
import os

outdir = r"D:\Desktop\cs\NL_re\_recon\ghidra"
try:
    os.makedirs(outdir)
except:
    pass

prog = currentProgram
fm = prog.getFunctionManager()
base = prog.getImageBase().getOffset()

# full function inventory
fp = open(outdir + r"\functions.csv", "w")
fp.write("addr,name,size\n")
cnt = 0
for fn in fm.getFunctions(True):
    try:
        nm = fn.getName()
    except:
        nm = "?"
    fp.write("%s,%s,%d\n" % (fn.getEntryPoint(), nm, fn.getBody().getNumAddresses()))
    cnt += 1
fp.close()
print("GHIDRA_FUNCS %d" % cnt)

dec = DecompInterface()
dec.openProgram(prog)
mon = ConsoleTaskMonitor()

def dump(name, va):
    try:
        a = toAddr(va)
        fn = fm.getFunctionContaining(a)
        if fn is None:
            print("NOFUNC %s @ %x" % (name, va))
            return
        r = dec.decompileFunction(fn, 180, mon)
        if r and r.getDecompiledFunction():
            c = r.getDecompiledFunction().getC()
            open(outdir + "\\" + name + ".c", "w").write(c)
            print("DUMPED %s -> %s (%d bytes C)" % (name, fn.getName(), len(c)))
        else:
            print("DECOMP_FAIL %s" % name)
    except Exception as e:
        print("ERR %s %s" % (name, str(e)))

# known targets (RVA + base)
dump("NLUpdateProfile", base + 0x1c69130)
dump("entry", base + 0x19e0110)

# decompile functions that reference notable strings
wanted = ["lua.neverlose.cc", "neverlose", "WinHttpOpen", "D3D11CreateDeviceAndSwapChain",
          "Present", "client.dll", "engine2.dll", "schemasystem", "NLUpdateProfile"]
from ghidra.program.util import DefinedDataIterator
mem = prog.getMemory()
done = 0
try:
    it = DefinedDataIterator.definedStrings(prog)
    for d in it:
        try:
            sval = d.getValue()
        except:
            continue
        if sval is None:
            continue
        s = str(sval)
        hit = None
        for w in wanted:
            if w in s:
                hit = w
                break
        if hit is None:
            continue
        refs = getReferencesTo(d.getAddress())
        for r in refs:
            fn = fm.getFunctionContaining(r.getFromAddress())
            if fn is None:
                continue
            label = "xref_%s_%s" % (hit.replace('.', '_').replace('/', '_'), fn.getEntryPoint())
            res = dec.decompileFunction(fn, 120, mon)
            if res and res.getDecompiledFunction():
                open(outdir + "\\" + label + ".c", "w").write(res.getDecompiledFunction().getC())
                done += 1
        if done > 40:
            break
except Exception as e:
    print("XREF_ERR %s" % str(e))
print("XREF_DUMPED %d" % done)
print("GHIDRA_DONE")
