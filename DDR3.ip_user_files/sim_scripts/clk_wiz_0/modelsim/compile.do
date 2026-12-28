vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib

vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xpm -64 -incr -mfcu  -sv "+incdir+../../../../../../../tools/Xilinx/2025.2/data/rsb/busdef" "+incdir+../../../../DDR3.gen/sources_1/ip/clk_wiz_0" \
"/home/shkim/tools/Xilinx/2025.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../../tools/Xilinx/2025.2/data/rsb/busdef" "+incdir+../../../../DDR3.gen/sources_1/ip/clk_wiz_0" \
"../../../../DDR3.gen/sources_1/ip/clk_wiz_0/clk_wiz_0_sim_netlist.v" \


vlog -work xil_defaultlib \
"glbl.v"

