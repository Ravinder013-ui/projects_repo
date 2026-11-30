onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group tb /hamming_tb/i_data_in
add wave -noupdate -expand -group tb /hamming_tb/o_data_out
add wave -noupdate -expand -group tb /hamming_tb/i
add wave -noupdate -expand -group tb /hamming_tb/errors
add wave -noupdate -expand -group top /hamming_tb/HAMMING_TOP/i_data_in
add wave -noupdate -expand -group top /hamming_tb/HAMMING_TOP/o_data_out
add wave -noupdate -expand -group top /hamming_tb/HAMMING_TOP/w_data_decoder
add wave -noupdate -expand -group encoder /hamming_tb/HAMMING_TOP/HAMMING_ENCODER/i_data_encoder_in
add wave -noupdate -expand -group encoder /hamming_tb/HAMMING_TOP/HAMMING_ENCODER/o_data_encoder_out
add wave -noupdate -expand -group encoder /hamming_tb/HAMMING_TOP/HAMMING_ENCODER/p1
add wave -noupdate -expand -group encoder /hamming_tb/HAMMING_TOP/HAMMING_ENCODER/p2
add wave -noupdate -expand -group encoder /hamming_tb/HAMMING_TOP/HAMMING_ENCODER/p4
add wave -noupdate -expand -group decoder /hamming_tb/HAMMING_TOP/HAMMING_DECODER/i_data_decoder_in
add wave -noupdate -expand -group decoder /hamming_tb/HAMMING_TOP/HAMMING_DECODER/o_data_decoder_out
add wave -noupdate -expand -group decoder /hamming_tb/HAMMING_TOP/HAMMING_DECODER/data_corrected
add wave -noupdate -expand -group decoder /hamming_tb/HAMMING_TOP/HAMMING_DECODER/p_check1
add wave -noupdate -expand -group decoder /hamming_tb/HAMMING_TOP/HAMMING_DECODER/p_check2
add wave -noupdate -expand -group decoder /hamming_tb/HAMMING_TOP/HAMMING_DECODER/p_check3
add wave -noupdate -expand -group decoder /hamming_tb/HAMMING_TOP/HAMMING_DECODER/index
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {35690 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 190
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
configure wave -timelineunits ps
update
WaveRestoreZoom {100400 ps} {262972 ps}
