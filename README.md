# 4-bit ALU in Structural Verilog

![Verilog](https://img.shields.io/badge/Verilog-structural-8A2BE2)
![Quartus](https://img.shields.io/badge/Intel-Quartus-0071C5)
![Tests](https://img.shields.io/badge/exhaustive%20test-2048%2F2048-2ea44f)

This is a 4-bit arithmetic logic unit built bottom-up from gate primitives. Half adders make full adders, full adders make a ripple-carry adder and a two's-complement subtractor, and these sit alongside bitwise AND/OR units behind an opcode multiplexer.

```mermaid
flowchart LR
    HA[Half adder<br/>xor + and] --> FA[Full adder<br/>2 × HA + or]
    FA --> ADD[4-bit ripple-carry adder<br/>cin = 0]
    FA --> SUB[4-bit subtractor<br/>a + ~b, cin = 1]
    AND[bitwise AND] --> MUX
    OR[bitwise OR] --> MUX
    ADD --> MUX{{op}}
    SUB --> MUX
    MUX --> OUT[res 3:0 · carry]
```

| `op` | Operation | `c` output |
|:---:|---|---|
| `000` | `a + b` | carry out |
| `001` | `a − b` (computed as `a + ~b + 1`) | 1 = no borrow (`a ≥ b`) |
| `010` | `a \| b` | 0 |
| `011` | `a & b` | 0 |
| other | `0` | 0 |

## Layout

```
rtl/        HA.v · FA.v · Adder.v · subtractor.v · bitWiseAnd.v · bitWiseOr.v · AlU.v (top)
tb/         tb_alu.v — exhaustive self-checking testbench
docs/       report.pdf — design report
quartus/    block-diagram schematics (.bdf/.bsf) and waveform vectors (.vwf) from Quartus
```

## Verify

The testbench compares every opcode against every `(a, b)` pair (8 × 16 × 16 = 2048 cases) with a behavioural reference model:

```bash
vlib work && vlog rtl/*.v tb/tb_alu.v && vsim -c tb_alu -do "run -all; quit"
# PASS: all 2048 combinations correct
```

---

*Digital Systems (ENCS2340), Birzeit University, Fall 2024.*
