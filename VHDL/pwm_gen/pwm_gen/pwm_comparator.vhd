-- PWM Comparator: compares counter to duty-cycle threshold
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity pwm_comparator is
    generic (RES : integer := 8);
    port (clk, rst, tick : in std_logic;
          duty     : in  unsigned(RES-1 downto 0);  -- 0..255 = 0%..100%
          pwm_out  : out std_logic);
end entity;
architecture rtl of pwm_comparator is
    signal cnt : unsigned(RES-1 downto 0) := (others=>'0');
begin
    process(clk) begin
        if rising_edge(clk) then
            if rst='1' then cnt<=(others=>'0'); pwm_out<='0';
            elsif tick='1' then
                cnt <= cnt + 1;
                pwm_out <= '1' when cnt < duty else '0';
            end if;
        end if;
    end process;
end architecture;
