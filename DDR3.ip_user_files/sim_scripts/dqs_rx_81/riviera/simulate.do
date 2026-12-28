transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+dqs_rx_81  -L xil_defaultlib -L xpm -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.dqs_rx_81 xil_defaultlib.glbl

do {dqs_rx_81.udo}

run 1000ns

endsim

quit -force
