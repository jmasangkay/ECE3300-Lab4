`timescale 1ns / 1ps

module reg_file_application_tb;

    reg clk = 0;
    reg [15:0] sw = 0;
    reg btnD = 0;

    wire [6:0] seg;
    wire [7:0] an;

    integer errors = 0;

    reg_file_application dut (
        .clk(clk),
        .sw(sw),
        .btnD(btnD),
        .seg(seg),
        .an(an)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Write data into a register
    task write_data;
        input [6:0] addr;
        input [3:0] value;

        begin
            sw[15] = 0;
            sw[10:4] = addr;
            sw[3:0] = value;

            #40;

            btnD = 1;
            #100;

            btnD = 0;
            #100;
        end
    endtask

    // Read and verify a register
    task check_data;
        input [6:0] addr;
        input [3:0] expected;

        begin
            sw[15] = 1;
            sw[10:4] = addr;

            #40;

            if (dut.data_r !== expected) begin
                errors = errors + 1;

                $display("FAIL: Address %d Expected %h Got %h",
                         addr, expected, dut.data_r);
            end
            else begin
                $display("PASS: Address %d Data %h",
                         addr, dut.data_r);
            end
        end
    endtask

    initial begin

        #100;

        // Test 1: Write to different registers
        write_data(0, 4'h5);
        write_data(25, 4'hA);
        write_data(127, 4'hF);

        // Test 2: Read stored values
        check_data(0, 4'h5);
        check_data(25, 4'hA);
        check_data(127, 4'hF);

        // Test 3: Overwrite a register
        write_data(25, 4'h3);

        check_data(25, 4'h3);
        check_data(0, 4'h5);
        check_data(127, 4'hF);

        // Test 4: Check seven-segment display
        check_data(0, 4'h5);

        if (seg !== 7'b0010010)
            errors = errors + 1;

        // Test 5: Check active display digit
        if (an !== 8'b11111110)
            errors = errors + 1;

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