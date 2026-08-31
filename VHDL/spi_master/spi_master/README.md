# SPI Master – VHDL (CPOL=0 CPHA=0)
Components: spi_clk_div · spi_shift_reg · spi_master · tb
ghdl -a --std=08 *.vhd && ghdl -e --std=08 tb_spi_master && ghdl -r --std=08 tb_spi_master --vcd=spi.vcd --stop-time=5us
