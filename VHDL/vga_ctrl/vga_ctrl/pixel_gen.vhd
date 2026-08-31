-- Pixel Generator: colour bars test pattern (R/G/B 4-bit each)
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity pixel_gen is
    port (h_cnt    : in  integer range 0 to 799;
          v_cnt    : in  integer range 0 to 524;
          h_active : in  std_logic;
          v_active : in  std_logic;
          r, g, b  : out std_logic_vector(3 downto 0));
end entity;
architecture rtl of pixel_gen is
    signal stripe : integer range 0 to 7;
begin
    stripe <= h_cnt / 80; -- 8 stripes of 80 px each
    process(h_active, v_active, stripe, v_cnt) begin
        if h_active='1' and v_active='1' then
            case stripe is
                when 0 => r<="1111"; g<="1111"; b<="1111"; -- white
                when 1 => r<="1111"; g<="1111"; b<="0000"; -- yellow
                when 2 => r<="0000"; g<="1111"; b<="1111"; -- cyan
                when 3 => r<="0000"; g<="1111"; b<="0000"; -- green
                when 4 => r<="1111"; g<="0000"; b<="1111"; -- magenta
                when 5 => r<="1111"; g<="0000"; b<="0000"; -- red
                when 6 => r<="0000"; g<="0000"; b<="1111"; -- blue
                when others => r<="0000"; g<="0000"; b<="0000"; -- black
            end case;
        else r<="0000"; g<="0000"; b<="0000"; end if;
    end process;
end architecture;
