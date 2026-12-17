`timescale 1ns / 1ps

module tb_digital_controller;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire output_y;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    integer i;
    reg expected_output;

    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i;
            #10;
            expected_output = (~reset) & enable & input_a & input_b;

            if (output_y === expected_output)
                $display("PASS: Test %0d", i);
            else
                $display("FAIL: Test %0d", i);
        end

        $display("Simulation completed.");
        $finish;
    end

endmodule
