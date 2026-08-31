-- Traffic Light System Top-Level
library ieee; use ieee.std_logic_1164.all;
entity traffic_top is
    generic (CLK_FREQ : integer := 50_000_000);
    port (clk, rst          : in  std_logic;
          ns_red, ns_yellow, ns_green : out std_logic;
          ew_red, ew_yellow, ew_green : out std_logic);
end entity;
architecture structural of traffic_top is
    signal expired, load_timer : std_logic;
    signal phase_time : integer range 0 to 255;
    signal ns_st, ew_st : std_logic_vector(1 downto 0);
    component timer              is generic(CLK_FREQ:integer); port(clk,rst,load:in std_logic;seconds:in integer range 0 to 255;expired:out std_logic); end component;
    component traffic_controller is port(clk,rst,expired:in std_logic;load_timer:out std_logic;phase_time:out integer range 0 to 255;ns_state,ew_state:out std_logic_vector(1 downto 0)); end component;
    component output_decoder     is port(state:in std_logic_vector(1 downto 0);red,yellow,green:out std_logic); end component;
begin
    u_tmr: timer              generic map(CLK_FREQ) port map(clk,rst,load_timer,phase_time,expired);
    u_fsm: traffic_controller port map(clk,rst,expired,load_timer,phase_time,ns_st,ew_st);
    u_ns:  output_decoder     port map(ns_st,ns_red,ns_yellow,ns_green);
    u_ew:  output_decoder     port map(ew_st,ew_red,ew_yellow,ew_green);
end architecture;
