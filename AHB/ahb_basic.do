onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -group tb /ahb_tb/addr
add wave -noupdate -group tb /ahb_tb/data
add wave -noupdate -group tb /ahb_tb/write
add wave -noupdate -group tb /ahb_tb/tb_hclk
add wave -noupdate -group tb /ahb_tb/TOP/mready
add wave -noupdate -group tb /ahb_tb/tb_hresetn
add wave -noupdate -expand -group Interface /ahb_tb/TOP/i_hclk
add wave -noupdate -expand -group Interface /ahb_tb/TOP/i_hresetn
add wave -noupdate -expand -group Interface /ahb_tb/TOP/haddr
add wave -noupdate -expand -group Interface /ahb_tb/TOP/htrans
add wave -noupdate -expand -group Interface /ahb_tb/TOP/hsize
add wave -noupdate -expand -group Interface /ahb_tb/TOP/hwdata
add wave -noupdate -expand -group Interface /ahb_tb/TOP/hrdata
add wave -noupdate -expand -group Interface /ahb_tb/TOP/hwstrb
add wave -noupdate -expand -group Interface /ahb_tb/TOP/hreadtout
add wave -noupdate -expand -group Interface /ahb_tb/TOP/hsel1
add wave -noupdate -expand -group Interface /ahb_tb/TOP/hwrite
add wave -noupdate -group master /ahb_tb/TOP/MASTER/addr
add wave -noupdate -group master /ahb_tb/TOP/MASTER/data
add wave -noupdate -group master /ahb_tb/TOP/MASTER/write
add wave -noupdate -group master /ahb_tb/TOP/MASTER/valid
add wave -noupdate -group master /ahb_tb/TOP/MASTER/mready
add wave -noupdate -group master /ahb_tb/TOP/MASTER/present_state
add wave -noupdate -group master /ahb_tb/TOP/MASTER/i_hclk
add wave -noupdate -group master /ahb_tb/TOP/MASTER/i_hresetn
add wave -noupdate -group master /ahb_tb/TOP/MASTER/i_hrdata
add wave -noupdate -group master /ahb_tb/TOP/MASTER/i_hready
add wave -noupdate -group master /ahb_tb/TOP/MASTER/o_haddr
add wave -noupdate -group master /ahb_tb/TOP/MASTER/o_hsize
add wave -noupdate -group master /ahb_tb/TOP/MASTER/o_htrans
add wave -noupdate -group master /ahb_tb/TOP/MASTER/o_hwdata
add wave -noupdate -group master /ahb_tb/TOP/MASTER/o_hwstrb
add wave -noupdate -group master /ahb_tb/TOP/MASTER/o_hwrite
add wave -noupdate -group master /ahb_tb/TOP/MASTER/o_hsel1
add wave -noupdate -group master -color Gold -itemcolor Gold /ahb_tb/TOP/MASTER/hsize
add wave -noupdate -group master -color Gold -itemcolor Gold /ahb_tb/TOP/MASTER/htrans
add wave -noupdate -group master -color Gold -itemcolor Gold /ahb_tb/TOP/MASTER/hwstrb
add wave -noupdate -group master -color Gold -itemcolor Gold /ahb_tb/TOP/MASTER/hsel1
add wave -noupdate -group master -color Gold -itemcolor Gold /ahb_tb/TOP/MASTER/hwrite
add wave -noupdate -group master -color Gold -itemcolor Gold /ahb_tb/TOP/MASTER/haddr
add wave -noupdate -group master -color Gold -itemcolor Gold /ahb_tb/TOP/MASTER/hwdata
add wave -noupdate -group master /ahb_tb/TOP/MASTER/hsel1_reg
add wave -noupdate -group master /ahb_tb/TOP/MASTER/hwrite_reg
add wave -noupdate -group master /ahb_tb/TOP/MASTER/haddr_reg
add wave -noupdate -group master -color Pink -itemcolor Pink /ahb_tb/TOP/MASTER/hwdata_reg
add wave -noupdate -group master /ahb_tb/TOP/MASTER/data_valid
add wave -noupdate -group master /ahb_tb/TOP/MASTER/valid_reg
add wave -noupdate -group master -color Pink -itemcolor Pink /ahb_tb/TOP/MASTER/data_reg
add wave -noupdate -group master /ahb_tb/TOP/MASTER/next_state
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/i_hclk
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/i_hresetn
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/i_haddr
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/i_hsize
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/i_htrans
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/i_hwdata
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/i_hwstrb
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/i_hwrite
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/i_hsel1
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/o_hrdata
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/o_hreadyout
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/hrdata
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/hwdata
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/haddr
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/hwrite
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/en
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/readyout
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/hsel1
add wave -noupdate -group slave /ahb_tb/TOP/SLAVE/wait_ready
add wave -noupdate -group sram /ahb_tb/TOP/SLAVE/SRAM/clk
add wave -noupdate -group sram /ahb_tb/TOP/SLAVE/SRAM/rst_n
add wave -noupdate -group sram /ahb_tb/TOP/SLAVE/SRAM/cs
add wave -noupdate -group sram /ahb_tb/TOP/SLAVE/SRAM/we
add wave -noupdate -group sram /ahb_tb/TOP/SLAVE/SRAM/ready
add wave -noupdate -group sram /ahb_tb/TOP/SLAVE/SRAM/addr
add wave -noupdate -group sram /ahb_tb/TOP/SLAVE/SRAM/wdata
add wave -noupdate -group sram /ahb_tb/TOP/SLAVE/SRAM/rdata
add wave -noupdate -group sram /ahb_tb/TOP/SLAVE/SRAM/mem
add wave -noupdate -group sram /ahb_tb/TOP/SLAVE/SRAM/i
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {40 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 246
configure wave -valuecolwidth 93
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
WaveRestoreZoom {0 ns} {173 ns}
