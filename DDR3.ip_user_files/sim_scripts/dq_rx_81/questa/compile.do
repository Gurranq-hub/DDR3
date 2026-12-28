vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/xil_defaultlib

vmap xil_defaultlib questa_lib/msim/xil_defaultlib

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../../../../tools/Xilinx/2025.2/data/rsb/busdef" \
"../../../../DDR3.gen/sources_1/ip/dq_rx_81/dq_rx_81_selectio_wiz.v" \
"../../../../DDR3.gen/sources_1/ip/dq_rx_81/dq_rx_81.v" \


vlog -work xil_defaultlib \
"glbl.v"

