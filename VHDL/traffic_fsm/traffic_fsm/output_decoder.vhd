-- Decodes 2-bit state to R/Y/G LEDs
library ieee; use ieee.std_logic_1164.all;
entity output_decoder is
    port (state : in  std_logic_vector(1 downto 0);
          red, yellow, green : out std_logic);
end entity;
architecture rtl of output_decoder is begin
    red    <= '1' when state="00" else '0';
    yellow <= '1' when state="10" else '0';
    green  <= '1' when state="01" else '0';
end architecture;
