# SWYNEX Digital Controller — Task 02

A small synthesizable Verilog combinational logic module developed for SWYNEX VLSI Internship Task 02 and simulated in Xilinx Vivado.

## Design

The module `digital_controller` has four 1-bit inputs and one 1-bit output:

| Signal | Direction | Description |
|---|---|---|
| reset | Input | Active-high reset; forces output low |
| enable | Input | Enables the output condition |
| input_a | Input | Data condition A |
| input_b | Input | Data condition B |
| output_y | Output | Combinational controller output |

Boolean expression:

```text
output_y = (~reset) & enable & input_a & input_b
```

The output is HIGH only when reset is LOW and enable, input_a, and input_b are all HIGH.

## Files

- `digital_controller.v` — synthesizable RTL design.
- `tb_digital_controller.v` — simulation testbench that applies all 16 binary input combinations.

## Simulation

1. Open the project in Xilinx Vivado.
2. Add `digital_controller.v` under Design Sources.
3. Add `tb_digital_controller.v` under Simulation Sources.
4. Set `tb_digital_controller` as the simulation top.
5. Run **Run Behavioral Simulation**.
6. Inspect the Tcl Console and waveform.

The testbench prints PASS/FAIL for each of the 16 input combinations.

## Validation note

The current testbench computes its expected value using the same Boolean expression as the RTL. This checks the simulation wiring and observed combinational response, but it is not an independent reference-model check. For the internship's final validation, compare the DUT against the supplied `practice-data.csv` expected-output column and document normal, missing-input, and constraint-violation cases as defined by the task data dictionary.

## Tools

- Verilog HDL
- Xilinx Vivado (behavioral simulation)

## Status

RTL and behavioral simulation completed. CSV-based independent validation and final evidence/report are pending.
