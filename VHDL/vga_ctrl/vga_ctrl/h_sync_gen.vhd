-- VGA Horizontal Sync Generator (640x480 @ 60 Hz, 25 MHz pixel clock)
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity h_sync_gen is
    -- 640 active + 16 FP + 96 sync + 48 BP = 800 total
    generic (H_ACT:integer:=640; H_FP:integer:=16; H_SYNC:integer:=96; H_BP:integer:=48);
    port (pclk, rst : in  std_logic;
          hsync      : out std_logic;
          h_active   : out std_logic;
          h_cnt      : out integer range 0 to 799);
end entity;
architecture rtl of h_sync_gen is
    constant H_TOTAL : integer := H_ACT + H_FP + H_SYNC + H_BP;
    signal cnt : integer range 0 to H_TOTAL-1 := 0;
begin
    process(pclk) begin
        if rising_edge(pclk) then
            if rst='1' then cnt<=0;
            elsif cnt=H_TOTAL-1 then cnt<=0;
            else cnt<=cnt+1; end if;
        end if;
    end process;
    hsync    <= '0' when cnt >= H_ACT+H_FP and cnt < H_ACT+H_FP+H_SYNC else '1';
    h_active <= '1' when cnt < H_ACT else '0';
    h_cnt    <= cnt;
end architecture;
