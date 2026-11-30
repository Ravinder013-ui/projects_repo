vlog filelist.sv
vsim -voptargs="+acc" ahb_tb
#add wave -r *
do ahb.do
run -all
