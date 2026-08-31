-- Barrel Shifter (logical left/right + arithmetic right)
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity shifter is
    generic (WIDTH : integer := 8);
    port (a      : in  std_logic_vector(WIDTH-1 downto 0);
          shamt  : in  integer range 0 to WIDTH-1;
          dir    : in  std_logic_vector(1 downto 0); -- 00=SHL 01=SHR 10=SAR
          result : out std_logic_vector(WIDTH-1 downto 0));
end entity;
architecture rtl of shifter is begin
    process(a, shamt, dir) begin
        case dir is
            when "00"   => result <= std_logic_vector(shift_left (unsigned(a), shamt));
            when "01"   => result <= std_logic_vector(shift_right(unsigned(a), shamt));
            when others => result <= std_logic_vector(shift_right(  signed(a), shamt));
        end case;
    end process;
end architecture;
