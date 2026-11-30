onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /sync_fifo_tb/FIFO/FIFO_DEPTH
add wave -noupdate /sync_fifo_tb/FIFO/FIFO_WIDTH
add wave -noupdate /sync_fifo_tb/FIFO/clk
add wave -noupdate /sync_fifo_tb/FIFO/rstn
add wave -noupdate /sync_fifo_tb/FIFO/data_in
add wave -noupdate /sync_fifo_tb/FIFO/enable
add wave -noupdate /sync_fifo_tb/FIFO/write
add wave -noupdate /sync_fifo_tb/FIFO/start_rd_ptr
add wave -noupdate /sync_fifo_tb/FIFO/start_wr_ptr
add wave -noupdate /sync_fifo_tb/FIFO/data_out
add wave -noupdate /sync_fifo_tb/FIFO/o_wr_ptr
add wave -noupdate /sync_fifo_tb/FIFO/memory
add wave -noupdate /sync_fifo_tb/FIFO/wr_ptr
add wave -noupdate /sync_fifo_tb/FIFO/rd_ptr
add wave -noupdate /sync_fifo_tb/FIFO/wr_toggle
add wave -noupdate /sync_fifo_tb/FIFO/rd_toggle
add wave -noupdate /sync_fifo_tb/FIFO/empty
add wave -noupdate /sync_fifo_tb/FIFO/full
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {105129 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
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
configure wave -timelineunits us
update
WaveRestoreZoom {0 ps} {367500 ps}
