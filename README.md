# Digital Filter Bank

SystemVerilog project built around a bank of configurable digital input filters. The project was developed during 7-11 July 2025 as part of the Infineon Design And Verification Summer School.

## Overview

The design acts as a configurable input-conditioning block for raw digital signals. Instead of using the incoming bits directly, each signal is first synchronized to the local clock domain and then passed through a programmable filter window. This makes the block useful for signals that may arrive asynchronously, may contain short glitches, or need a debounce-style qualification before being considered valid.

The design implements 17 identical input-processing channels. Each channel contains:

- a synchronizer (`sync.sv`) for an asynchronous input bit;
- a configurable digital filter (`filt.sv`);
- register-controlled behavior stored in a shared register bank (`regs.sv`).

At the top level, [`top.sv`](./rtl/top.sv) instantiates all 17 channels, exposes a simple register interface, and OR-reduces the per-channel interrupt pulses into a single `int_pulse_out`.

In practice, the signal flow is:

`raw input bit -> synchronizer -> digital filter -> filtered channel output`

If interrupt generation is enabled for a channel, the filter can also generate a pulse when a validated transition is detected. These per-channel pulses are collected in the register bank as sticky status bits and are also combined into the global `int_pulse_out` output.

## Repository Layout

```text
rtl/       synthesizable SystemVerilog sources
tb/        simulation-only packages and testbenches
```

Generated build artifacts, simulation databases, and constraints are intentionally excluded.

## Source Files

### RTL

- `rtl/package_global.sv`: global parameters and configuration register type
- `rtl/sync.sv`: input synchronizer with watchdog reset selection
- `rtl/filt.sv`: selectable rise/fall/both-edge digital filter
- `rtl/regs.sv`: channel configuration registers and latched interrupt status
- `rtl/top.sv`: top-level wrapper for the 17-channel filter bank

### Testbench

- `tb/package_tb_regs.sv`: helper tasks for register reads and writes
- `tb/tb_sync.sv`: basic synchronizer testbench
- `tb/tb_filt.sv`: filter behavior testbench
- `tb/tb_regs.sv`: register file and interrupt status testbench
- `tb/tb_top.sv`: top-level smoke test

## Design Details

### What the block does

For each of the 17 inputs, the design lets you choose how aggressively the signal is filtered before it reaches the corresponding output:

- no filtering, where the synchronized signal is passed through directly;
- rising-edge filtering, where the input must stay high long enough before the output changes;
- falling-edge filtering, where the input must stay low long enough before the output changes;
- rise-and-fall filtering, where both transitions must remain stable for the selected window.

This means each channel can behave like a configurable debounce or glitch-rejection stage, depending on the selected mode and window length.

### Global parameters

- `N = 17`: number of filter channels
- `addr_width = 5`: register address width

These values are defined in [`rtl/package_global.sv`](./rtl/package_global.sv), so the channel count and register address width can be changed from the package. The same package also defines the packed `reg_type` used for the per-channel configuration registers.

### Per-channel configuration register

Each channel is configured with one 8-bit packed register:

| Bit(s) | Field         | Meaning |
| --- | --- | --- |
| 7 | `wd_rst` | selects the synchronizer reset behavior |
| 6 | `int_en` | enables interrupt pulse generation |
| 5:2 | `window_size` | selects the debounce/filter window |
| 1:0 | `filter_type` | selects the filtering mode |

So, from the package and register definition, you can control:

- how many channels exist in the design;
- how wide the register address bus is;
- for each channel, the synchronizer reset behavior, interrupt enable, filter window, and filter type.

### Filter modes

| `filter_type` | Behavior |
| --- | --- |
| `2'b00` | bypass, output follows input |
| `2'b01` | rising-edge qualification |
| `2'b10` | falling-edge qualification |
| `2'b11` | rising and falling edge qualification |

### Window size encoding

| `window_size` | Samples |
| --- | ---: |
| `4'b0000` | 4 |
| `4'b0001` | 8 |
| `4'b0010` | 16 |
| `4'b0011` | 32 |
| `4'b0100` | 48 |
| `4'b0101` | 64 |
| `4'b0110` | 128 |
| `4'b0111` | 256 |
| `4'b1000` | 512 |
| `4'b1001` | 640 |
| `4'b1010` | 768 |
| `4'b1011` | 896 |
| `4'b1100` | 1024 |
| `4'b1101` | 1280 |
| `4'b1110` | 1536 |
| `4'b1111` | 2048 |

### Register map

- addresses `0..16`: per-channel configuration registers
- addresses `17..19`: interrupt status registers

Interrupt status bits are latched in `regs.sv` and are cleared when the corresponding status register is read.

### Register interface

The top module exposes a minimal register bus:

| Signal | Direction | Description |
| --- | --- | --- |
| `acc_en_i` | input | access enable |
| `wr_en_i` | input | write when `1`, read when `0` |
| `addr_i` | input | register address |
| `w_data_i` | input | 8-bit write data |
| `r_data_o` | output | 8-bit read data |

This interface is used to configure each channel independently and to read back the interrupt status registers.

No `.xdc` or other constraint files are included in this repository.
