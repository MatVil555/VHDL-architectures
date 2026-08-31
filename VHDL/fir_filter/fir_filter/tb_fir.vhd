library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_fir is end entity;
architecture sim of tb_fir is
    signal clk,rst,en,valid:std_logic:='0';
    signal x_in,y_out:signed(15 downto 0);
    constant T:time:=10 ns;
begin
    clk<=not clk after T/2;
    uut: entity work.fir_top generic map(8,16,16,40) port map(clk,rst,en,x_in,y_out,valid);
    process begin
        rst<='1'; wait for 5*T; rst<='0';
        -- Feed impulse
        x_in<=to_signed(32767,16); en<='1'; wait for T;
        x_in<=to_signed(0,16);
        for i in 0 to 30 loop wait for T; end loop;
        en<='0';
        report "FIR impulse response complete"; wait;
    end process;
end architecture;
