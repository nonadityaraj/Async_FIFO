# Asynchronous FIFO in Verilog

An 8-word deep, 8-bit wide asynchronous FIFO (first in, first out) buffer written in Verilog. It passes data safely between two unrelated clocks, using Gray code pointers and two flip-flop synchronisers.

## Features

- 8 x 8-bit circular memory
- Separate write and read clocks
- Registered Gray code pointers for clock domain crossing
- Two flip-flop synchroniser in each direction
- `full` flag made on the write side, `empty` flag made on the read side
- Writes are ignored when full, and reads are ignored when empty

## Architecture

```
      WRITE SIDE (clkw)            |          READ SIDE (clkr)
                                   |
 wr_handler ---- g_wr_ptr ---------|--> synchroniser --> rd_handler --> empty
                                   |
 full <-- wr_handler <-- synchroniser <-|---- g_rd_ptr ---- rd_handler
                                   |
 data_in ------------------> [ 8 x 8 memory ] ------------------> data_out
```

## Ports

| Port | Direction | Width | Description |
|---|---|---|---|
| `clkw` | Input | 1 | Write clock |
| `clkr` | Input | 1 | Read clock |
| `rst` | Input | 1 | Synchronous reset, active high. Hold for several cycles of the slower clock |
| `wr` | Input | 1 | Write enable |
| `rd` | Input | 1 | Read enable |
| `data_in` | Input | 8 | Data to write |
| `full` | Output | 1 | High when the FIFO cannot accept data |
| `empty` | Output | 1 | High when there is no data to read |
| `data_out` | Output | 8 | Data read from the FIFO |

## How it works

Each pointer has 4 bits: the lower 3 select one of the 8 slots, and the top bit shows which lap the pointer is on.

**Gray code:** only one bit changes at each step. If the other clock samples the pointer while it is changing, it gets either the old value or the new one, never a wrong one.

**Synchroniser:** two flip-flops in a row give a metastable signal time to settle before it is used.

| Flag | Condition (Gray pointers) |
|---|---|
| `empty` | Read pointer equals the synchronised write pointer |
| `full` | Top two bits are opposite to the synchronised read pointer, and the lower two bits are the same |

The flags can clear a few cycles late because of the synchronisers. This is safe: a side may wait a little longer, but no data is lost.

## Modules

| Module | Description |
|---|---|
| `async_fifo_top` | Connects all the modules |
| `wr_handler` | Write pointer and `full` flag |
| `rd_handler` | Read pointer and `empty` flag |
| `synchroniser` | Two flip-flop synchroniser |
| `fifo` | Memory |
| `async_fifo_tb` | Testbench |

## Simulation

1. Create a project in Vivado.
2. Add the design modules as design sources and `async_fifo_tb` as a simulation source.
3. Select **Run Simulation > Run Behavioral Simulation**.

The testbench uses a 10 ns write clock and a 20 ns read clock, and covers:

- Reading while empty
- Filling the FIFO, then trying a 9th write
- Emptying the FIFO, then trying extra reads
- Writing again after the pointers wrap around
- Writing and reading at the same time

## Tools

- Verilog HDL
- Xilinx Vivado
