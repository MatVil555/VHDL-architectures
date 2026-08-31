# VGA Controller – VHDL (640×480 @ 60 Hz)
Components: h_sync_gen · v_sync_gen · pixel_gen · vga_top · tb
Pixel clock: 25 MHz. Output: HSYNC, VSYNC, R/G/B (4-bit each = 12-bit colour)
ghdl -a --std=08 *.vhd && ghdl -e --std=08 tb_vga && ghdl -r --std=08 tb_vga --vcd=vga.vcd --stop-time=17ms
