-- Bitwise Logic Unit (AND/OR/XOR/NOT)
library ieee; use ieee.std_logic_1164.all;
entity logic_unit is
    generic (WIDTH : integer := 8);
    port (a, b  : in  std_logic_vector(WIDTH-1 downto 0);
          op    : in  std_logic_vector(1 downto 0);  -- 00=AND 01=OR 10=XOR 11=NOT a
          result: out std_logic_vector(WIDTH-1 downto 0));
end entity;
architecture rtl of logic_unit is begin
    with op select result <=
        a and b  when "00",
        a or  b  when "01",
        a xor b  when "10",
        not a    when others;
end architecture;
