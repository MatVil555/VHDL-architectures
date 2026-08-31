# UART (8N1) – VHDL
Components: baud_gen · uart_tx · uart_rx · uart_top · tb_uart
Run: ghdl -a --std=08 *.vhd && ghdl -e --std=08 tb_uart && ghdl -r --std=08 tb_uart --vcd=uart.vcd --stop-time=2ms
