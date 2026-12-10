`timescale 1ns / 1ps

module reg_file_tb;

    reg clk = 0;
    reg WE = 0;

    reg [6:0] address_w = 0;
    reg [6:0] address_r = 0;

    reg [3:0] data_w = 0;
    wire [3:0] data_r;

    integer errors = 0;
    integer i;

    // Instantiate register file
    reg_file #(
        .N(7),
        .BITS(4)
    ) dut (
        .clk(clk),
        .WE(WE),
        .address_w(address_w),
        .address_r(address_r),
        .data_w(data_w),
        .data_r(data_r)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Write operation
    task write_data;
        input [6:0] addr;
        input [3:0] value;

        begin
            @(negedge clk);
            address_w = addr;
            data_w = value;
            WE = 1;

            @(negedge clk);
            WE = 0;
        end
    endtask

    // Read and verify operation
    task check_data;
        input [6:0] addr;
        input [3:0] expected;

        begin
            address_r = addr;
            #10;

            if (data_r !== expected) begin
                errors = errors + 1;

                $display("FAIL: Address %d Expected %h Got %h",
                         addr, expected, data_r);
            end
            else begin
                $display("PASS: Address %d Data %h",
                         addr, data_r);
            end
        end
    endtask

    initial begin

        // Test 1: Write to all 128 registers
        for (i = 0; i < 128; i = i + 1)
            write_data(i, i % 16);

        // Test 2: Read all 128 registers
        for (i = 0; i < 128; i = i + 1)
            check_data(i, i % 16);

        // Test 3: Overwrite selected registers
        write_data(0, 4'hA);
        write_data(63, 4'hB);
        write_data(127, 4'hC);

        check_data(0, 4'hA);
        check_data(63, 4'hB);
        check_data(127, 4'hC);

        // Test 4: Verify other registers
        check_data(1, 4'h1);
        check_data(62, 4'hE);
        check_data(126, 4'hE);

        // Test 5: Verify write enable
        @(negedge clk);
        WE = 0;
        address_w = 0;
        data_w = 4'hF;

        #20;
        check_data(0, 4'hA);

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