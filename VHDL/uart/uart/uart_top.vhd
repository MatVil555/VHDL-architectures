-- UART Top-Level (TX + RX + Baud Generator)
library ieee; use ieee.std_logic_1164.all;
entity uart_top is
    generic (CLK_FREQ : integer := 50_000_000; BAUD_RATE : integer := 115200);
    port (clk, rst   : in  std_logic;
          tx_start   : in  std_logic;
          tx_data    : in  std_logic_vector(7 downto 0);
          tx_out     : out std_logic;
          tx_busy    : out std_logic;
          rx_in      : in  std_logic;
          rx_data    : out std_logic_vector(7 downto 0);
          rx_valid   : out std_logic);
end entity;
architecture structural of uart_top is
    signal baud_tick : std_logic;
    component baud_gen is
        generic(CLK_FREQ:integer;BAUD_RATE:integer);
        port(clk,rst:in std_logic;tick:out std_logic);
    end component;
    component uart_tx is
        port(clk,rst,tick,tx_start:in std_logic;tx_data:in std_logic_vector(7 downto 0);tx_out,tx_busy:out std_logic);
    end component;
    component uart_rx is
        generic(CLK_FREQ:integer;BAUD_RATE:integer);
        port(clk,rst,rx_in:in std_logic;rx_data:out std_logic_vector(7 downto 0);rx_valid:out std_logic);
    end component;
begin
    u_baud: baud_gen generic map(CLK_FREQ,BAUD_RATE) port map(clk,rst,baud_tick);
    u_tx:   uart_tx  port map(clk,rst,baud_tick,tx_start,tx_data,tx_out,tx_busy);
    u_rx:   uart_rx  generic map(CLK_FREQ,BAUD_RATE) port map(clk,rst,rx_in,rx_data,rx_valid);
end architecture;
