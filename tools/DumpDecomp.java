// Ghidra Java post-script: function inventory + decompile key functions.
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionManager;
import ghidra.program.model.listing.Data;
import ghidra.program.model.address.Address;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.listing.DataIterator;
import ghidra.util.task.ConsoleTaskMonitor;
import java.io.File;
import java.io.FileWriter;
import java.io.PrintWriter;

public class DumpDecomp extends GhidraScript {
    private DecompInterface dec;
    private ConsoleTaskMonitor mon;
    private String outdir = "D:\\Desktop\\cs\\NL_re\\_recon\\ghidra";

    public void run() throws Exception {
        new File(outdir).mkdirs();
        FunctionManager fm = currentProgram.getFunctionManager();
        long base = currentProgram.getImageBase().getOffset();

        PrintWriter fp = new PrintWriter(new FileWriter(outdir + "\\functions.csv"));
        fp.println("addr,name,size");
        int cnt = 0;
        for (Function fn : fm.getFunctions(true)) {
            fp.println(fn.getEntryPoint() + "," + fn.getName().replace(',', ' ') + "," + fn.getBody().getNumAddresses());
            cnt++;
        }
        fp.close();
        println("GHIDRA_FUNCS " + cnt);

        dec = new DecompInterface();
        dec.openProgram(currentProgram);
        mon = new ConsoleTaskMonitor();

        dumpAt(fm, "NLUpdateProfile", base + 0x1c69130L);
        dumpAt(fm, "entry", base + 0x19e0110L);

        String[] wanted = {"lua.neverlose.cc", "neverlose", "WinHttpOpen",
            "D3D11CreateDeviceAndSwapChain", "Present", "client.dll", "engine2.dll", "schemasystem"};
        int done = 0;
        for (Data d : currentProgram.getListing().getDefinedData(true)) {
            Object v = d.getValue();
            if (!(v instanceof String)) continue;
            String s = (String) v;
            String hit = null;
            for (String w : wanted) { if (s.contains(w)) { hit = w; break; } }
            if (hit == null) continue;
            for (Reference r : getReferencesTo(d.getAddress())) {
                Function fn = fm.getFunctionContaining(r.getFromAddress());
                if (fn == null) continue;
                DecompileResults res = dec.decompileFunction(fn, 120, mon);
                if (res != null && res.getDecompiledFunction() != null) {
                    String label = "xref_" + hit.replace('.', '_').replace('/', '_') + "_" + fn.getEntryPoint();
                    PrintWriter w2 = new PrintWriter(new FileWriter(outdir + "\\" + label + ".c"));
                    w2.print(res.getDecompiledFunction().getC());
                    w2.close();
                    done++;
                }
            }
            if (done > 40) break;
        }
        println("XREF_DUMPED " + done);
        println("GHIDRA_DONE");
    }

    private void dumpAt(FunctionManager fm, String name, long va) {
        try {
            Address a = toAddr(va);
            Function fn = fm.getFunctionContaining(a);
            if (fn == null) { println("NOFUNC " + name); return; }
            DecompileResults res = dec.decompileFunction(fn, 180, mon);
            if (res != null && res.getDecompiledFunction() != null) {
                PrintWriter w = new PrintWriter(new FileWriter(outdir + "\\" + name + ".c"));
                w.print(res.getDecompiledFunction().getC());
                w.close();
                println("DUMPED " + name + " -> " + fn.getName());
            } else {
                println("DECOMP_FAIL " + name);
            }
        } catch (Exception e) {
            println("ERR " + name + " " + e);
        }
    }
}
