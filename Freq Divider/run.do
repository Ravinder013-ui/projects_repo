vlog code_descriminator_tb.sv
vsim -voptargs="+acc" code_descriminator_tb
#add wave -r *
do code_descriminator.do
run -all
                   