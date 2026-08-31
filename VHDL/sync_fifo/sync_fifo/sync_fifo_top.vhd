-- Synchronous FIFO Top-Level
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity sync_fifo_top is
    generic (DATA_W:integer:=8; DEPTH:integer:=16; ADDR_W:integer:=4);
    port (clk, rst      : in  std_logic;
          wr_en, rd_en  : in  std_logic;
          din           : in  std_logic_vector(DATA_W-1 downto 0);
          dout          : out std_logic_vector(DATA_W-1 downto 0);
          full, empty   : out std_logic;
          count         : out integer range 0 to DEPTH);
end entity;
architecture structural of sync_fifo_top is
    signal wp, rp : unsigned(ADDR_W-1 downto 0);
    signal full_i : std_logic;
    component fifo_mem  is generic(DATA_W,DEPTH,ADDR_W:integer); port(clk:in std_logic;wr_en:in std_logic;wr_ptr,rd_ptr:in unsigned(ADDR_W-1 downto 0);din:in std_logic_vector(DATA_W-1 downto 0);dout:out std_logic_vector(DATA_W-1 downto 0)); end component;
    component fifo_ctrl is generic(DEPTH,ADDR_W:integer); port(clk,rst,wr_en,rd_en:in std_logic;wr_ptr,rd_ptr:out unsigned(ADDR_W-1 downto 0);full,empty:out std_logic;count:out integer range 0 to DEPTH); end component;
begin
    u_mem:  fifo_mem  generic map(DATA_W,DEPTH,ADDR_W) port map(clk,wr_en and not full_i,wp,rp,din,dout);
    u_ctrl: fifo_ctrl generic map(DEPTH,ADDR_W)        port map(clk,rst,wr_en,rd_en,wp,rp,full_i,empty,count);
    full <= full_i;
end architecture;
