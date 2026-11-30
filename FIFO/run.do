vlog async_fifo_tb.sv
vsim -voptargs="+acc" async_fifo_tb
#add wave -r *
do async_fifo.do
run -all