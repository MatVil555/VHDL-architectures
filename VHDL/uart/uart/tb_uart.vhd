-- Testbench: UART loopback (TX wired to RX)
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_uart is end entity;
architecture sim of tb_uart is
    signal clk,rst,tx_out,tx_busy,rx_valid,tx_start : std_logic := '0';
    signal tx_data, rx_data : std_logic_vector(7 downto 0);
    constant T : time := 20 ns; -- 50 MHz
begin
    clk <= not clk after T/2;
    uut: entity work.uart_top generic map(50_000_000,115200)
         port map(clk,rst,tx_start,tx_data,tx_out,tx_busy,tx_out,rx_data,rx_valid);
    process begin
        rst<='1'; wait for 5*T; rst<='0';
        tx_data <= x"A5"; tx_start<='1'; wait for T; tx_start<='0';
        wait until rx_valid='1'; wait for 10*T;
        assert rx_data=x"A5" report "Loopback FAILED" severity error;
        report "UART loopback OK: 0x"&to_hstring(rx_data); wait;
    end process;
end architecture;
