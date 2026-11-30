onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_piso/dut/WIDTH
add wave -noupdate /tb_piso/dut/SIZE
add wave -noupdate /tb_piso/dut/i_clk
add wave -noupdate /tb_piso/dut/i_rst
add wave -noupdate /tb_piso/dut/i_start
add wave -noupdate /tb_piso/dut/i_mode
add wave -noupdate /tb_piso/dut/i_load
add wave -noupdate -radix hexadecimal /tb_piso/dut/i_parallel_din
add wave -noupdate -radix hexadecimal /tb_piso/dut/i_serial_din
add wave -noupdate -radix hexadecimal /tb_piso/dut/o_parallel
add wave -noupdate -radix hexadecimal /tb_piso/dut/o_serial
add wave -noupdate -radix hexadecimal /tb_piso/dut/shift_reg
add wave -noupdate /tb_piso/dut/k
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {50705 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 166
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
WaveRestoreZoom {0 ps} {204750 ps}
