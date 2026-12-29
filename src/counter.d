/// A counter with a configurable width.
module counter;

import daiku;

/// Counts up while it is enabled. The output `wrap` is set in the cycle before it starts again.
@component extern(Verilog, "counter") class Counter(uint Width)
{
    @port struct
    {
        /// Clock and reset
        @input  Clk clk;
        /// Count in this cycle
        @input  Bool enable;
        /// Current value
        @output @reg UInt!Width value;
        /// The next value is zero
        @output Bool wrap;
    }

    @logic override void update()
    {
        port.wrap = port.enable && (port.value == UInt!(Width).max);
        if (port.enable)
            port.value = addWrap(port.value, 1);
    }
}

unittest
{
    auto design = elaborate!(Counter!4)();
    assert(design.tops[0].port("value").type.width == 4);
}
