-- SPI Clock Divider: produces SCLK at CLK/(2*DIV)
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity spi_clk_div is
    generic (DIV : integer := 4);
    port (clk, rst : in std_logic; sclk_en : out std_logic);
end entity;
architecture rtl of spi_clk_div is
    signal cnt : integer range 0 to DIV-1 := 0;
begin
    process(clk) begin
        if rising_edge(clk) then
            sclk_en <= '0';
            if rst='1' then cnt<=0;
            elsif cnt=DIV-1 then cnt<=0; sclk_en<='1';
            else cnt<=cnt+1; end if;
        end if;
    end process;
end architecture;
