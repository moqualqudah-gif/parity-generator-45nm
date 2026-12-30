# 45 nm 4-Input Parity Generator

A small circuit that tells you whether an odd number of its four inputs are high. It is built from three XOR gates in FreePDK45.

![Parity generator layout](docs/layout.png)

[Schematic](docs/schematic.png) | [XOR gate schematic](docs/xor-schematic.png)

I made this for ESE 555 (VLSI) at Stony Brook University.

## How it works

Two XOR gates work in parallel, and a third combines them: (A ⊕ B) ⊕ (C ⊕ D). Each gate is static CMOS with 12 transistors, for 36 in total.

## Choosing the transistor size

I tried five sizes and picked the one with the lowest power-delay product.

| PMOS / NMOS width | Worst delay | Power | Power × delay |
| --- | --- | --- | --- |
| 165 / 100 nm | 141.5 ps | 18.92 µW | 2.68 fJ |
| 250 / 150 nm | 108.5 ps | 21.54 µW | 2.34 fJ |
| **330 / 200 nm** | **93.46 ps** | **23.68 µW** | **2.21 fJ** |
| 450 / 270 nm | 84.21 ps | 26.73 µW | 2.25 fJ |
| 660 / 400 nm | 78.22 ps | 32.39 µW | 2.53 fJ |

## Results

At 1.1 V with a 12 fF load:

| | Schematic | After layout |
| --- | --- | --- |
| Worst delay | 93.46 ps | 137.12 ps |
| Average power | 23.68 µW | 32.08 µW |
| Power × delay | 2.21 fJ | 4.40 fJ |

The target was 200 ps. Wiring and junction capacitance made the circuit about 47% slower after layout.

The layout is about 5.96 × 2.14 µm. It has no DRC violations and matches the schematic in LVS.

## Files

- `docs/`: layout and schematics
- `sim/parity_timing.sp`: HSPICE test for delay and power. It needs FreePDK45 and the extracted netlist, which are not included.

**Tools:** Cadence Virtuoso, Spectre, Calibre, HSPICE
