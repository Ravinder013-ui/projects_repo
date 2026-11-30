vlog crc_tb.v
vsim -voptargs="+acc" tb_crc
add wave -r *
#do wave1.do
run -all