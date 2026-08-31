# 8-tap FIR Low-Pass Filter – VHDL (Q1.15 fixed-point)
Components: delay_line · mac_unit · coeff_rom · fir_top · tb
16-bit input/output, 40-bit accumulator, Hanning-windowed LPF Fc=0.1Fs
ghdl -a --std=08 *.vhd && ghdl -e --std=08 tb_fir && ghdl -r --std=08 tb_fir --vcd=fir.vcd --stop-time=500ns
