# Task 2 – Write Verilog

## Objective
Implement and verify a small synthesizable combinational logic module for the fictional digital-controller practice case.

## Supplied input
`practice-data.csv` contains 16 records and these fields: `case_id`, `reset`, `enable`, `input_a`, `input_b`, and `expected_output`. Keep the original input unchanged; use a separate working copy if needed. The practice data is synthetic.

## Logic function
The output is HIGH only when reset is LOW and enable, input_a, and input_b are HIGH.

Boolean expression: `output_y = (~reset) & enable & input_a & input_b`

Equivalent notation: `Y = R' E A B`

Reset is active-high and forces the output LOW. The module is combinational and has no clock, registers, or memory.

## Tools and environment
- AMD Xilinx Vivado 2026.1
- Verilog HDL and Vivado XSIM
- Vivado project target part: `xc7vx485tffg1157-1`

## Design source
File: `logic_controller.v`

```verilog
module logic_controller (
    input wire reset,
    input wire enable,
    input wire input_a,
    input wire input_b,
    output wire output_y
);
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
```

## Validation
The Vivado testbench `logic_controller_tb.v` was run. The reported console log shows 16 normal binary-input cases, one unknown (`X`) input case, and one high-impedance (`Z`) input case: 18 total, 18 passed, 0 failed. Simulation finished at 180 ns.

`validation-results.csv` records the expected and observed values from the reported simulation output. Save the actual Vivado console log as `evidence/simulation_console.txt`. Include waveform or schematic screenshots only if you actually captured them.

**Note:** `X` and `Z` are simulation values, not ordinary physical input levels. These tests demonstrate simulator logic-value behavior; they do not establish physical fault detection.

## Reproduction steps
1. Open the Vivado `.xpr` project.
2. Confirm `logic_controller.v` is included as the design source.
3. Confirm `logic_controller_tb.v` is included as the simulation source and is selected as simulation top.
4. Choose **Run Simulation → Run Behavioral Simulation**.
5. Run the testbench to completion and inspect the console.
6. Confirm the summary reports 18 passed and 0 failed.
7. Set `logic_controller` as design top if needed and run synthesis.
8. Open the synthesized schematic/netlist view.

## Assumptions
- `reset` is active-high.
- Intended functional input values are binary 0 and 1.
- The module is combinational.
- The output follows the Boolean expression above.
- The supplied practice data is synthetic.

## Limitations
- This is a small logic-module exercise, not a complete physical controller.
- `X` and `Z` checks are simulation-only.
- Simulation and synthesis do not by themselves prove operation on a physical FPGA board.
- No physical hardware testing is claimed unless separately performed and documented.

## Original-to-output workflow
Keep the supplied original files unchanged and identify generated files clearly. Suggested structure:

```text
Task2_Verilog_Logic/
├── Task2_Verilog_Logic.xpr
├── logic_controller.v
├── logic_controller_tb.v
├── practice-data.csv
├── data-dictionary.csv
├── validation-results.csv
├── README.md
└── evidence/
    └── simulation_console.txt
```

Keep all Vivado project files required to reopen the project. Add screenshots only when they exist; do not use placeholder evidence.

## Final review
- [ ] Verilog source opens in Vivado.
- [ ] Testbench opens and runs.
- [ ] Original practice input and dictionary are included unchanged.
- [ ] Validation results show expected and observed outputs.
- [ ] Actual simulation console log is saved.
- [ ] README documents tools, steps, assumptions, and limitations.
- [ ] Project reopens from its `.xpr` file.
- [ ] No credentials, personal information, or confidential data are included.

