library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_sync_fifo is end entity;
architecture sim of tb_sync_fifo is
    signal clk,rst,wr_en,rd_en,full,empty:std_logic:='0';
    signal din,dout:std_logic_vector(7 downto 0);
    signal count:integer range 0 to 16;
    constant T:time:=10 ns;
begin
    clk<=not clk after T/2;
    uut: entity work.sync_fifo_top generic map(8,16,4) port map(clk,rst,wr_en,rd_en,din,dout,full,empty,count);
    process begin
        rst<='1'; wait for 3*T; rst<='0';
        -- Write 4 words
        for i in 0 to 3 loop din<=std_logic_vector(to_unsigned(i*16+5,8)); wr_en<='1'; wait for T; end loop;
        wr_en<='0';
        -- Read them back
        rd_en<='1';
        for i in 0 to 3 loop wait for T; end loop;
        rd_en<='0';
        assert empty='1' report "FIFO not empty after drain" severity error;
        report "FIFO test complete, count="&integer'image(count); wait;
    end process;
end architecture;
