transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr "+incdir+../../../../../../../tools/Xilinx/2025.2/data/rsb/busdef" -l xpm -l xil_defaultlib \
"/home/shkim/tools/Xilinx/2025.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../../../../tools/Xilinx/2025.2/data/rsb/busdef" -l xpm -l xil_defaultlib \
"../../../../DDR3.gen/sources_1/ip/dqs_tx_81/dqs_tx_81_selectio_wiz.v" \
"../../../../DDR3.gen/sources_1/ip/dqs_tx_81/dqs_tx_81.v" \

vlog -work xil_defaultlib \
"glbl.v"

