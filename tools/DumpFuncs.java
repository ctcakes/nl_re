// Ghidra Java post-script: decompile specific lifecycle functions by address.
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionManager;
import ghidra.program.model.address.Address;
import ghidra.util.task.ConsoleTaskMonitor;
import java.io.File;
import java.io.FileWriter;
import java.io.PrintWriter;

public class DumpFuncs extends GhidraScript {
    public void run() throws Exception {
        String outdir = "D:\\Desktop\\cs\\NL_re\\_recon\\ghidra";
        new File(outdir).mkdirs();
        FunctionManager fm = currentProgram.getFunctionManager();
        long base = currentProgram.getImageBase().getOffset();
        DecompInterface dec = new DecompInterface();
        dec.openProgram(currentProgram);
        ConsoleTaskMonitor mon = new ConsoleTaskMonitor();

        long[] rvas = { 0x1c63b40L, 0x1c65bc0L, 0x1c62910L, 0x1c61a10L, 0x1c61b00L };
        String[] names = { "http_request_FUN_181c63b40", "session_init_FUN_181c65bc0",
                           "auth_check_FUN_181c62910", "alloc_FUN_181c61a10", "free_FUN_181c61b00" };
        for (int k = 0; k < rvas.length; k++) {
            try {
                Address a = toAddr(base + rvas[k]);
                Function fn = fm.getFunctionContaining(a);
                if (fn == null) { println("NOFUNC " + names[k]); continue; }
                DecompileResults r = dec.decompileFunction(fn, 180, mon);
                if (r != null && r.getDecompiledFunction() != null) {
                    PrintWriter w = new PrintWriter(new FileWriter(outdir + "\\" + names[k] + ".c"));
                    w.print(r.getDecompiledFunction().getC());
                    w.close();
                    println("DUMPED " + names[k] + " -> " + fn.getName());
                } else {
                    println("FAIL " + names[k]);
                }
            } catch (Exception e) {
                println("ERR " + names[k] + " " + e);
            }
        }
        println("FUNCS_DONE");
    }
}
