`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/23/2026 03:26:21 PM
// Design Name: 
// Module Name: top_clk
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


module top_clk (
    input clk_p,
    input clk_n,
    input reset_n,

    output clk_locked,
    output clk_133,
    output clk_533,
    output delay_clk
);



    clk_wiz_0 ddr_clk (
        // Clock out ports
        .clk_out1 (clk_133),     // output clk_out1 , 133
        .clk_out2 (clk_533),     // output clk_out2 , 533
        // Status and control signals
        .resetn   (reset_n),     // input resetn
        .locked   (clk_locked),  // output locked
        // Clock in ports
        .clk_in1_p(clk_p),   // input clk_in1_p
        .clk_in1_n(clk_n)    // input clk_in1_n
    );



    clk_wiz_1 inst_delay_clk (
        // Clock out ports
        .clk_out1 (delay_clk),   // output clk_out1
        // Status and control signals
        .resetn   (reset_n),     // input resetn
        .locked   (),     // output locked
        // Clock in ports
        .clk_in1_p(clk_p),  // input clk_in1_p
        .clk_in1_n(clk_n)   // input clk_in1_n
    );
endmodule
