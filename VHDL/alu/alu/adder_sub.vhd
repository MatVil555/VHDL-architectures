-- Ripple-carry Adder/Subtractor with overflow detection
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity adder_sub is
    generic (WIDTH : integer := 8);
    port (a, b    : in  signed(WIDTH-1 downto 0);
          sub      : in  std_logic;
          result   : out signed(WIDTH-1 downto 0);
          carry    : out std_logic;
          overflow : out std_logic);
end entity;
architecture rtl of adder_sub is
    signal b_sel : signed(WIDTH-1 downto 0);
    signal sum   : signed(WIDTH downto 0);
begin
    b_sel <= -b when sub='1' else b;
    sum   <= resize(a,WIDTH+1) + resize(b_sel,WIDTH+1);
    result   <= sum(WIDTH-1 downto 0);
    carry    <= sum(WIDTH);
    overflow <= (a(WIDTH-1) xnor b_sel(WIDTH-1)) and (a(WIDTH-1) xor sum(WIDTH-1));
end architecture;
