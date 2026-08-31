library ieee; use ieee.std_logic_1164.all;
entity tb_traffic is end entity;
architecture sim of tb_traffic is
    signal clk,rst : std_logic:='0';
    signal ns_r,ns_y,ns_g,ew_r,ew_y,ew_g : std_logic;
    constant T:time:=20 ns; -- 50 MHz (sped up via small CLK_FREQ)
begin
    clk<=not clk after T/2;
    uut: entity work.traffic_top generic map(5) -- tiny CLK_FREQ for sim speed
         port map(clk,rst,ns_r,ns_y,ns_g,ew_r,ew_y,ew_g);
    process begin
        rst<='1'; wait for 5*T; rst<='0';
        wait for 5000*T; -- observe several phase transitions
        report "Traffic FSM simulation complete"; wait;
    end process;
end architecture;
