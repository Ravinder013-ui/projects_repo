onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/FIFO_DEPTH
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/FIFO_ADDR_WIDTH
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/rd_clk
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/wr_clk
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/rstn
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/data_in
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/wr_en
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/rd_en
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/data_out
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/o_wr_ptr
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/full
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/empty
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/fifo_memory
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/wr_ptr
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/rd_ptr
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/wr_grey_ptr
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/rd_grey_ptr
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/wr_ptr_rd_clk_sync1
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/wr_ptr_rd_clk_sync2
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/rd_ptr_wr_clk_sync1
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/rd_ptr_wr_clk_sync2
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/wr_toggle
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/rd_toggle
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/wr_toggle_sync1
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/wr_toggle_sync2
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/rd_toggle_sync1
add wave -noupdate /async_fifo_tb/ASYNC_FIFO/rd_toggle_sync2
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {53997 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 137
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
configure wave -timelineunits us
update
WaveRestoreZoom {0 ps} {750750 ps}
