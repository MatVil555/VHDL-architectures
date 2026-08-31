library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_alu is end entity;
architecture sim of tb_alu is
    signal clk,rst,zero,carry,overflow,negative:std_logic:='0';
    signal a,b,result:std_logic_vector(7 downto 0);
    signal opcode:std_logic_vector(2 downto 0);
    signal shamt:integer range 0 to 7:=0;
    constant T:time:=10 ns;
begin
    clk<=not clk after T/2;
    uut: entity work.alu_top generic map(8) port map(clk,rst,a,b,opcode,shamt,result,zero,carry,overflow,negative);
    process begin
        rst<='1'; wait for 2*T; rst<='0';
        a<=x"0F"; b<=x"01"; opcode<="000"; wait for 2*T; -- ADD
        assert result=x"10" report "ADD fail" severity error;
        a<=x"0A"; b<=x"05"; opcode<="001"; wait for 2*T; -- SUB
        a<=x"FF"; b<=x"AA"; opcode<="010"; wait for 2*T; -- AND
        a<=x"F0"; shamt<=2; opcode<="110"; wait for 2*T;  -- SHL
        report "ALU tests complete"; wait;
    end process;
end architecture;
