vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../../tools/Xilinx/2025.2/data/rsb/busdef" \
"../../../../DDR3.gen/sources_1/ip/dq_rx_81/dq_rx_81_selectio_wiz.v" \
"../../../../DDR3.gen/sources_1/ip/dq_rx_81/dq_rx_81.v" \


vlog -work xil_defaultlib \
"glbl.v"

