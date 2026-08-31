library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_spi_master is end entity;
architecture sim of tb_spi_master is
    signal clk,rst,start,miso,sclk,mosi,cs_n,busy,done:std_logic:='0';
    signal tx_data,rx_data:std_logic_vector(7 downto 0);
    constant T:time:=10 ns;
begin
    clk<=not clk after T/2;
    uut: entity work.spi_master generic map(8,4) port map(clk,rst,start,tx_data,miso,sclk,mosi,cs_n,rx_data,busy,done);
    miso <= mosi; -- loopback
    process begin
        rst<='1'; wait for 5*T; rst<='0';
        tx_data<=x"C3"; start<='1'; wait for T; start<='0';
        wait until done='1'; wait for 5*T;
        assert rx_data=x"C3" report "SPI loopback FAIL" severity error;
        report "SPI loopback OK: 0x"&to_hstring(rx_data); wait;
    end process;
end architecture;
