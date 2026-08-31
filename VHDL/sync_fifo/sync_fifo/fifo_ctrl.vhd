-- FIFO Controller: manages read/write pointers and flags
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity fifo_ctrl is
    generic (DEPTH:integer:=16; ADDR_W:integer:=4);
    port (clk, rst, wr_en, rd_en : in  std_logic;
          wr_ptr : out unsigned(ADDR_W-1 downto 0);
          rd_ptr : out unsigned(ADDR_W-1 downto 0);
          full   : out std_logic;
          empty  : out std_logic;
          count  : out integer range 0 to DEPTH);
end entity;
architecture rtl of fifo_ctrl is
    signal wp, rp : unsigned(ADDR_W-1 downto 0) := (others=>'0');
    signal cnt    : integer range 0 to DEPTH := 0;
begin
    process(clk) begin
        if rising_edge(clk) then
            if rst='1' then wp<=(others=>'0'); rp<=(others=>'0'); cnt<=0;
            else
                if wr_en='1' and cnt<DEPTH then
                    wp <= wp+1; cnt <= cnt+1;
                end if;
                if rd_en='1' and cnt>0 then
                    rp <= rp+1; cnt <= cnt-1;
                end if;
                if wr_en='1' and rd_en='1' then cnt<=cnt; end if;
            end if;
        end if;
    end process;
    wr_ptr <= wp; rd_ptr <= rp;
    full   <= '1' when cnt=DEPTH else '0';
    empty  <= '1' when cnt=0     else '0';
    count  <= cnt;
end architecture;
