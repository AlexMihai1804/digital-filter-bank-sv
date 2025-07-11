# Digital Filter Bank for Vivado

Cleaned-up SystemVerilog repository for a Vivado project built around a bank of configurable digital input filters. The original work was done in July 2025; this repository keeps only the source files needed to understand, simulate, and recreate the project.

## Overview

The design targets a Spartan-7 device (`xc7s50csga324-1`) and implements 17 identical input-processing channels. Each channel contains:

- a synchronizer (`sync.sv`) for an asynchronous input bit;
- a configurable digital filter (`filt.sv`);
- register-controlled behavior stored in a shared register bank (`regs.sv`).

At the top level, [`top.sv`](./rtl/top.sv) instantiates all 17 channels, exposes a simple register interface, and OR-reduces the per-channel interrupt pulses into a single `int_pulse_out`.

## Repository Layout

```text
rtl/       synthesizable SystemVerilog sources
tb/        simulation-only packages and testbenches
vivado/    Tcl script for recreating the project in Vivado
```

Generated Vivado artifacts, implementation results, simulation databases, and constraints are intentionally excluded.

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

### Global parameters

- `N = 17`: number of filter channels
- `addr_width = 5`: register address width

### Per-channel configuration register

Each channel is configured with one 8-bit packed register:

| Bit(s) | Field         | Meaning |
| --- | --- | --- |
| 7 | `wd_rst` | selects the synchronizer reset behavior |
| 6 | `int_en` | enables interrupt pulse generation |
| 5:2 | `window_size` | selects the debounce/filter window |
| 1:0 | `filter_type` | selects the filtering mode |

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

## Recreate the Vivado Project

From a Vivado Tcl console:

```tcl
cd <repo_root>
source vivado/create_project.tcl
```

The script rebuilds a fresh project using the cleaned source tree and does not add any constraints file.

## Notes

- No `.xdc` or other constraint files are included in this repository.
- Vivado-generated folders such as `.runs`, `.sim`, `.cache`, `.hw`, and `.ip_user_files` are not part of version control.
