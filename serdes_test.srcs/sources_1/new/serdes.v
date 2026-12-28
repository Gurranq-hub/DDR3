`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 01:22:03 PM
// Design Name: 
// Module Name: serdes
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


module serdes (
    input i_clk,
    input i_200_clk,
    input reset_n,
    input i_ddr_clk,
    input i_ddr_strb,
    input i_ddr_data
);


    wire [7:0] ddr_data_paller;
    wire RDY;
    wire delay_ddr_strb;
    wire delay_ddr_data;

    (* IODELAY_GROUP = "DDR" *)
    // Specifies group name for associated IDELAYs/ODELAYs and IDELAYCTRL
    IDELAYCTRL IDELAYCTRL_inst (
        .RDY   (RDY),        // 1-bit output: Ready output
        .REFCLK(i_clk_200),  // 1-bit input: Reference clock input
        .RST   (~reset_n)    // 1-bit input: Active high reset input
    );


    (* IODELAY_GROUP = "DDR" *)
    // Specifies group name for associated IDELAYs/ODELAYs and IDELAYCTRL

    IDELAYE2 #(
        .CINVCTRL_SEL("FALSE"),  // Enable dynamic clock inversion (FALSE, TRUE)
        .DELAY_SRC("IDATAIN"),  // Delay input (IDATAIN, DATAIN)
        .HIGH_PERFORMANCE_MODE("FALSE"), // Reduced jitter ("TRUE"), Reduced power ("FALSE")
        .IDELAY_TYPE("FIXED"),  // FIXED, VARIABLE, VAR_LOAD, VAR_LOAD_PIPE
        .IDELAY_VALUE(6),  // Input delay tap setting (0-31)
        .PIPE_SEL("FALSE"),  // Select pipelined mode, FALSE, TRUE
        .REFCLK_FREQUENCY(200.0),        // IDELAYCTRL clock input frequency in MHz (190.0-210.0, 290.0-310.0).
        .SIGNAL_PATTERN("DATA")  // DATA, CLOCK input signal
    ) IDELAYE2_strb_inst (
        .CNTVALUEOUT(),  // 5-bit output: Counter value output
        .DATAOUT(delay_ddr_strb),  // 1-bit output: Delayed data output
        .C(i_clk),  // 1-bit input: Clock input
        .CE(1'b1),  // 1-bit input: Active high enable increment/decrement input
        .CINVCTRL(1'b0),  // 1-bit input: Dynamic clock inversion input
        .CNTVALUEIN(5'b0),  // 5-bit input: Counter value input
        .DATAIN(1'b0),  // 1-bit input: Internal delay data input
        .IDATAIN(i_ddr_strb),  // 1-bit input: Data input from the I/O
        .INC(1'b0),  // 1-bit input: Increment / Decrement tap delay input
        .LD(1'b0),  // 1-bit input: Load IDELAY_VALUE input
        .LDPIPEEN(1'b0),       // 1-bit input: Enable PIPELINE register to load data input
        .REGRST(1'b0)  // 1-bit input: Active-high reset tap-delay input
    );

    IDELAYE2 #(
        .CINVCTRL_SEL("FALSE"),  // Enable dynamic clock inversion (FALSE, TRUE)
        .DELAY_SRC("IDATAIN"),  // Delay input (IDATAIN, DATAIN)
        .HIGH_PERFORMANCE_MODE("FALSE"), // Reduced jitter ("TRUE"), Reduced power ("FALSE")
        .IDELAY_TYPE("FIXED"),  // FIXED, VARIABLE, VAR_LOAD, VAR_LOAD_PIPE
        .IDELAY_VALUE(0),  // Input delay tap setting (0-31)
        .PIPE_SEL("FALSE"),  // Select pipelined mode, FALSE, TRUE
        .REFCLK_FREQUENCY(200.0),        // IDELAYCTRL clock input frequency in MHz (190.0-210.0, 290.0-310.0).
        .SIGNAL_PATTERN("DATA")  // DATA, CLOCK input signal
    ) IDELAYE2_data_inst (
        .CNTVALUEOUT(),  // 5-bit output: Counter value output
        .DATAOUT(delay_ddr_data),  // 1-bit output: Delayed data output
        .C(i_clk),  // 1-bit input: Clock input
        .CE(1'b1),  // 1-bit input: Active high enable increment/decrement input
        .CINVCTRL(1'b0),  // 1-bit input: Dynamic clock inversion input
        .CNTVALUEIN(5'b0),  // 5-bit input: Counter value input
        .DATAIN(1'b0),  // 1-bit input: Internal delay data input
        .IDATAIN(i_ddr_data),  // 1-bit input: Data input from the I/O
        .INC(1'b0),  // 1-bit input: Increment / Decrement tap delay input
        .LD(1'b0),  // 1-bit input: Load IDELAY_VALUE input
        .LDPIPEEN(1'b0),       // 1-bit input: Enable PIPELINE register to load data input
        .REGRST(1'b0)  // 1-bit input: Active-high reset tap-delay input
    );



    ISERDESE2 #(
        .DATA_RATE("DDR"),  // DDR, SDR
        .DATA_WIDTH(4),  // Parallel data width (2-8,10,14)
        .DYN_CLKDIV_INV_EN("FALSE"), // Enable DYNCLKDIVINVSEL inversion (FALSE, TRUE)
        .DYN_CLK_INV_EN("FALSE"),    // Enable DYNCLKINVSEL inversion (FALSE, TRUE)
        // INIT_Q1 - INIT_Q4: Initial value on the Q outputs (0/1)
        .INIT_Q1(1'b0),
        .INIT_Q2(1'b0),
        .INIT_Q3(1'b0),
        .INIT_Q4(1'b0),
        .INTERFACE_TYPE("MEMORY"),   // MEMORY, MEMORY_DDR3, MEMORY_QDR, NETWORKING, OVERSAMPLE
        .IOBDELAY("NONE"),  // NONE, BOTH, IBUF, IFD
        .NUM_CE(2),  // Number of clock enables (1,2)
        .OFB_USED("FALSE"),  // Select OFB path (FALSE, TRUE)
        .SERDES_MODE("MASTER"),  // MASTER, SLAVE
        // SRVAL_Q1 - SRVAL_Q4: Q output values when RST is used (0/1)
        .SRVAL_Q1(1'b0),
        .SRVAL_Q2(1'b0),
        .SRVAL_Q3(1'b0),
        .SRVAL_Q4(1'b0)
    ) ISERDESE2_inst (
        .O(O),  // 1-bit output: Combinatorial output
        // Q1 - Q8: 1-bit (each) output: Registered data outputs
        .Q1(ddr_data_paller[7]),
        .Q2(ddr_data_paller[6]),
        .Q3(ddr_data_paller[5]),
        .Q4(ddr_data_paller[4]),
        .Q5(ddr_data_paller[3]),
        .Q6(ddr_data_paller[2]),
        .Q7(ddr_data_paller[1]),
        .Q8(ddr_data_paller[0]),
        // SHIFTOUT1, SHIFTOUT2: 1-bit (each) output: Data width expansion output ports
        .SHIFTOUT1(),
        .SHIFTOUT2(),
        .BITSLIP(1'b0),           // 1-bit input: The BITSLIP pin performs a Bitslip operation synchronous to
        // CLKDIV when asserted (active High). Subsequently, the data seen on the Q1
        // to Q8 output ports will shift, as in a barrel-shifter operation, one
        // position every time Bitslip is invoked (DDR operation is different from
        // SDR).

        // CE1, CE2: 1-bit (each) input: Data register clock enable inputs
        .CE1(1'b1),
        .CE2(1'b1),
        .CLKDIVP(1'b0),  // 1-bit input: TBD
        // Clocks: 1-bit (each) input: ISERDESE2 clock input ports
        .CLK(delay_ddr_strb),  // 1-bit input: High-speed clock
        .CLKB(~delay_ddr_strb),  // 1-bit input: High-speed secondary clock
        .CLKDIV(i_clk),  // 1-bit input: Divided clock
        .OCLK(i_ddr_clk),                 // 1-bit input: High speed output clock used when INTERFACE_TYPE="MEMORY" 
        // Dynamic Clock Inversions: 1-bit (each) input: Dynamic clock inversion pins to switch clock polarity
        .DYNCLKDIVSEL(1'b0),  // 1-bit input: Dynamic CLKDIV inversion
        .DYNCLKSEL(1'b0),  // 1-bit input: Dynamic CLK/CLKB inversion
        // Input Data: 1-bit (each) input: ISERDESE2 data input ports
        .D(delay_ddr_data),  // 1-bit input: Data input
        .DDLY(1'b0),  // 1-bit input: Serial data from IDELAYE2
        .OFB(1'b0),  // 1-bit input: Data feedback from OSERDESE2
        .OCLKB(~i_ddr_clk),  // 1-bit input: High speed negative edge output clock
        .RST(~reset_n),  // 1-bit input: Active high asynchronous reset
        // SHIFTIN1, SHIFTIN2: 1-bit (each) input: Data width expansion input ports
        .SHIFTIN1(1'b0),
        .SHIFTIN2(1'b0)
    );
endmodule
