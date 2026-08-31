-- VGA Vertical Sync Generator (640x480 @ 60 Hz)
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity v_sync_gen is
    -- 480 active + 10 FP + 2 sync + 33 BP = 525 total
    generic (V_ACT:integer:=480; V_FP:integer:=10; V_SYNC:integer:=2; V_BP:integer:=33);
    port (pclk, rst, h_sync_end : in  std_logic;
          vsync    : out std_logic;
          v_active : out std_logic;
          v_cnt    : out integer range 0 to 524);
end entity;
architecture rtl of v_sync_gen is
    constant V_TOTAL : integer := V_ACT + V_FP + V_SYNC + V_BP;
    signal cnt : integer range 0 to V_TOTAL-1 := 0;
begin
    process(pclk) begin
        if rising_edge(pclk) then
            if rst='1' then cnt<=0;
            elsif h_sync_end='1' then
                if cnt=V_TOTAL-1 then cnt<=0; else cnt<=cnt+1; end if;
            end if;
        end if;
    end process;
    vsync    <= '0' when cnt >= V_ACT+V_FP and cnt < V_ACT+V_FP+V_SYNC else '1';
    v_active <= '1' when cnt < V_ACT else '0';
    v_cnt    <= cnt;
end architecture;
