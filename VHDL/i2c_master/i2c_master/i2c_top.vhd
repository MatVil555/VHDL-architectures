-- I2C Master Top-Level (100 kHz standard mode)
library ieee; use ieee.std_logic_1164.all;
entity i2c_top is
    generic (CLK_FREQ:integer:=50_000_000; I2C_FREQ:integer:=100_000);
    port (clk, rst    : in    std_logic;
          start        : in    std_logic;
          addr         : in    std_logic_vector(6 downto 0);
          rw           : in    std_logic;
          tx_data      : in    std_logic_vector(7 downto 0);
          rx_data      : out   std_logic_vector(7 downto 0);
          scl          : out   std_logic;
          sda          : inout std_logic;
          busy         : out   std_logic;
          ack_err      : out   std_logic;
          done         : out   std_logic);
end entity;
architecture structural of i2c_top is
    signal q_tick, sda_out, sda_oe, sda_in_s : std_logic;
    component i2c_clk_gen is generic(CLK_FREQ,I2C_FREQ:integer); port(clk,rst:in std_logic;scl:out std_logic;q_tick:out std_logic); end component;
    component i2c_fsm     is port(clk,rst,q_tick,start:in std_logic;addr:in std_logic_vector(6 downto 0);rw:in std_logic;tx_data:in std_logic_vector(7 downto 0);sda_out,sda_oe:out std_logic;sda_in:in std_logic;rx_data:out std_logic_vector(7 downto 0);busy,ack_err,done:out std_logic); end component;
begin
    u_clk: i2c_clk_gen generic map(CLK_FREQ,I2C_FREQ) port map(clk,rst,scl,q_tick);
    u_fsm: i2c_fsm      port map(clk,rst,q_tick,start,addr,rw,tx_data,sda_out,sda_oe,sda_in_s,rx_data,busy,ack_err,done);
    sda       <= sda_out when sda_oe='1' else 'Z';
    sda_in_s  <= sda;
end architecture;
