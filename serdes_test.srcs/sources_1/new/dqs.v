`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/23/2026 04:57:52 PM
// Design Name: 
// Module Name: dqs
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


module dqs (
    input ddr_clk,
    input ddr_div_clk,
    input i_delay_clk,
    input i_data,
    input i_reset_n,
    input i_dq,
    input dqs_capture,

    input  i_ce,
    input  i_inc,
    output o_delay_lock,
    output o_dq,
    output o_bitslip_mv
);


    wire [7:0] dqs_data;

    reg  [7:0] dqs_reg;
    reg        bitslip_mv;
    reg        dqs_capture_1d;

    assign o_bitslip_mv = bitslip_mv;


    always @(posedge ddr_div_clk or negedge i_reset_n) begin
        if (i_reset_n) begin
            dqs_reg <= 8'b0;
            bitslip_mv <= 1'b0;
            dqs_capture_1d <= 1'b0;
        end else begin
            if (dqs_capture) begin
                dqs_reg <= dqs_data;
                dqs_capture_1d <= 1'b1;
            end else begin
                bitslip_mv <= 1'b0;
                dqs_reg <= dqs_reg;
                dqs_capture_1d <= 1'b0;

                if (dqs_capture_1d) begin
                    if (dqs_reg != 8'h55) begin
                        bitslip_mv <= 1'b1;
                    end
                end
            end

        end
    end





    serdes_d81_rx dqs_rx (
        .data_in_from_pins(i_dq),  // input [0:0] data_in_from_pins
        .data_in_to_device(dqs_data),  // output [7:0] data_in_to_device
        .in_delay_reset(1'b0),  // input in_delay_reset                    
        .in_delay_data_ce(i_ce),  // input [0  :0] in_delay_data_ce      
        .in_delay_data_inc(i_inc),  // input [0  :0] in_delay_data_inc     

        .delay_locked(o_delay_lock), // output delay_locked                      
        .ref_clock(i_delay_clk),  // input ref_clock                         
        .bitslip(bitslip_mv),  // input bitslip                           
        .clk_in(ddr_clk),  // input clk_in                            
        .clk_div_in(ddr_div_clk),  // input clk_div_in                        
        .io_reset(i_reset_n)  // input io_reset
    );



    serdes_d81_tx dqs_tx (
        .data_out_from_device(8'haa),  // input [7:0] data_out_from_device
        .data_out_to_pins(o_dq),  // output [0:0] data_out_to_pins
        .clk_in(ddr_clk),  // input clk_in                            
        .clk_div_in(ddr_div_clk),  // input clk_div_in                        
        .io_reset(i_reset_n)  // input io_reset
    );
endmodule
