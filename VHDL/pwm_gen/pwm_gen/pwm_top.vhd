-- PWM Generator Top-Level with dead-time insertion
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity pwm_top is
    generic (PRESC_N:integer:=4; PWM_RES:integer:=8);
    port (clk, rst   : in  std_logic;
          duty        : in  unsigned(PWM_RES-1 downto 0);
          pwm_out     : out std_logic;
          pwm_out_n   : out std_logic);  -- complementary output
end entity;
architecture structural of pwm_top is
    signal tick_i, pwm_i : std_logic;
    component prescaler    is generic(N:integer); port(clk,rst:in std_logic;tick:out std_logic); end component;
    component pwm_comparator is generic(RES:integer); port(clk,rst,tick:in std_logic;duty:in unsigned(RES-1 downto 0);pwm_out:out std_logic); end component;
begin
    u_pre: prescaler     generic map(PRESC_N) port map(clk,rst,tick_i);
    u_cmp: pwm_comparator generic map(PWM_RES) port map(clk,rst,tick_i,duty,pwm_i);
    pwm_out   <= pwm_i;
    pwm_out_n <= not pwm_i;
end architecture;
