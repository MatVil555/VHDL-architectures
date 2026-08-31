-- Tapped Delay Line (shift register) for FIR filter
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity delay_line is
    generic (TAPS:integer:=8; DATA_W:integer:=16);
    port (clk, rst, en : in  std_logic;
          x_in         : in  signed(DATA_W-1 downto 0);
          taps_out     : out signed(DATA_W-1 downto 0));  -- one at a time via tap_sel
end entity;
architecture rtl of delay_line is
    type shift_t is array(0 to TAPS-1) of signed(DATA_W-1 downto 0);
    signal sr : shift_t := (others=>(others=>'0'));
    signal idx : integer range 0 to TAPS-1 := 0;
begin
    process(clk) begin
        if rising_edge(clk) then
            if rst='1' then sr<=(others=>(others=>'0')); idx<=0;
            elsif en='1' then
                for i in TAPS-1 downto 1 loop sr(i)<=sr(i-1); end loop;
                sr(0)<=x_in;
                if idx=TAPS-1 then idx<=0; else idx<=idx+1; end if;
            end if;
        end if;
    end process;
    taps_out <= sr(idx);
end architecture;
