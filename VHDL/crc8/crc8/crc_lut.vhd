-- CRC-8 Look-Up Table (polynomial x^8+x^2+x+1 = 0x07)
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity crc_lut is
    port (index : in  unsigned(7 downto 0);
          crc_val: out std_logic_vector(7 downto 0));
end entity;
architecture rtl of crc_lut is
    type lut_t is array(0 to 15) of std_logic_vector(7 downto 0);
    -- Partial LUT (first 16 entries for 0x07 polynomial)
    constant LUT : lut_t := (
        x"00",x"07",x"0E",x"09",x"1C",x"1B",x"12",x"15",
        x"38",x"3F",x"36",x"31",x"24",x"23",x"2A",x"2D");
begin
    crc_val <= LUT(to_integer(index(3 downto 0)));
end architecture;
