`timescale 1ns / 1ps

module button #(
    parameter N = 3
)(
    input wire clk,
    input wire btn,
    output wire pulse
);

    reg [N-1:0] shift_reg = 0;

    always @(posedge clk) begin
        shift_reg <= {btn, shift_reg[N-1:1]};
    end

    assign pulse = (shift_reg == {{(N-1){1'b1}}, 1'b0});

endmodule