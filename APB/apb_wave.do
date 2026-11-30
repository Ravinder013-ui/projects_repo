onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group top /apb_top/i_p_clk
add wave -noupdate -expand -group top /apb_top/i_p_resetn
add wave -noupdate -expand -group top /apb_top/transfer_req
add wave -noupdate -expand -group top /apb_top/w_p_ready
add wave -noupdate -expand -group top /apb_top/w_p_slverr
add wave -noupdate -expand -group top /apb_top/w_p_wakeup
add wave -noupdate -expand -group top /apb_top/w_p_enable
add wave -noupdate -expand -group top /apb_top/w_p_write
add wave -noupdate -expand -group top /apb_top/w_p_selx
add wave -noupdate -expand -group top /apb_top/w_p_prot
add wave -noupdate -expand -group top /apb_top/w_p_rdata
add wave -noupdate -expand -group top /apb_top/w_p_addr
add wave -noupdate -expand -group top /apb_top/w_p_wdata
add wave -noupdate -expand -group top /apb_top/w_p_strb
add wave -noupdate -expand -group top /apb_top/w_p_auser
add wave -noupdate -expand -group top /apb_top/w_p_buser
add wave -noupdate -expand -group top /apb_top/w_p_ruser
add wave -noupdate -expand -group top /apb_top/w_p_wuser
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/i_p_clk
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/i_p_resetn
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/i_p_ready
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/i_p_rdata
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/i_p_slverr
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/i_p_wakeup
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/i_p_ruser
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/i_p_buser
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/o_p_addr
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/o_p_prot
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/o_p_selx
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/o_p_enable
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/o_p_write
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/o_p_wdata
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/o_p_strb
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/o_p_auser
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/o_p_wuser
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/transfer_req
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/state
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/next_state
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/data_count
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/r_write_addr
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/r_read_addr
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/r_write_data
add wave -noupdate -expand -group master /apb_top/MASTER_DUT/r_write
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/i_p_clk
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/i_p_resetn
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/o_p_ready
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/o_p_rdata
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/o_p_slverr
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/o_p_wakeup
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/o_p_ruser
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/o_p_buser
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/i_p_addr
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/i_p_prot
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/i_p_selx
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/i_p_enable
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/i_p_write
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/i_p_wdata
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/i_p_strb
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/i_p_auser
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/i_p_wuser
add wave -noupdate -expand -group slave /apb_top/SALVE_DUT/mem
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {104 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 131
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
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {981 ps}
