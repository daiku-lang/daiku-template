// Counts to the maximum and checks the output `wrap`. The waveform is written to build/counter.vcd.
#include "Vcounter.h"
#include "verilated_vcd_c.h"
#include <cstdio>
#include <memory>

int main(int argc, char** argv)
{
    auto context = std::make_unique<VerilatedContext>();
    context->commandArgs(argc, argv);
    context->traceEverOn(true);
    auto counter = std::make_unique<Vcounter>(context.get());
    VerilatedVcdC trace;
    counter->trace(&trace, 99);
    trace.open("build/counter.vcd");

    // Inputs change while the clock is low, and are used at the rising edge.
    auto step = [&](int clock)
    {
        counter->clk_clock = clock;
        counter->eval();
        trace.dump(context->time());
        context->timeInc(5);
    };

    counter->enable = 1;
    counter->clk_reset = 1;
    step(0);
    step(1);
    counter->clk_reset = 0;

    int errors = 0;
    for (int i = 0; i < 1000; i++)
    {
        step(0);
        if (counter->value != i % 256 || counter->wrap != (i % 256 == 255))
        {
            std::printf("FAIL: value %d, wrap %d in cycle %d\n", counter->value, counter->wrap, i);
            errors++;
            break;
        }
        step(1);
    }
    trace.close();
    if (errors == 0)
        std::printf("PASS\n");
    return errors;
}
