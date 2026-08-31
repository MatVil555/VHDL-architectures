-- Countdown timer for traffic light durations
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity timer is
    generic (CLK_FREQ : integer := 50_000_000);
    port (clk, rst, load : in  std_logic;
          seconds  : in  integer range 0 to 255;
          expired  : out std_logic);
end entity;
architecture rtl of timer is
    signal tick_cnt : integer range 0 to CLK_FREQ-1 := 0;
    signal sec_cnt  : integer range 0 to 255 := 0;
begin
    process(clk) begin
        if rising_edge(clk) then
            expired <= '0';
            if rst='1' then tick_cnt<=0; sec_cnt<=0;
            elsif load='1' then sec_cnt<=seconds; tick_cnt<=0;
            elsif tick_cnt=CLK_FREQ-1 then
                tick_cnt<=0;
                if sec_cnt>0 then
                    sec_cnt<=sec_cnt-1;
                    if sec_cnt=1 then expired<='1'; end if;
                end if;
            else tick_cnt<=tick_cnt+1; end if;
        end if;
    end process;
end architecture;
