onbreak {quit -f}
onerror {quit -f}

vsim  -lib xil_defaultlib dq_rx_81_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {dq_rx_81.udo}

run 1000ns

quit -force
