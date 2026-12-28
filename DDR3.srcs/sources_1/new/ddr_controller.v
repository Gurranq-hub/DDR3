`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 01:20:59 PM
// Design Name: 
// Module Name: ddr_controller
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


module ddr_controller #(
    parameter       PD    = 1'b1,
    parameter [2:0] WR_1  = 3'b100,
    parameter       DLL_R = 1'b1,
    parameter [3:0] CAS_L = 4'b0110,
    parameter       BT    = 1'b0,
    parameter [1:0] BL    = 2'b00,

    parameter       Q_off  = 1'b0,
    parameter       TDQS   = 1'b0,
    parameter [2:0] Rtt_N  = 3'b011,
    parameter       WL_OFF = 1'b0,
    parameter       WL_ON  = 1'b1,
    parameter [1:0] AL     = 2'b00,
    parameter [1:0] ODS    = 2'b00,
    parameter       DLL_E  = 1'b0,

    parameter [1:0] Rtt_D  = 2'b00,
    parameter       SRT    = 1'b0,
    parameter       ASR    = 1'b1,
    parameter [2:0] CWL    = 3'b001,
    parameter [1:0] MPR_RF = 2'b00
) (
    input ddr_clk_div,
    input reset_n,
    input wr,
    input rd,

    output            ddr_cs_n,
    output            ddr_we_n,
    output            ddr_ras_n,
    output            ddr_cas_n,
    output reg [15:0] ddr_addr,
    output reg [ 2:0] ddr_ba,
    output reg        ddr_odt,
    output reg        ddr_reset_n,
    output reg        ddr_cke


);



    //COMMAND PARAMETER
    localparam MRS = 4'b0000;  //cs,ras,cas,we
    localparam REF = 4'b0001;  //cs,ras,cas,we
    localparam SRE = 4'b0001;  //cs,ras,cas,we
    localparam SRX = 4'b0111;  //cs,ras,cas,we
    localparam PRE = 4'b0010;  //cs,ras,cas,we
    localparam PREA = 4'b0010;  //cs,ras,cas,we
    localparam ACT = 4'b0011;  //cs,ras,cas,we
    localparam WR = 4'b0100;  //cs,ras,cas,we
    localparam RD = 4'b0101;  //cs,ras,cas,we
    localparam NOP = 4'b0111;  //cs,ras,cas,we
    localparam ZQCL = 4'b0110;  //cs,ras,cas,we
    localparam ZQCS = 4'b0110;  //cs,ras,cas,we

    localparam T_RESET = 30000;
    localparam T_CKE = T_RESET * 3;
    localparam T_XPR = 20;
    localparam T_MRD = 2;
    localparam T_MOD = 6;
    localparam T_ZQINIT = 256;
    localparam T_DLLK = 256;
    localparam T_REFI = 1000;
    localparam T_RP = 4;
    localparam T_RFC = 15;
    localparam T_RCD = 4;





    // INITIALIZATION COMMAND TIMING
    localparam INIT_RESET = T_RESET;
    localparam INIT_CKE = INIT_RESET + T_CKE;
    localparam INIT_TXPR = INIT_CKE + T_XPR;
    localparam INIT_MRS2 = INIT_TXPR + T_MRD;
    localparam INIT_MRS3 = INIT_MRS2 + T_MRD;
    localparam INIT_MRS1 = INIT_MRS3 + T_MRD;
    localparam INIT_MRS0 = INIT_MRS1 + T_MRD;
    localparam INIT_ZQCL = INIT_MRS0 + T_MOD;

    localparam INIT_COUNT = INIT_ZQCL + T_ZQINIT;


    // DDR STATTUS
    localparam IDLE = 4'h0;
    localparam ACTIVE = 4'h1;
    localparam READ = 4'h2;
    localparam WRITE = 4'h3;
    localparam POWERDOWN = 4'h4;
    localparam PRECHARGE = 4'h5;
    localparam SELF_REFRESH = 4'h6;
    localparam REFRESH = 4'h7;
    localparam LEVELING = 4'h8;

    // cmd parameter
    localparam cmd_idle = 4'h0;
    localparam cmd_read = 4'h1;
    localparam cmd_write = 4'h2;
    localparam cmd_self_refresh = 4'h3;
    localparam cmd_refresh = 4'h4;
    localparam cmd_pde = 4'h5;

    reg [3:0] state;
    reg [3:0] state_next;
    reg [3:0] cmd;
    reg [3:0] command;

    reg [10:0] refresh_cnt;
    reg [10:0] state_cnt;
    reg refresh;
    reg s_refresh;
    reg power_down;


    assign ddr_cs_n  = (state_cnt == 11'h0) ? command[3] : 1'b0;
    assign ddr_ras_n = (state_cnt == 11'h0) ? command[2] : 1'b1;
    assign ddr_cas_n = (state_cnt == 11'h0) ? command[1] : 1'b1;
    assign ddr_we_n  = (state_cnt == 11'h0) ? command[0] : 1'b1;


    reg [31:0] init_cnt;
    reg init_done;
    reg leveling_done;

    wire [15:0] CODE_MR0 = {
        3'b0, PD, WR_1, DLL_R, 1'b0, CAS_L[3:1], BT, CAS_L[0], BL
    };

    wire [15:0] CODE_MR1_ON = {
        3'b0,
        Q_off,
        TDQS,
        1'b0,
        Rtt_N[2],
        1'b0,
        WL_ON,
        Rtt_N[1],
        ODS[1],
        AL,
        Rtt_N[0],
        ODS[0],
        DLL_E
    };
    wire [15:0] CODE_MR1_OFF = {
        3'b0,
        Q_off,
        TDQS,
        1'b0,
        Rtt_N[2],
        1'b0,
        WL_OFF,
        Rtt_N[1],
        ODS[1],
        AL,
        Rtt_N[0],
        ODS[0],
        DLL_E
    };
    wire [15:0] CODE_MR2 = {3'b0, 2'b0, Rtt_D, 1'b0, SRT, ASR, CWL, 3'b0};

    wire [15:0] CODE_MR3_MPR_OFF = {13'b0, 1'b0, MPR_RF};
    wire [15:0] CODE_MR3_MPR_ON = {13'b0, 1'b1, MPR_RF};

    reg [4:0] al_reg;

    always @(*) begin
        al_reg = 4'h0;
        case (AL)
            2'b00:   al_reg = 4'b0;
            2'b01:   al_reg = (CAS_L + 1 - 1);
            2'b10:   al_reg = (CAS_L + 1 - 2);
            2'b11:   al_reg = 4'b0;
            default: al_reg = 4'b0;
        endcase
    end


    always @(posedge ddr_clk_div or negedge reset_n) begin
        if (!reset_n) begin
            init_cnt  <= 32'h0;
            init_done <= 1'b0;
        end else if (!init_done) begin
            if (init_cnt >= INIT_COUNT - 1) begin
                init_cnt  <= 32'h0;
                init_done <= 1'b1;
            end else begin
                init_cnt <= init_cnt + 1'b1;
            end
        end
    end




    always @(posedge ddr_clk_div or negedge reset_n) begin
        if (!reset_n) begin
            refresh_cnt <= 11'h0;
            refresh <= 1'b0;
            s_refresh <= 1'b0;
        end else begin
            if (refresh_cnt == T_REFI - 1'b1) begin
                refresh_cnt <= 11'h0;
                refresh <= 1'd1;
            end else begin
                refresh_cnt <= refresh_cnt + 1'b1;
                refresh <= 1'b0;
            end
        end
    end

    always @(posedge ddr_clk_div or negedge reset_n) begin
        if (!reset_n) begin
            cmd <= 4'h0;
        end else begin
            if (refresh) begin
                cmd <= cmd_refresh;
            end else if (s_refresh) begin
                cmd <= cmd_self_refresh;
            end else if (rd) begin
                cmd <= cmd_read;
            end else if (wr) begin
                cmd <= cmd_write;
            end else if (power_down) begin
                cmd <= power_down;
            end
        end
    end


    always @(posedge ddr_clk_div or negedge reset_n) begin
        if (!reset_n) begin
            state_cnt <= 11'h0;
        end else begin
            if (state != state_next) begin
                state_cnt <= 11'h0;
            end else begin
                state_cnt <= state_cnt + 1'b1;
            end
        end
    end

    always @(*) begin
        state_next = state;
        command = NOP;
        ddr_ba = 3'h0;
        ddr_addr = 16'h00;
        ddr_odt = 1'b0;
        ddr_reset_n = 1;
        ddr_cke = 1;
        if (!init_done) begin
            case (init_cnt)
                INIT_RESET: begin
                    ddr_reset_n = 0;
                    ddr_cke = 0;
                end
                INIT_CKE: begin
                    ddr_reset_n = 0;
                    ddr_cke = 0;
                end

                INIT_TXPR: begin
                    command = NOP;
                end
                INIT_MRS2: begin
                    command  = MRS;
                    ddr_addr = CODE_MR2;
                    ddr_ba   = 3'b010;
                end
                INIT_MRS3: begin
                    command  = MRS;
                    ddr_addr = CODE_MR3_MPR_OFF;
                    ddr_ba   = 3'b011;
                end
                INIT_MRS1: begin
                    command  = MRS;
                    ddr_addr = CODE_MR1_OFF;
                    ddr_ba   = 3'b001;
                end
                INIT_MRS0: begin
                    command  = MRS;
                    ddr_addr = CODE_MR0;
                    ddr_ba   = 3'b000;
                end
                INIT_ZQCL: begin
                    ddr_addr[10] = 1'b1;
                    command = ZQCL;
                end

                default: command = NOP;
            endcase
        end else begin
            case (state)
                IDLE: begin
                    if (cmd == cmd_read) begin
                        state_next = ACTIVE;
                    end else if (cmd == cmd_write) begin
                        state_next = ACTIVE;
                    end else if (cmd == cmd_self_refresh) begin
                        state_next = SELF_REFRESH;
                    end else if (cmd == cmd_refresh) begin
                        state_next = REFRESH;
                    end else if (cmd == cmd_pde) begin
                        state_next = POWERDOWN;
                    end else begin
                        state_next = IDLE;
                    end


                    if (!leveling_done) begin
                        command = MRS;
                    end else begin
                        command = NOP;
                    end
                end
                ACTIVE: begin
                    if (state_cnt == T_RCD - 1 && cmd_read) begin
                        state_next = READ;
                    end else if (state_cnt == T_RCD - 1 && cmd_read) begin
                        state_next = WRITE;
                    end
                end
                READ: begin
                    if (state_cnt == (al_reg + CAS_L) / 4) begin
                        state_next = PRECHARGE;
                    end else begin
                        state_next = READ;
                    end
                end
                WRITE: begin
                    if (state_cnt == (al_reg + CWL) / 4) begin
                        state_next = PRECHARGE;
                    end else begin
                        state_next = WRITE;
                    end
                end
                REFRESH: begin
                    if (state_cnt == T_RFC - 1) begin
                        state_next = IDLE;
                    end else begin
                        state_next = REFRESH;
                    end
                end
                default: state_next = state;
            endcase
        end
    end


    always @(posedge ddr_clk_div or negedge reset_n) begin
        if (!reset_n) begin
            state <= IDLE;
        end else begin
            state <= state_next;
        end
    end


endmodule
