`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 11:48:51 AM
// Design Name: 
// Module Name: IOBUF
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module IOBUF_DDR #(
    parameter DDR_DQ_DATA_WIDTH  = 32,
    parameter DDR_DQS_DATA_WIDTH = 4
) (
    input  [ DDR_DQ_DATA_WIDTH-1:0] i_dq,
    output [ DDR_DQ_DATA_WIDTH-1:0] o_dq,
    input  [DDR_DQS_DATA_WIDTH-1:0] i_dqs,
    output [DDR_DQS_DATA_WIDTH-1:0] o_dqs,
    input                           iobuf_t,
    inout  [ DDR_DQ_DATA_WIDTH-1:0] dq,
    inout  [DDR_DQS_DATA_WIDTH-1:0] dqs

);

    genvar i;

    generate
        for (i = 0; i < DDR_DQ_DATA_WIDTH; i = i + 1) begin : dq_io
            IOBUF dq_io (
                .O(i_dq[i]),  // 1-bit output: Buffer output
                .I(o_dq[i]),  // 1-bit input: Buffer input
                .IO(dq), // 1-bit inout: Buffer inout (connect directly to top-level port)
                .T(iobuf_t)  // 1-bit input: 3-state enable input
            );
        end
    endgenerate

    genvar j;

    generate
        for (j = 0; j < DDR_DQS_DATA_WIDTH; j = j + 1) begin : dqs_io
            IOBUF dqs_io (
                .O(i_dqs[j]),  // 1-bit output: Buffer output
                .I(o_dqs[j]),  // 1-bit input: Buffer input
                .IO(dqs), // 1-bit inout: Buffer inout (connect directly to top-level port)
                .T(iobuf_t)  // 1-bit input: 3-state enable input
            );
        end
    endgenerate

endmodule
