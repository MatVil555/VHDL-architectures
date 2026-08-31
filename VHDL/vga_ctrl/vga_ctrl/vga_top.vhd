-- VGA Controller Top-Level (640×480 @ 60 Hz)
library ieee; use ieee.std_logic_1164.all;
entity vga_top is
    port (pclk, rst : in  std_logic;   -- 25 MHz pixel clock
          hsync, vsync : out std_logic;
          r, g, b      : out std_logic_vector(3 downto 0));
end entity;
architecture structural of vga_top is
    signal h_act, v_act, h_end : std_logic;
    signal hcnt : integer range 0 to 799;
    signal vcnt : integer range 0 to 524;
    component h_sync_gen  is port(pclk,rst:in std_logic;hsync,h_active:out std_logic;h_cnt:out integer range 0 to 799); end component;
    component v_sync_gen  is port(pclk,rst,h_sync_end:in std_logic;vsync,v_active:out std_logic;v_cnt:out integer range 0 to 524); end component;
    component pixel_gen   is port(h_cnt:in integer range 0 to 799;v_cnt:in integer range 0 to 524;h_active,v_active:in std_logic;r,g,b:out std_logic_vector(3 downto 0)); end component;
begin
    u_h: h_sync_gen port map(pclk,rst,hsync,h_act,hcnt);
    h_end <= '1' when hcnt=799 else '0';
    u_v: v_sync_gen port map(pclk,rst,h_end,vsync,v_act,vcnt);
    u_p: pixel_gen  port map(hcnt,vcnt,h_act,v_act,r,g,b);
end architecture;
