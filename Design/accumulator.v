`timescale 1ns / 1ps

module accumulator (
    input clk,
    input reset_n,
    input load,
    input add_sub,
    input [3:0] X,
    output reg [3:0] Q
);

    wire [3:0] result;

    // Addition or subtraction
    assign result = add_sub ? (Q - X) : (Q + X);

    // 4-bit accumulator register
    always @(posedge clk or negedge reset_n) begin

        if (!reset_n)
            Q <= 4'b0000;

        else if (load)
            Q <= result;

    end

endmodule