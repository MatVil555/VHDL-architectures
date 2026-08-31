-- 8-tap FIR Filter Top-Level
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity fir_top is
    generic (TAPS:integer:=8; DATA_W:integer:=16; COEF_W:integer:=16; ACC_W:integer:=40);
    port (clk, rst, en : in  std_logic;
          x_in         : in  signed(DATA_W-1 downto 0);
          y_out        : out signed(DATA_W-1 downto 0);
          valid        : out std_logic);
end entity;
architecture structural of fir_top is
    signal tap_data, coef_data : signed(DATA_W-1 downto 0);
    signal coef_s : signed(COEF_W-1 downto 0);
    signal acc    : signed(ACC_W-1 downto 0);
    signal tap_idx: integer range 0 to TAPS-1 := 0;
    signal clr, mac_en, valid_i : std_logic := '0';
    signal cnt    : integer range 0 to TAPS := 0;
    component delay_line is generic(TAPS,DATA_W:integer); port(clk,rst,en:in std_logic;x_in:in signed(DATA_W-1 downto 0);taps_out:out signed(DATA_W-1 downto 0)); end component;
    component mac_unit   is generic(DATA_W,COEF_W,ACC_W:integer); port(clk,rst,clr,en:in std_logic;data_in:in signed(DATA_W-1 downto 0);coef_in:in signed(COEF_W-1 downto 0);acc_out:out signed(ACC_W-1 downto 0)); end component;
    component coeff_rom  is generic(TAPS,COEF_W:integer); port(addr:in integer range 0 to TAPS-1;coef_out:out signed(COEF_W-1 downto 0)); end component;
begin
    u_dl:  delay_line generic map(TAPS,DATA_W) port map(clk,rst,en,x_in,tap_data);
    u_rom: coeff_rom  generic map(TAPS,COEF_W) port map(tap_idx,coef_s);
    u_mac: mac_unit   generic map(DATA_W,COEF_W,ACC_W) port map(clk,rst,clr,mac_en,tap_data,coef_s,acc);

    process(clk) begin
        if rising_edge(clk) then
            clr<='0'; valid_i<='0'; mac_en<='0';
            if rst='1' then cnt<=0; tap_idx<=0;
            elsif en='1' or cnt>0 then
                mac_en<='1';
                if cnt=TAPS-1 then
                    cnt<=0; tap_idx<=0; clr<='1'; valid_i<='1';
                else cnt<=cnt+1; if tap_idx=TAPS-1 then tap_idx<=0; else tap_idx<=tap_idx+1; end if;
                end if;
            end if;
        end if;
    end process;
    -- Truncate accumulator to output width (drop LSBs, keep guard bits)
    y_out <= acc(ACC_W-2 downto ACC_W-DATA_W-1);
    valid <= valid_i;
end architecture;
