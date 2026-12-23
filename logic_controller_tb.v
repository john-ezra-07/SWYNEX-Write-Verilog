
`timescale 1ns / 1ps
module logic_controller_tb;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire output_y;
    integer pass_count;
    integer fail_count;
    logic_controller DUT (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );
    task run_case;
        input integer case_num;
        input reset_val;
        input enable_val;
        input a_val;
        input b_val;
        input expected;

        begin
            reset = reset_val;
            enable = enable_val;
            input_a = a_val;
            input_b = b_val;

            #10;

            if (output_y === expected) begin
                $display(
                    "CASE %0d PASS | R=%b E=%b A=%b B=%b | Expected=%b Observed=%b",
                    case_num, reset, enable, input_a, input_b,
                    expected, output_y
                );
                pass_count = pass_count + 1;
            end
            else begin
                $display(
                    "CASE %0d FAIL | R=%b E=%b A=%b B=%b | Expected=%b Observed=%b",
                    case_num, reset, enable, input_a, input_b,
                    expected, output_y
                );
                fail_count = fail_count + 1;
            end
        end
    endtask

    initial begin

        pass_count = 0;
        fail_count = 0;

        $display("STARTING LOGIC CONTROLLER VERIFICATION");


        run_case(1, 0, 0, 0, 0, 0);
        run_case(2, 0, 0, 0, 1, 0);
        run_case(3, 0, 0, 1, 0, 0);
        run_case(4, 0, 0, 1, 1, 0);

        run_case(5, 0, 1, 0, 0, 0);
        run_case(6, 0, 1, 0, 1, 0);
        run_case(7, 0, 1, 1, 0, 0);
        run_case(8, 0, 1, 1, 1, 1);

        run_case(9, 1, 0, 0, 0, 0);
        run_case(10, 1, 0, 0, 1, 0);
        run_case(11, 1, 0, 1, 0, 0);
        run_case(12, 1, 0, 1, 1, 0);

        run_case(13, 1, 1, 0, 0, 0);
        run_case(14, 1, 1, 0, 1, 0);
        run_case(15, 1, 1, 1, 0, 0);
        run_case(16, 1, 1, 1, 1, 0);
        run_case(17, 0, 1, 1'bx, 1, 1'bx);
        run_case(18, 0, 1, 1, 1'bz, 1'bx);

        $display("--------------------------------");
        $display("TOTAL CASES : 18");
        $display("PASSED      : %0d", pass_count);
        $display("FAILED      : %0d", fail_count);
        $display("--------------------------------");

        if (fail_count == 0)
            $display("ALL TESTS PASSED");
        else
            $display("VERIFICATION FAILED");

        $finish;
    end

endmodule
