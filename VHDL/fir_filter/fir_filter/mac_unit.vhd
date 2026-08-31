-- Multiply-Accumulate Unit for FIR
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity mac_unit is
    generic (DATA_W:integer:=16; COEF_W:integer:=16; ACC_W:integer:=40);
    port (clk, rst, clr, en : in  std_logic;
          data_in  : in  signed(DATA_W-1 downto 0);
          coef_in  : in  signed(COEF_W-1 downto 0);
          acc_out  : out signed(ACC_W-1 downto 0));
end entity;
architecture rtl of mac_unit is
    signal acc : signed(ACC_W-1 downto 0) := (others=>'0');
begin
    process(clk) begin
        if rising_edge(clk) then
            if rst='1' or clr='1' then acc<=(others=>'0');
            elsif en='1' then
                acc <= acc + resize(data_in * coef_in, ACC_W);
            end if;
        end if;
    end process;
    acc_out <= acc;
end architecture;
