# CRC-8 Generator – VHDL (polynomial 0x07)
Components: crc_lut · crc_engine · crc8_top · tb
Feed bytes with valid_in='1'. Assert start='1' to reset accumulator.
ghdl -a --std=08 *.vhd && ghdl -e --std=08 tb_crc8 && ghdl -r --std=08 tb_crc8 --vcd=crc8.vcd --stop-time=200ns
