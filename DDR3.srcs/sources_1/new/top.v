`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 10:53:29 AM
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


module top #(
    parameter DDR_DQ_DATA_WIDTH  = 32,
    parameter DDR_DQS_DATA_WIDTH = 4,
    parameter DDR_DM_DATA_WIDTH  = 4
) (
    input clk_p,
    input clk_n,
    input reset_n,


    inout  [ DDR_DQ_DATA_WIDTH-1:0] dq,
    inout  [DDR_DQS_DATA_WIDTH-1:0] dqs,
    output [ DDR_DM_DATA_WIDTH-1:0] dm
);

    reg  serdes_reset;

    wire locked_1;
    wire locked_2;

    wire ddr_clk_div;
    wire ddr_clk;
    wire ddr_delay_clk;

    clk_wiz_0 inst_ddr_clk (
        // Clock out ports
        .ddr_clk_div(ddr_clk_div),  // output ddr_clk_div
        .ddr_clk    (ddr_clk),      // output ddr_clk
        // Status and control signals
        .resetn     (reset_n),      // input resetn
        .locked     (locked_1),     // output locked
        // Clock in ports
        .clk_in1_p  (clk_p),        // input clk_in1_p
        .clk_in1_n  (clk_n)         // input clk_in1_n
    );

    clk_wiz_1 inst_clk (
        // Clock out ports
        .ddr_delay_clk(ddr_delay_clk),  // output ddr_delay_clk
        .clk          (clk),            // output clk
        // Status and control signals
        .reset        (reset_n),        // input reset
        .locked       (locked_2),       // output locked
        // Clock in ports
        .clk_in1_p    (clk_p),          // input clk_in1_p
        .clk_in1_n    (clk_n)           // input clk_in1_n
    );



    always @(posedge clk or negedge reset_n) begin
        if (reset_n) begin
            serdes_reset <= 1'b0;
        end else begin
            serdes_reset <= locked_1 & locked_2;
        end
    end


    wire [127:0] w_dq_tx_data_0;
    wire [127:0] w_dq_rx_data_0;
    wire [ 31:0] w_dqs_tx_data_0;
    wire [ 31:0] w_dqs_rx_data_0;
    wire [ 15:0] w_i_dq_0;
    wire [ 15:0] w_o_dq_0;
    wire [  3:0] w_i_dqs_0;
    wire [  3:0] w_o_dqs_0;

    wire [127:0] w_dq_tx_data_1;
    wire [127:0] w_dq_rx_data_1;
    wire [ 31:0] w_dqs_tx_data_1;
    wire [ 31:0] w_dqs_rx_data_1;
    wire [ 15:0] w_i_dq_1;
    wire [ 15:0] w_o_dq_1;
    wire [  3:0] w_i_dqs_1;
    wire [  3:0] w_o_dqs_1;


    // ddr low 16bit
    ddr_phy inst_ddr_phy_0 (
        .ddr_clk(ddr_clk),
        .ddr_clk_div(ddr_clk_div),
        .delay_clk(delay_clk),
        .reset(serdes_reset),
        .reset_n(reset_n),

        .dq_tx_data(w_dq_tx_data_0),
        .dq_rx_data(w_dq_rx_data_0),
        .dqs_tx_data(w_dqs_tx_data_0),
        .dqs_rx_data(w_dqs_rx_data_0),
        .i_dq(w_i_dq_0),
        .o_dq(w_o_dq_0),
        .i_dqs(w_i_dqs_0),
        .o_dqs(w_o_dqs_0)

    );

    // ddr high 16bit
    ddr_phy inst_ddr_phy_1 (
        .ddr_clk(ddr_clk),
        .ddr_clk_div(ddr_clk_div),
        .delay_clk(delay_clk),
        .reset(serdes_reset),
        .reset_n(reset_n),

        .dq_tx_data(w_dq_tx_data_1),
        .dq_rx_data(w_dq_rx_data_1),
        .dqs_tx_data(w_dqs_tx_data_1),
        .dqs_rx_data(w_dqs_rx_data_1),
        .i_dq(w_i_dq_1),
        .o_dq(w_o_dq_1),
        .i_dqs(w_i_dqs_1),
        .o_dqs(w_o_dqs_1)

    );



    IOBUF_DDR #(
        .DDR_DQ_DATA_WIDTH (DDR_DQ_DATA_WIDTH),
        .DDR_DQS_DATA_WIDTH(DDR_DQS_DATA_WIDTH)
    ) inst_iobuf (
        .i_dq({w_i_dq_1, w_i_dq_0}),
        .o_dq({w_i_dq_1, w_o_dq_0}),
        .i_dqs({w_i_dqs_1[1:0], w_i_dqs_0[1:0]}),
        .o_dqs({w_i_dqs_1[1:0], w_o_dqs_0[1:0]}),
        .iobuf_t(w_iobuf_t),
        .dq(dq),
        .dqs(dqs)

    );


endmodule
