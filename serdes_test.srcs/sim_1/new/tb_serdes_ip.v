`timescale 1ns / 1ps

module tb_serdes_ip ();

    reg clk_p;
    reg clk_n;
    reg reset_n;
    reg ddr_dq;
    reg i_ddr_strb;
    reg dq_delay;
    reg dqs_delay;
    reg dqs_capture;

    reg [7:0] ddr_data_reg = 8'h39;

    wire o_dq;

    always #2.5 clk_p = ~clk_p;
    always #2.5 clk_n = ~clk_n;

    top dut (
        .clk_p      (clk_p),
        .clk_n      (clk_n),
        .ddr_dqs    (dqs_delay),
        .reset_n    (reset_n),
        .ddr_dq     (dq_delay),
        .dqs_capture(dqs_capture),
        .o_dq       (o_dq)
    );

    task ddr_read(input [7:0] data);
        integer i;
        begin
            i_ddr_strb = 1'b0;

            repeat (7) @(dut.ddr_clk);

            i_ddr_strb = 1'b0;

            @(dut.ddr_clk);
            i_ddr_strb = 1'b1;

            for (i = 0; i < 8; i = i + 1) begin
                ddr_dq = data[i];

                @(dut.ddr_clk);
                i_ddr_strb = ~i_ddr_strb;
            end

            i_ddr_strb = 1'b0;
            ddr_dq     = 1'b0;
        end
    endtask

    initial begin
        clk_p       = 1'b0;
        clk_n       = 1'b1;
        reset_n     = 1'b0;
        ddr_dq      = 1'b0;
        i_ddr_strb  = 1'b0;
        dqs_capture = 1'b0;

        $monitor("[%0t] dqs_reg = %b", $time, dut.inst_ddr_dqs.dqs_reg);

        #100;
        reset_n = 1'b1;
        wait (dut.clk_lock == 1'b1);


        repeat (10) begin

            // 100 CLKDIV cycles delay
            repeat (100) @(posedge dut.ddr_div_clk);

            // DDR READ
            ddr_read(ddr_data_reg);

            // 2 CLKDIV cycles delay
            repeat (1) @(posedge dut.ddr_div_clk);

            // DQS capture enable
            dqs_capture <= 1'b1;

            // Capture for 1 CLKDIV cycle
            @(posedge dut.ddr_div_clk);
            dqs_capture <= 1'b0;

        end
    end

    always @(dut.ddr_clk) begin
        dq_delay <= ddr_dq;
    end

    always @(dut.ddr_clk) begin
        dqs_delay <= i_ddr_strb;
    end

endmodule
