`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 10:53:43 AM
// Design Name: 
// Module Name: ddr_phy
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


module ddr_phy (
    input ddr_clk,
    input ddr_clk_div,
    input delay_clk,
    input reset,
    input reset_n,

    input  [127:0] dq_tx_data,
    output [127:0] dq_rx_data,
    input  [ 31:0] dqs_tx_data,
    output [ 31:0] dqs_rx_data,
    input  [ 15:0] i_dq,
    output [ 15:0] o_dq,
    input  [  3:0] i_dqs,
    output [  3:0] o_dqs

);


    dq_rx_81 dq_rx (
        .data_in_from_pins(i_dq),  // input [15:0] data_in_from_pins
        .data_in_to_device(dq_rx_data),  // output [127:0] data_in_to_device
        .in_delay_reset(1'b0),  // input in_delay_reset                    
        .in_delay_data_ce(1'b0),  // input [15  :0] in_delay_data_ce      
        .in_delay_data_inc(1'b0),  // input [15  :0] in_delay_data_inc     

        .delay_locked(),  // output delay_locked                      
        .ref_clock(delay_clk),  // input ref_clock                         
        .bitslip(),  // input bitslip                           
        .clk_in(ddr_clk),  // input clk_in                            
        .clk_div_in(ddr_clk_div),  // input clk_div_in                        
        .io_reset(reset)  // input io_reset
    );

    dq_tx_81 dq_tx (
        .data_out_from_device(dq_tx_data), // input [127:0] data_out_from_device
        .data_out_to_pins(o_dq),  // output [15:0] data_out_to_pins
        .clk_in(ddr_clk),  // input clk_in                            
        .clk_div_in(ddr_clk_div),  // input clk_div_in                        
        .io_reset(reset)  // input io_reset
    );



    dqs_rx_81 dqs_rx (
        .data_in_from_pins(i_dqs),  // input [7:0] data_in_from_pins
        .data_in_to_device(dqs_rx_data),  // output [31:0] data_in_to_device
        .in_delay_reset(1'b0),  // input in_delay_reset                    
        .in_delay_data_ce(1'b0),  // input [7  :0] in_delay_data_ce      
        .in_delay_data_inc(1'b0),  // input [7  :0] in_delay_data_inc     

        .delay_locked(delay_locked), // output delay_locked                      
        .ref_clock(delay_clk),  // input ref_clock                         
        .bitslip(1'b0),  // input bitslip                           
        .clk_in(ddr_clk),  // input clk_in                            
        .clk_div_in(ddr_clk_div),  // input clk_div_in                        
        .io_reset(reset)  // input io_reset
    );

    dqs_tx_81 dqs_tx (
        .data_out_from_device(dqs_tx_data), // input [31:0] data_out_from_device
        .data_out_to_pins(o_dqs),  // output [3:0] data_out_to_pins
        .clk_in(ddr_clk),  // input clk_in                            
        .clk_div_in(ddr_clk_div),  // input clk_div_in                        
        .io_reset(reset)  // input io_reset
    );





endmodule
