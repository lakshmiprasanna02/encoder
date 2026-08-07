# 8-to-3 Encoder in Verilog

## Overview

This project implements an **8-to-3 Encoder** using Verilog HDL. The encoder converts one active input line into a corresponding 3-bit binary output. It assumes that only one input is active at a time (one-hot input).

---

## Features

- 8 input lines
- 3-bit binary encoded output
- One-hot input encoding
- Combinational logic implementation
- Verilog HDL design
- Testbench included
- GTKWave simulation support
- Compatible with Icarus Verilog, ModelSim, Vivado, and Quartus

---

## Inputs

| Signal | Width | Description |
|--------|------|-------------|
| D | 8 bits | One-hot input |

---

## Outputs

| Signal | Width | Description |
|--------|------|-------------|
| Y | 3 bits | Binary encoded output |

---

## Truth Table

| Input (D) | Output (Y) |
|-----------|------------|
|00000001|000|
|00000010|001|
|00000100|010|
|00001000|011|
|00010000|100|
|00100000|101|
|01000000|110|
|10000000|111|

---

## Project Structure

```
encoder-verilog/
├── src/
│   └── encoder_8to3.v
├── tb/
│   └── encoder_8to3_tb.v
├── sim/
│   ├── encoder_8to3.vcd
│   └── waveform.png
├── docs/
│   └── encoder_block_diagram.png
├── README.md
└── LICENSE
```

---

## How It Works

- The encoder expects a **one-hot input**, where exactly one of the eight input bits is `1`.
- The active input is converted to its corresponding 3-bit binary code.
- If no input or multiple inputs are active, the output is marked as undefined (`xxx`) in this implementation.

---

## Running the Simulation

Compile:

```bash
iverilog -o encoder src/encoder_8to3.v tb/encoder_8to3_tb.v
```

Run:

```bash
vvp encoder
```

View waveform:

```bash
gtkwave encoder_8to3.vcd
```

---

## Applications

- Keyboard encoding
- Interrupt handling
- Digital communication systems
- Control logic
- Data compression and encoding

---

## Future Enhancements

- Priority encoder implementation
- Enable input support
- Active-low encoder
- Parameterized N-to-log₂(N) encoder

---

## Author

Lakshmi Prasanna Pogabandi 

---

## License

MIT License