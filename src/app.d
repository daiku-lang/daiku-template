/// Writes the SystemVerilog code of the design to `build/counter.sv`.
module app;

import std;

import daiku;
import daiku.emitter.circt;

import counter;

int main()
{
    mkdirRecurse("build");
    auto design = elaborate!(Counter!8)();
    std.file.write("build/counter.mlir", printMlir(design));

    const result = execute(["firtool", "--format=mlir", "build/counter.mlir", "--verilog",
        "-o", "build/counter.sv"]);
    if (result.status != 0)
    {
        stderr.writeln(result.output);
        return 1;
    }
    writeln("Created build/counter.sv");
    return 0;
}
