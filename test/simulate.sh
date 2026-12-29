#!/bin/sh
# Generate the SystemVerilog code and simulate it with Verilator.
#
# Open build/counter.vcd in Visual Studio Code to see the waveform.
set -eu
cd "$(dirname "$0")/.."
dub run -q
verilator --cc --exe --build --trace -Wall -Wno-DECLFILENAME --Mdir build/simulation \
    --top-module counter build/counter.sv test/counter.cpp > build/verilator.log \
    || { cat build/verilator.log; exit 1; }
build/simulation/Vcounter
