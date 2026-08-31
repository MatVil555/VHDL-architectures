-- CRC-8 Serial Engine (processes 1 byte per clock when valid='1')
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity crc_engine is
    generic (POLY : std_logic_vector(7 downto 0) := x"07");
    port (clk, rst, valid : in  std_logic;
          data_in  : in  std_logic_vector(7 downto 0);
          crc_out  : out std_logic_vector(7 downto 0));
end entity;
architecture rtl of crc_engine is
    signal crc : std_logic_vector(7 downto 0) := (others=>'0');
    signal fb  : std_logic_vector(7 downto 0);
begin
    -- XOR feedback path
    fb <= crc xor data_in;
    process(clk) begin
        if rising_edge(clk) then
            if rst='1' then crc<=(others=>'0');
            elsif valid='1' then
                crc(0) <= fb(7);
                crc(1) <= fb(7) xor fb(6);
                crc(2) <= fb(7) xor fb(6) xor fb(5);
                crc(3) <= fb(6) xor fb(5) xor fb(4);
                crc(4) <= fb(5) xor fb(4) xor fb(3);
                crc(5) <= fb(4) xor fb(3) xor fb(2);
                crc(6) <= fb(3) xor fb(2) xor fb(1);
                crc(7) <= fb(2) xor fb(1) xor fb(0);
            end if;
        end if;
    end process;
    crc_out <= crc;
end architecture;
