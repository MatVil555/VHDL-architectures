# PWM Generator – VHDL (8-bit resolution)
Components: prescaler · pwm_comparator · pwm_top · tb
duty=0x00→0% duty=0x80→50% duty=0xFF→100%
ghdl -a --std=08 *.vhd && ghdl -e --std=08 tb_pwm && ghdl -r --std=08 tb_pwm --vcd=pwm.vcd --stop-time=50us
