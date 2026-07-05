onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib xil_defaultlib FULL_SOC_DB_opt

do {wave.do}

view wave
view structure
view signals

do {FULL_SOC_DB.udo}

run -all

quit -force
