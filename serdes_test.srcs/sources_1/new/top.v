`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/23/2026 03:31:02 PM
// Design Name: 
// Module Name: top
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


module top (
    input clk_p,
    input clk_n,
    input reset_n,
    input ddr_dq,
    input ddr_dqs,
    input dqs_capture,

    output o_dq
);

    wire clk_lock;
    wire ddr_clk;
    wire ddr_div_clk;
    wire delay_clk;
    wire o_delay_lock;
    wire w_bitslip_mv;

    top_clk inst_clk (
        .clk_p  (clk_p),
        .clk_n  (clk_n),
        .reset_n(reset_n),

        .clk_locked(clk_lock),
        .clk_133(ddr_div_clk),
        .clk_533(ddr_clk),
        .delay_clk(delay_clk)
    );
    serdes_ip inst_ddr_dq (
        .ddr_clk(ddr_clk),
        .ddr_div_clk(ddr_div_clk),
        .i_delay_clk(delay_clk),
        .i_data(),
        .i_reset_n(~clk_lock),
        .i_dq(ddr_dq),
        .o_bitslip_mv(w_bitslip_mv),

        .i_ce(1'b0),
        .i_inc(1'b0),
        .o_delay_lock(o_delay_lock),
        .o_dq(o_dq)
    );
    dqs inst_ddr_dqs (
        .ddr_clk(ddr_clk),
        .ddr_div_clk(ddr_div_clk),
        .i_delay_clk(delay_clk),
        .i_data(),
        .i_reset_n(~clk_lock),
        .i_dq(ddr_dqs),
        .dqs_capture(dqs_capture),

        .i_ce(1'b0),
        .i_inc(1'b0),
        .o_delay_lock(o_delay_lock),
        .o_dq(o_dq),
        .o_bitslip_mv(w_bitslip_mv)
    );
endmodule
