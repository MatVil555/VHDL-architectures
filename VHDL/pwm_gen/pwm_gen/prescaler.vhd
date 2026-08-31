-- Clock Prescaler for PWM base period
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity prescaler is
    generic (N : integer := 8);
    port (clk, rst : in std_logic; tick : out std_logic);
end entity;
architecture rtl of prescaler is
    signal cnt : unsigned(N-1 downto 0) := (others=>'0');
begin
    process(clk) begin
        if rising_edge(clk) then
            if rst='1' then cnt<=(others=>'0'); tick<='0';
            elsif cnt=(cnt'range=>'1') then cnt<=(others=>'0'); tick<='1';
            else cnt<=cnt+1; tick<='0'; end if;
        end if;
    end process;
end architecture;
