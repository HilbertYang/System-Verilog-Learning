# SystemVerilog Interview Problem: Synchronous Edge Detector

Design a synthesizable module that detects rising and falling transitions on a single-bit synchronous input. Report each detected transition with a one-cycle pulse.

## Interface

```systemverilog
module edge_detector (
    input  logic clk,
    input  logic rst_n,
    input  logic sig_in,
    output logic rise_pulse,
    output logic fall_pulse
);
```

## Requirements

- Use an active-low synchronous reset. At any rising edge of `clk` that samples `rst_n=0`, clear both output pulses and set the comparison baseline to `0`, regardless of `sig_in`.
- At every rising edge of `clk` that samples `rst_n=1`, accept the current `sig_in` sample. Compare it with the previous accepted sample, using the reset baseline for the first sample after reset.
- For a `0 → 1` transition, set `rise_pulse=1` and `fall_pulse=0`. For a `1 → 0` transition, set `rise_pulse=0` and `fall_pulse=1`.
- If the sample is unchanged, clear both pulses. Both pulses must never be high together.
- Register both outputs. A transition is reported immediately after the same rising edge that samples it. Each pulse lasts until the next rising edge, and opposite-direction pulses may occur on consecutive cycles.
- `sig_in` is synchronous to `clk`. Only sampled values affect the outputs.

## Timing Example

The input columns show the values present before and sampled at each named rising edge of `clk`. The output columns show the values after that edge's register updates have settled.

| Rising edge | `rst_n` sampled | `sig_in` sampled | `rise_pulse` after edge | `fall_pulse` after edge |
|---|---:|---:|---:|---:|
| A | 0 | 1 | 0 | 0 |
| B | 1 | 1 | 1 | 0 |
| C | 1 | 1 | 0 | 0 |
| D | 1 | 0 | 0 | 1 |
| E | 1 | 1 | 1 | 0 |
| F | 0 | 0 | 0 | 0 |
| G | 1 | 0 | 0 | 0 |
