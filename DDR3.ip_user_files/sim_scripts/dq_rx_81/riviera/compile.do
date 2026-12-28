transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xil_defaultlib

vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../../../../tools/Xilinx/2025.2/data/rsb/busdef" -l xil_defaultlib \
"../../../../DDR3.gen/sources_1/ip/dq_rx_81/dq_rx_81_selectio_wiz.v" \
"../../../../DDR3.gen/sources_1/ip/dq_rx_81/dq_rx_81.v" \


vlog -work xil_defaultlib \
"glbl.v"

