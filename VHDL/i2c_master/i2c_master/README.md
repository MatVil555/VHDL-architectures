# I2C Master – VHDL (100 kHz / 400 kHz)
Components: i2c_clk_gen · i2c_fsm · i2c_top · tb
Supports single-byte write (rw='0') and read (rw='1').
SDA is tri-state (inout). Slave ACK pulled low on SDA during testbench.
ghdl -a --std=08 *.vhd && ghdl -e --std=08 tb_i2c && ghdl -r --std=08 tb_i2c --vcd=i2c.vcd --stop-time=200us
