`timescale 1ns / 1ps

module accumulator_tb;

    reg clk = 0;
    reg reset_n = 1;
    reg load = 0;
    reg add_sub = 0;
    reg [3:0] X = 0;

    wire [3:0] Q;

    integer errors = 0;

    accumulator dut (
        .clk(clk),
        .reset_n(reset_n),
        .load(load),
        .add_sub(add_sub),
        .X(X),
        .Q(Q)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Perform operation
    task operation;
        input mode;
        input [3:0] value;
        input [3:0] expected;

        begin

            @(negedge clk);

            add_sub = mode;
            X = value;
            load = 1;

            @(negedge clk);
            load = 0;

            #1;

            if (Q !== expected) begin
                errors = errors + 1;
                $display("FAIL: Expected %h, Got %h",
                         expected, Q);
            end
            else
                $display("PASS: Result = %h", Q);

        end
    endtask

    initial begin

        // Test 1: Reset
        #2;
        reset_n = 0;
        #20;
        reset_n = 1;

        if (Q !== 4'h0)
            errors = errors + 1;
        else
            $display("PASS: Reset");

        // Test 2: 0 + 5 = 5
        operation(0, 4'd5, 4'd5);

        // Test 3: 5 + 3 = 8
        operation(0, 4'd3, 4'd8);

        // Test 4: 8 - 2 = 6
        operation(1, 4'd2, 4'd6);

        // Test 5: 6 - 4 = 2
        operation(1, 4'd4, 4'd2);

        // Test 6: Overflow
        // 2 + 15 = 17, wraps to 1
        operation(0, 4'd15, 4'd1);

        // Test 7: Underflow
        // 1 - 3 wraps to 14
        operation(1, 4'd3, 4'd14);

        // Test 8: Hold previous value
        @(negedge clk);
        load = 0;
        X = 4'd5;

        #30;

        if (Q !== 4'd14)
            errors = errors + 1;
        else
            $display("PASS: Hold value");

        // Test 9: Reset again
        reset_n = 0;
        #20;

        if (Q !== 4'd0)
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