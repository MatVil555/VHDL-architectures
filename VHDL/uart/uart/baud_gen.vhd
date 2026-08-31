-- Baud Rate Generator
-- Produces a tick every (CLK_FREQ/BAUD_RATE) cycles
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity baud_gen is
    generic (CLK_FREQ : integer := 50_000_000; BAUD_RATE : integer := 115200);
    port (clk, rst : in std_logic; tick : out std_logic);
end entity;
architecture rtl of baud_gen is
    constant DIVISOR : integer := CLK_FREQ / BAUD_RATE - 1;
    signal cnt : integer range 0 to DIVISOR := 0;
begin
    process(clk) begin
        if rising_edge(clk) then
            if rst = '1' then cnt <= 0; tick <= '0';
            elsif cnt = DIVISOR then cnt <= 0; tick <= '1';
            else cnt <= cnt + 1; tick <= '0';
            end if;
        end if;
    end process;
end architecture;
