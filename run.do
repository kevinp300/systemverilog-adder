vlib work
vlog -sv src/adder.sv
vlog -sv tb/tb_adder.sv
vsim tb_adder
add wave *
run -all
