-- CRC-8 Top-Level with start/done handshaking
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity crc8_top is
    port (clk, rst    : in  std_logic;
          start        : in  std_logic;
          data_in      : in  std_logic_vector(7 downto 0);
          valid_in     : in  std_logic;
          crc_out      : out std_logic_vector(7 downto 0);
          crc_valid    : out std_logic);
end entity;
architecture structural of crc8_top is
    signal eng_rst, lut_match : std_logic;
    signal lut_out : std_logic_vector(7 downto 0);
    component crc_lut    is port(index:in unsigned(7 downto 0);crc_val:out std_logic_vector(7 downto 0)); end component;
    component crc_engine is generic(POLY:std_logic_vector(7 downto 0)); port(clk,rst,valid:in std_logic;data_in:in std_logic_vector(7 downto 0);crc_out:out std_logic_vector(7 downto 0)); end component;
begin
    eng_rst <= rst or start;
    u_lut: crc_lut    port map(unsigned(data_in), lut_out);
    u_eng: crc_engine generic map(x"07") port map(clk, eng_rst, valid_in, data_in, crc_out);
    process(clk) begin
        if rising_edge(clk) then
            crc_valid <= valid_in;
        end if;
    end process;
end architecture;
