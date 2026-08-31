library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_pwm is end entity;
architecture sim of tb_pwm is
    signal clk,rst,pwm_out,pwm_out_n:std_logic:='0';
    signal duty:unsigned(7 downto 0):=x"40"; -- 25%
    constant T:time:=10 ns;
begin
    clk<=not clk after T/2;
    uut: entity work.pwm_top generic map(4,8) port map(clk,rst,duty,pwm_out,pwm_out_n);
    process begin
        rst<='1'; wait for 5*T; rst<='0';
        wait for 10 us; duty<=x"80";  -- 50%
        wait for 10 us; duty<=x"C0";  -- 75%
        wait for 10 us; report "PWM test complete"; wait;
    end process;
end architecture;
