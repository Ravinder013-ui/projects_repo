onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /freq_div_tb/FREQ_DIV_DUT/STAGES
add wave -noupdate /freq_div_tb/FREQ_DIV_DUT/i_clk
add wave -noupdate /freq_div_tb/FREQ_DIV_DUT/i_rst
add wave -noupdate /freq_div_tb/FREQ_DIV_DUT/o_clk
add wave -noupdate /freq_div_tb/FREQ_DIV_DUT/temp_clk
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {126927 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 163
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {399705 ps}
