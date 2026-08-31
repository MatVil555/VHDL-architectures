# Synchronous FIFO – VHDL (16 × 8-bit)
Components: fifo_mem · fifo_ctrl · sync_fifo_top · tb
Configurable via generics: DATA_W, DEPTH, ADDR_W
ghdl -a --std=08 *.vhd && ghdl -e --std=08 tb_sync_fifo && ghdl -r --std=08 tb_sync_fifo --vcd=fifo.vcd --stop-time=500ns
