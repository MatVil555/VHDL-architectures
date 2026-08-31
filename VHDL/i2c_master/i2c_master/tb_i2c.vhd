library ieee; use ieee.std_logic_1164.all;
entity tb_i2c is end entity;
architecture sim of tb_i2c is
    signal clk,rst,start,rw,busy,ack_err,done,scl:std_logic:='0';
    signal addr:std_logic_vector(6 downto 0):="1010000";
    signal tx_data,rx_data:std_logic_vector(7 downto 0);
    signal sda:std_logic;
    constant T:time:=20 ns;
begin
    clk<=not clk after T/2;
    sda<='0' when sda='Z' else sda; -- simulate ACK from slave
    uut: entity work.i2c_top generic map(50_000_000,400_000) -- 400kHz for faster sim
         port map(clk,rst,start,addr,rw,tx_data,rx_data,scl,sda,busy,ack_err,done);
    process begin
        rst<='1'; wait for 10*T; rst<='0';
        tx_data<=x"A5"; rw<='0'; start<='1'; wait for T; start<='0';
        wait until done='1';
        report "I2C write done, ack_err="&std_logic'image(ack_err); wait;
    end process;
end architecture;
