library ieee; use ieee.std_logic_1164.all;
entity tb_vga is end entity;
architecture sim of tb_vga is
    signal pclk,rst,hsync,vsync:std_logic:='0';
    signal r,g,b:std_logic_vector(3 downto 0);
    constant T:time:=40 ns; -- 25 MHz
begin
    pclk<=not pclk after T/2;
    uut: entity work.vga_top port map(pclk,rst,hsync,vsync,r,g,b);
    process begin
        rst<='1'; wait for 5*T; rst<='0';
        wait for 17 ms; -- ~1 full frame at 60 Hz
        report "VGA frame simulation complete"; wait;
    end process;
end architecture;
