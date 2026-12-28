vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/xpm
vlib questa_lib/msim/xil_defaultlib

vmap xpm questa_lib/msim/xpm
vmap xil_defaultlib questa_lib/msim/xil_defaultlib

vlog -work xpm -64 -incr -mfcu  -sv "+incdir+../../../../../../../tools/Xilinx/2025.2/data/rsb/busdef" "+incdir+../../../../DDR3.gen/sources_1/ip/clk_wiz_1" \
"/home/shkim/tools/Xilinx/2025.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../../tools/Xilinx/2025.2/data/rsb/busdef" "+incdir+../../../../DDR3.gen/sources_1/ip/clk_wiz_1" \
"../../../../DDR3.gen/sources_1/ip/clk_wiz_1/clk_wiz_1_sim_netlist.v" \


vlog -work xil_defaultlib \
"glbl.v"

