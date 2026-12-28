`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 02:45:15 PM
// Design Name: 
// Module Name: tb_ddr_data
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


module tb_ddr_data ();

    parameter real DDR_CLK = 1_000_000_000.0 / (533.0 * 1_000_000.0);  // 533Mhz
    parameter real CLK = DDR_CLK * 4;  // 133Mhz

    reg i_clk = 0;
    reg i_ddr_clk = 1;
    reg i_ddr_strb = 'bz;
    reg i_ddr_data = 'bz;
    reg i_ddr_strb_delay = 'bz;
    reg reset_n = 0;

    reg [7:0] ddr_data_reg = 8'h39;
    reg i_ddr_data_delay = 1'bz;


    serdes dut (
        .i_clk     (i_clk),
        .reset_n   (reset_n),
        .i_ddr_clk (i_ddr_clk),
        .ddr_dqs   (i_ddr_strb),
        .i_ddr_strb(i_ddr_strb_delay),
        .i_ddr_data(i_ddr_data_delay)
    );

    always #(DDR_CLK / 2) i_ddr_clk = ~i_ddr_clk;
    always #(CLK / 2) i_clk = ~i_clk;


    task ddr_read(input [7:0] data);
        integer i;
        begin
            i_ddr_strb = 'bz;
            repeat (7) @(i_ddr_clk);
            i_ddr_strb = 0;
            @(i_ddr_clk);
            i_ddr_strb = 1;
            for (i = 0; i < 8; i = i + 1) begin
                i_ddr_data = data[i];
                @(i_ddr_clk);
                i_ddr_strb = ~i_ddr_strb;
            end
            i_ddr_strb = 'bz;
            i_ddr_data = 'bz;
        end
    endtask
    always @(i_ddr_strb) begin
        i_ddr_strb_delay <= #4.7 i_ddr_strb;
    end

    always @(i_ddr_data) begin
        i_ddr_data_delay <= #4.5 i_ddr_data;
    end

    initial begin
        #100 reset_n = 1;
        #1000 ddr_read(ddr_data_reg);
    end


endmodule
