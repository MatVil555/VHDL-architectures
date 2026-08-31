-- Dual-port synchronous RAM for FIFO storage
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity fifo_mem is
    generic (DATA_W:integer:=8; DEPTH:integer:=16; ADDR_W:integer:=4);
    port (clk    : in  std_logic;
          wr_en  : in  std_logic;
          wr_ptr : in  unsigned(ADDR_W-1 downto 0);
          rd_ptr : in  unsigned(ADDR_W-1 downto 0);
          din    : in  std_logic_vector(DATA_W-1 downto 0);
          dout   : out std_logic_vector(DATA_W-1 downto 0));
end entity;
architecture rtl of fifo_mem is
    type mem_t is array(0 to DEPTH-1) of std_logic_vector(DATA_W-1 downto 0);
    signal mem : mem_t := (others=>(others=>'0'));
begin
    process(clk) begin
        if rising_edge(clk) then
            if wr_en='1' then mem(to_integer(wr_ptr)) <= din; end if;
        end if;
    end process;
    dout <= mem(to_integer(rd_ptr));
end architecture;
