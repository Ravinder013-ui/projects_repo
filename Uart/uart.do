onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group tb /uart_tb/DATA_BITS
add wave -noupdate -expand -group tb /uart_tb/SYS_CLK_HZ
add wave -noupdate -expand -group tb /uart_tb/BAUD
add wave -noupdate -expand -group tb /uart_tb/NUM_FRAMES
add wave -noupdate -expand -group tb /uart_tb/sys_clk
add wave -noupdate -expand -group tb /uart_tb/rst_n
add wave -noupdate -expand -group tb /uart_tb/tx_data
add wave -noupdate -expand -group tb /uart_tb/tx_req
add wave -noupdate -expand -group tb /uart_tb/tx_done
add wave -noupdate -expand -group tb /uart_tb/tx_grant
add wave -noupdate -expand -group tb /uart_tb/baud_tick
add wave -noupdate -expand -group tb /uart_tb/rx_valid
add wave -noupdate -expand -group tb /uart_tb/rx_data
add wave -noupdate -expand -group tb /uart_tb/rx_parity_err
add wave -noupdate -expand -group tb /uart_tb/sent_count
add wave -noupdate -expand -group tb /uart_tb/recv_count
add wave -noupdate -expand -group tb /uart_tb/error_count
add wave -noupdate -expand -group top /uart_tb/UART_TOP/DATA_BITS
add wave -noupdate -expand -group top /uart_tb/UART_TOP/SYS_CLK_HZ
add wave -noupdate -expand -group top /uart_tb/UART_TOP/BAUD
add wave -noupdate -expand -group top /uart_tb/UART_TOP/i_clk
add wave -noupdate -expand -group top /uart_tb/UART_TOP/i_rst_n
add wave -noupdate -expand -group top /uart_tb/UART_TOP/i_grant
add wave -noupdate -expand -group top /uart_tb/UART_TOP/i_data_bits_tx
add wave -noupdate -expand -group top /uart_tb/UART_TOP/o_data_bits_rx
add wave -noupdate -expand -group top /uart_tb/UART_TOP/o_rx_valid
add wave -noupdate -expand -group top /uart_tb/UART_TOP/o_rx_parity_err
add wave -noupdate -expand -group top /uart_tb/UART_TOP/o_baud_tick
add wave -noupdate -expand -group top /uart_tb/UART_TOP/o_tx_req
add wave -noupdate -expand -group top /uart_tb/UART_TOP/o_tx_done
add wave -noupdate -expand -group top /uart_tb/UART_TOP/w_uart_tx_to_rx
add wave -noupdate -expand -group top /uart_tb/UART_TOP/w_uart_rx_to_tx
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/DATA_BITS
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/FRAME_BITS
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/CNT_W
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/i_clk
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/i_rst_n
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/i_data_bits_tx
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/i_grant
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/i_uart_tx__rx
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/o_request
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/o_done
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/o_uart_tx__tx
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/shreg
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/bit_cnt
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/busy
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/tx_line
add wave -noupdate -expand -group tx /uart_tb/UART_TOP/UART_TX/parity_even
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/DATA_BITS
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/CNT_W
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/i_clk
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/i_rst_n
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/i_uart_rx__rx
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/o_uart_rx__tx
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/o_data_bits_rx_valid
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/o_data_bits_rx
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/o_parity_error
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/rx_sync1
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/rx_sync2
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/rx
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/present_state
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/next_state
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/bit_cnt
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/rx_shift
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/parity_accum
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/data_valid_pulse
add wave -noupdate -expand -group rx /uart_tb/UART_TOP/UART_RX/parity_err
add wave -noupdate -expand -group baud_gen /uart_tb/UART_TOP/BAUD_GEN/SYS_CLK_HZ
add wave -noupdate -expand -group baud_gen /uart_tb/UART_TOP/BAUD_GEN/BAUD
add wave -noupdate -expand -group baud_gen /uart_tb/UART_TOP/BAUD_GEN/DIV
add wave -noupdate -expand -group baud_gen /uart_tb/UART_TOP/BAUD_GEN/CNT_W
add wave -noupdate -expand -group baud_gen /uart_tb/UART_TOP/BAUD_GEN/clk
add wave -noupdate -expand -group baud_gen /uart_tb/UART_TOP/BAUD_GEN/rst_n
add wave -noupdate -expand -group baud_gen /uart_tb/UART_TOP/BAUD_GEN/baud_tick
add wave -noupdate -expand -group baud_gen /uart_tb/UART_TOP/BAUD_GEN/cnt
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {700 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 220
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
WaveRestoreZoom {43589657 ps} {43589809 ps}
