onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -group TB /intr_ctrl_tb/NUM_OF_DEVICES
add wave -noupdate -group TB /intr_ctrl_tb/ADDR_WIDTH
add wave -noupdate -group TB /intr_ctrl_tb/DATA_WIDTH
add wave -noupdate -group TB /intr_ctrl_tb/intr_active_i
add wave -noupdate -group TB /intr_ctrl_tb/intr_serviced_i
add wave -noupdate -group TB /intr_ctrl_tb/pclk_i
add wave -noupdate -group TB /intr_ctrl_tb/prstn_i
add wave -noupdate -group TB /intr_ctrl_tb/pwrite_i
add wave -noupdate -group TB /intr_ctrl_tb/penable_i
add wave -noupdate -group TB /intr_ctrl_tb/paddr_i
add wave -noupdate -group TB /intr_ctrl_tb/pwdata_i
add wave -noupdate -group TB /intr_ctrl_tb/prdata_o
add wave -noupdate -group TB /intr_ctrl_tb/intr_to_service_o
add wave -noupdate -group TB /intr_ctrl_tb/intr_valid_o
add wave -noupdate -group TB /intr_ctrl_tb/pready_o
add wave -noupdate -group TB /intr_ctrl_tb/num_interrupts_serviced
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/NUM_OF_DEVICES
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/intr_serviced_i
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/intr_valid_o
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/intr_to_service_o
add wave -noupdate -expand -group DUT -color Gold -itemcolor Gold /intr_ctrl_tb/INTR_CTRL_U/present_state
add wave -noupdate -expand -group DUT -color Gold -itemcolor Gold /intr_ctrl_tb/INTR_CTRL_U/pclk_i
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/prstn_i
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/pwrite_i
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/penable_i
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/paddr_i
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/pwdata_i
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/pready_o
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/prdata_o
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/intr_active_i
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/prio_reg
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/first_match_flag
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/intr_highest_priority
add wave -noupdate -expand -group DUT /intr_ctrl_tb/INTR_CTRL_U/i
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {258521 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 235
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
WaveRestoreZoom {0 ps} {1050 ns}
