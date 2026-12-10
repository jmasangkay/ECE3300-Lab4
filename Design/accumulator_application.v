`timescale 1ns / 1ps

module accumulator_application (
    input clk,
    input [15:0] sw,
    input btnD,
    input reset_n,
    output [6:0] seg,
    output [7:0] an
);

    wire load;
    wire [3:0] X;
    wire [3:0] Q;
    wire add_sub;

    // Switch connections
    assign X = sw[3:0];
    assign add_sub = sw[15];

    // Pushbutton pulse generator
    button button_down (
        .clk(clk),
        .in(btnD),
        .out(load)
    );

    // 4-bit accumulator
    accumulator acc (
        .clk(clk),
        .reset_n(reset_n),
        .load(load),
        .add_sub(add_sub),
        .X(X),
        .Q(Q)
    );

    // Seven-segment display
    hex2sseg display (
        .hex(Q),
        .sseg(seg)
    );

    // Enable rightmost display digit
    assign an = 8'b11111110;

endmodule