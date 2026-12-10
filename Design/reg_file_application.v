`timescale 1ns / 1ps

module reg_file_application (
    input clk,
    input [15:0] sw,
    input btnD,
    output [6:0] seg,
    output [7:0] an
);

    reg [6:0] address_w = 0;
    reg [6:0] address_r = 0;

    wire [3:0] data_w;
    wire [3:0] data_r;
    wire WE;

    // Input data from switches
    assign data_w = sw[3:0];

    // Select write or read address
    always @(posedge clk) begin
        if (sw[15] == 1'b0)
            address_w <= sw[10:4];
        else
            address_r <= sw[10:4];
    end

    // Pushbutton circuit
    button button_down (
        .clk(clk),
        .in(btnD),
        .out(WE)
    );

    // 128 registers, 4 bits each
    reg_file #(
        .N(7),
        .BITS(4)
    ) register_file (
        .clk(clk),
        .WE(WE),
        .address_w(address_w),
        .address_r(address_r),
        .data_w(data_w),
        .data_r(data_r)
    );

    // Seven-segment display decoder
    hex2sseg display (
        .hex(data_r),
        .sseg(seg)
    );

    // Enable rightmost display digit
    assign an = 8'b11111110;

endmodule