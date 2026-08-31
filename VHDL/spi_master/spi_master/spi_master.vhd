-- SPI Master Controller
library ieee; use ieee.std_logic_1164.all;
entity spi_master is
    generic (WIDTH:integer:=8; DIV:integer:=4);
    port (clk, rst, start : in  std_logic;
          tx_data  : in  std_logic_vector(WIDTH-1 downto 0);
          miso     : in  std_logic;
          sclk     : out std_logic;
          mosi     : out std_logic;
          cs_n     : out std_logic;
          rx_data  : out std_logic_vector(WIDTH-1 downto 0);
          busy     : out std_logic;
          done     : out std_logic);
end entity;
architecture structural of spi_master is
    signal sclk_en, sclk_r, load, done_i : std_logic;
    signal active : std_logic := '0';
    component spi_clk_div is generic(DIV:integer); port(clk,rst:in std_logic;sclk_en:out std_logic); end component;
    component spi_shift_reg is generic(WIDTH:integer);
        port(clk,rst,load,sclk_en,miso:in std_logic;data_in:in std_logic_vector(WIDTH-1 downto 0);
             mosi:out std_logic;data_out:out std_logic_vector(WIDTH-1 downto 0);done:out std_logic); end component;
begin
    u_div: spi_clk_div  generic map(DIV)   port map(clk,rst,sclk_en);
    u_sr:  spi_shift_reg generic map(WIDTH) port map(clk,rst,load,sclk_en,miso,tx_data,mosi,rx_data,done_i);
    process(clk) begin
        if rising_edge(clk) then
            if rst='1' then active<='0'; load<='0'; cs_n<='1'; busy<='0'; sclk_r<='0'; done<='0';
            else
                load<='0'; done<='0';
                if start='1' and active='0' then active<='1'; load<='1'; cs_n<='0'; busy<='1'; end if;
                if sclk_en='1' and active='1' then sclk_r<=not sclk_r; end if;
                if done_i='1' then active<='0'; cs_n<='1'; busy<='0'; done<='1'; sclk_r<='0'; end if;
            end if;
        end if;
    end process;
    sclk <= sclk_r;
end architecture;
