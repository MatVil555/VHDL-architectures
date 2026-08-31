# Traffic Light FSM – VHDL
Components: timer · traffic_controller · output_decoder · traffic_top · tb
NS/EW 4-phase cycle: GREEN(30s)→YELLOW(5s)→GREEN(30s)→YELLOW(5s)→...
Use CLK_FREQ=5 in testbench generic for fast simulation.
ghdl -a --std=08 *.vhd && ghdl -e --std=08 tb_traffic && ghdl -r --std=08 tb_traffic --vcd=traffic.vcd --stop-time=10us
