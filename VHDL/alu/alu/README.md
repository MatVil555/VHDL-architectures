# 8-bit ALU – VHDL
Components: adder_sub · logic_unit · shifter · alu_top · tb
Opcodes: 000=ADD 001=SUB 010=AND 011=OR 100=XOR 101=NOT 110=SHL 111=SHR
ghdl -a --std=08 *.vhd && ghdl -e --std=08 tb_alu && ghdl -r --std=08 tb_alu --vcd=alu.vcd --stop-time=200ns
