# Task 2 – Verilog Logic Design and Validation

## 1. Project Overview

This project implements and validates a combinational logic circuit using Verilog HDL in AMD Xilinx Vivado.

The circuit takes four inputs (`reset`, `enable`, `input_a`, and `input_b`) and produces one output (`output_y`).

The project also includes CSV input-data handling and validation using the supplied practice data and validation template.

## 2. Tools and Technologies

- AMD Xilinx Vivado 2026.1
- Verilog HDL
- XSim behavioral simulation
- Windows PowerShell
- CSV files for practice data and validation records

## 3. Project Logic

The Boolean expression is:

**Y = R' · E · A · B**

Where:
- R = Reset
- E = Enable
- A = Input A
- B = Input B
- Y = Output

The reset is active-high. When reset is 1, the output is 0. When reset is 0, the output becomes 1 only when enable, input_a, and input_b are all 1.

## 4. Verilog Implementation

The main module is `logic_controller.v`.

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

This is a combinational circuit. It does not use a clock or sequential storage elements.

## 5. Input Data and File Organization

The supplied synthetic practice data and data dictionary are preserved separately from the working files.

- `original-input/` – Original copies of the supplied input files and validation template.
- `working/working-data.csv` – Separate working copy of the practice data.
- `working/validation-results.csv` – Completed CSV workflow validation results.
- `evidence/` – Validation evidence and supporting records.

The `case_id` field is preserved as text. Missing input values are not silently replaced with default values.

**Project assumption:** The supplied practice data uses binary values (0 and 1) for the logic inputs. Therefore, values outside this range are rejected during the CSV workflow validation.

## 6. RTL Simulation Results

The Verilog testbench `logic_controller_tb.v` was used for behavioral simulation.

The testbench checks:
- All 16 combinations of the four binary inputs.
- An unknown (`X`) input condition.
- A high-impedance (`Z`) input condition.

**Simulation result:**
- Total test cases: 18
- Passed: 18
- Failed: 0

All 18 testbench checks passed in Vivado simulation.

The X and Z cases are simulation-only checks. They do not represent physical input levels or prove hardware fault detection.

## 7. CSV Workflow Validation Results

The supplied `validation-template.csv` was used to record three workflow validation cases.

| Test ID | Test case | Expected result | Observed result | Status |
|---|---|---|---|---|
| T01 | Normal input | 1 | 1 | PASS |
| T02 | Missing input | Reject missing input_a | Reject missing input_a | PASS |
| T03 | Constraint violation | Reject input_a value 2 | Reject input_a value 2 | PASS |

**CSV validation summary:** 3 tests passed, 0 failed.

These checks were performed separately using PowerShell. They are not part of the Verilog RTL simulation.

## 8. Evidence and Implementation

The project was opened and worked on in Vivado. Behavioral simulation, waveform inspection, synthesis, and implementation were completed.

The project does not claim a physical FPGA board test or hardware measurement.

Supporting evidence is stored in the `evidence/` folder.

## 9. Limitations

- The Verilog module implements only the specified combinational logic.
- CSV validation is performed separately from the Verilog module.
- The binary input restriction is a project assumption based on the supplied practice data.
- X and Z behavior is checked in simulation only.
- No physical FPGA board testing is claimed.

## 10. Reproducibility

1. Open `Task2_Verilog_Logic.xpr` in AMD Xilinx Vivado.
2. Check that `logic_controller.v` is included as the design source.
3. Check that `logic_controller_tb.v` is included as the simulation source.
4. Select `logic_controller_tb` as the simulation top.
5. Run Behavioral Simulation.
6. Review the simulation transcript and waveform.
7. Run synthesis and implementation if you want to reproduce those stages.

## 11. Data Notice

All supplied practice records are synthetic. No personal, confidential, or credential information is used in this project.
