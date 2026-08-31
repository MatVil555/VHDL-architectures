-- Coefficient ROM for 8-tap low-pass FIR (Hanning window, Fc=0.1*Fs)
-- Coefficients are Q1.15 fixed-point (×32768)
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity coeff_rom is
    generic (TAPS:integer:=8; COEF_W:integer:=16);
    port (addr     : in  integer range 0 to TAPS-1;
          coef_out : out signed(COEF_W-1 downto 0));
end entity;
architecture rtl of coeff_rom is
    type coef_t is array(0 to 7) of signed(15 downto 0);
    -- Low-pass FIR coefficients (symmetric)
    constant COEFS : coef_t := (
        to_signed(  328, 16), to_signed( 1024, 16),
        to_signed( 3728, 16), to_signed( 9830, 16),
        to_signed( 9830, 16), to_signed( 3728, 16),
        to_signed( 1024, 16), to_signed(  328, 16));
begin
    coef_out <= COEFS(addr);
end architecture;
