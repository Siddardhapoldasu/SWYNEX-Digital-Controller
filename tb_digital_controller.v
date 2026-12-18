`timescale 1ns / 1ps

module tb_digital_controller;

    // DUT input signals
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    // DUT output
    wire output_y;

    // Test vector format:
    // reset, enable, input_a, input_b, expected_output
    reg [4:0] test_vectors [0:15];

    integer i;
    integer pass_count;
    integer fail_count;

    reg expected_output;

    // Design Under Test
    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin

        // SWYNEX supplied practice data
        test_vectors[0]  = 5'b00000; // T01
        test_vectors[1]  = 5'b00010; // T02
        test_vectors[2]  = 5'b00100; // T03
        test_vectors[3]  = 5'b00110; // T04
        test_vectors[4]  = 5'b01000; // T05
        test_vectors[5]  = 5'b01010; // T06
        test_vectors[6]  = 5'b01100; // T07
        test_vectors[7]  = 5'b01111; // T08
        test_vectors[8]  = 5'b10000; // T09
        test_vectors[9]  = 5'b10010; // T10
        test_vectors[10] = 5'b10100; // T11
        test_vectors[11] = 5'b10110; // T12
        test_vectors[12] = 5'b11000; // T13
        test_vectors[13] = 5'b11010; // T14
        test_vectors[14] = 5'b11100; // T15
        test_vectors[15] = 5'b11110; // T16

        pass_count = 0;
        fail_count = 0;

        $display("");
        $display("====================================");
        $display("     SWYNEX TASK 03 VALIDATION");
        $display("====================================");

        // T01-T16: supplied CSV cases
        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, input_a, input_b}
                = test_vectors[i][4:1];

            expected_output = test_vectors[i][0];

            #10;

            if (output_y === expected_output) begin
                $display("T%02d PASS | Expected=%b Observed=%b",
                         i+1, expected_output, output_y);
                pass_count = pass_count + 1;
            end
            else begin
                $display("T%02d FAIL | Expected=%b Observed=%b",
                         i+1, expected_output, output_y);
                fail_count = fail_count + 1;
            end
        end

        // T17: synthetic missing/unknown input check
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1'bx;
        #10;

        if (output_y === 1'bx) begin
            $display("T17 PASS | Missing input | Expected=X Observed=X");
            pass_count = pass_count + 1;
        end
        else begin
            $display("T17 FAIL | Missing input | Expected=X Observed=%b",
                     output_y);
            fail_count = fail_count + 1;
        end

        // T18: synthetic high-impedance input robustness check
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1'bz;
        #10;

        if (output_y === 1'bx) begin
            $display("T18 PASS | High impedance | Expected=X Observed=X");
            pass_count = pass_count + 1;
        end
        else begin
            $display("T18 FAIL | High impedance | Expected=X Observed=%b",
                     output_y);
            fail_count = fail_count + 1;
        end

        // Final summary
        $display("");
        $display("====================================");
        $display("       VALIDATION SUMMARY");
        $display("====================================");
        $display("Total Tests = 18");
        $display("Total PASS  = %0d", pass_count);
        $display("Total FAIL  = %0d", fail_count);

        if (fail_count == 0)
            $display("OVERALL RESULT: PASS");
        else
            $display("OVERALL RESULT: FAIL");

        $display("====================================");
        $display("Simulation completed.");

        $finish;
    end

endmodule
