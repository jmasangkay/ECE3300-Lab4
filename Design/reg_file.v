`timescale 1ns / 1ps

module reg_file #(
    parameter N = 7,
    parameter BITS = 4
)(
    input clk,
    input WE,
    input [N-1:0] address_w,
    input [N-1:0] address_r,
    input [BITS-1:0] data_w,
    output [BITS-1:0] data_r
);

    localparam ROWS = 2**N;

    wire [0:ROWS-1] write_en;
    wire [0:ROWS-1] read_en;
    wire [BITS-1:0] Q [0:ROWS-1];

    // Write address decoder
    decoder_generic #(.N(N)) write_decoder (
        .w(address_w),
        .en(WE),
        .y(write_en)
    );

    // Read address decoder
    decoder_generic #(.N(N)) read_decoder (
        .w(address_r),
        .en(1'b1),
        .y(read_en)
    );

    // Generate individual registers
    genvar i;

    generate
        for (i = 0; i < ROWS; i = i + 1) begin : registers

            simple_register_load #(.N(BITS)) storage (
                .clk(clk),
                .load(write_en[i]),
                .I(data_w),
                .Q(Q[i])
            );

            // Tri-state buffer
            assign data_r = read_en[i] ?
                            Q[i] : {BITS{1'bz}};

        end
    endgenerate

endmodule