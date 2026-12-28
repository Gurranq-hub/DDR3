`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/23/2026 09:45:12 AM
// Design Name: 
// Module Name: serdes_ip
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


module serdes_ip (
    input ddr_clk,
    input ddr_div_clk,
    input i_delay_clk,
    input i_data,
    input i_reset_n,
    input i_dq,
    input o_bitslip_mv,

    input  i_ce,
    input  i_inc,
    output o_delay_lock,
    output o_dq
);


    wire [7:0] ddr_data;


    serdes_d81_rx ddr_rx (
        .data_in_from_pins(i_dq),  // input [0:0] data_in_from_pins
        .data_in_to_device(ddr_data),  // output [7:0] data_in_to_device
        .in_delay_reset(1'b0),  // input in_delay_reset                    
        .in_delay_data_ce(i_ce),  // input [0  :0] in_delay_data_ce      
        .in_delay_data_inc(i_inc),  // input [0  :0] in_delay_data_inc     

        .delay_locked(o_delay_lock), // output delay_locked                      
        .ref_clock(i_delay_clk),  // input ref_clock                         
        .bitslip(o_bitslip_mv),  // input bitslip                           
        .clk_in(ddr_clk),  // input clk_in                            
        .clk_div_in(ddr_div_clk),  // input clk_div_in                        
        .io_reset(i_reset_n)  // input io_reset
    );



    serdes_d81_tx ddr_tx (
        .data_out_from_device(8'haa),  // input [7:0] data_out_from_device
        .data_out_to_pins(o_dq),  // output [0:0] data_out_to_pins
        .clk_in(ddr_clk),  // input clk_in                            
        .clk_div_in(ddr_div_clk),  // input clk_div_in                        
        .io_reset(i_reset_n)  // input io_reset
    );



endmodule
