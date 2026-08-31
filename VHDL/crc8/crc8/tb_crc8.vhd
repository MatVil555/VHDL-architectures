library ieee; use ieee.std_logic_1164.all;
entity tb_crc8 is end entity;
architecture sim of tb_crc8 is
    signal clk,rst,start,valid_in,crc_valid:std_logic:='0';
    signal data_in,crc_out:std_logic_vector(7 downto 0);
    constant T:time:=10 ns;
    type byte_arr is array(natural range<>) of std_logic_vector(7 downto 0);
    constant MSG : byte_arr := (x"31",x"32",x"33",x"34",x"35"); -- "12345"
begin
    clk<=not clk after T/2;
    uut: entity work.crc8_top port map(clk,rst,start,data_in,valid_in,crc_out,crc_valid);
    process begin
        rst<='1'; wait for 3*T; rst<='0';
        start<='1'; wait for T; start<='0';
        for i in MSG'range loop
            data_in<=MSG(i); valid_in<='1'; wait for T;
        end loop;
        valid_in<='0'; wait for 3*T;
        report "CRC-8 result: 0x"&to_hstring(crc_out); wait;
    end process;
end architecture;
