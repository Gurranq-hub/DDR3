transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+dq_tx_81  -L xil_defaultlib -L xpm -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.dq_tx_81 xil_defaultlib.glbl

do {dq_tx_81.udo}

run 1000ns

endsim

quit -force
