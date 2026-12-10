`timescale 1ns / 1ps

module accumulator_application_tb;

    reg clk = 0;
    reg [15:0] sw = 0;
    reg btnD = 0;
    reg reset_n = 1;

    wire [6:0] seg;
    wire [7:0] an;

    integer errors = 0;

    accumulator_application dut (
        .clk(clk),
        .sw(sw),
        .btnD(btnD),
        .reset_n(reset_n),
        .seg(seg),
        .an(an)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Perform an operation
    task operation;
        input mode;
        input [3:0] value;
        input [3:0] expected;

        begin

            sw[15] = mode;
            sw[3:0] = value;

            #40;

            btnD = 1;
            #100;

            btnD = 0;
            #100;

            if (dut.Q !== expected) begin

                errors = errors + 1;

                $display("FAIL: Expected %h, Got %h",
                         expected, dut.Q);

            end
            else begin

                $display("PASS: Result = %h", dut.Q);

            end

        end
    endtask

    initial begin

        // Test 1: Reset
        #10;
        reset_n = 0;
        #40;
        reset_n = 1;
        #50;

        if (dut.Q !== 4'h0)
            errors = errors + 1;
        else
            $display("PASS: Reset");

        // Test 2: 0 + 3 = 3
        operation(0, 4'd3, 4'd3);

        // Test 3: 3 + 5 = 8
        operation(0, 4'd5, 4'd8);

        // Test 4: 8 - 2 = 6
        operation(1, 4'd2, 4'd6);

        // Test 5: 6 + 4 = 10
        operation(0, 4'd4, 4'd10);

        // Test 6: 10 - 5 = 5
        operation(1, 4'd5, 4'd5);

        // Test 7: Check display for number 5
        if (seg !== 7'b0010010)
            errors = errors + 1;
        else
            $display("PASS: Seven-segment display");

        // Test 8: Check active digit
        if (an !== 8'b11111110)
            errors = errors + 1;
        else
            $display("PASS: Active display digit");

        // Test 9: Final reset
        reset_n = 0;
        #40;

        if (dut.Q !== 4'h0)
            errors = errors + 1;
        else
            $display("PASS: Final reset");

        // Final results
        $display("------------------------");
        $display("Total errors = %0d", errors);

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TEST FAILED");

        $display("------------------------");

        $finish;

    end

endmodule