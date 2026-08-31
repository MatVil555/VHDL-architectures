-- SPI Shift Register: MSB-first, CPOL=0/CPHA=0
library ieee; use ieee.std_logic_1164.all;
entity spi_shift_reg is
    generic (WIDTH : integer := 8);
    port (clk, rst, load, sclk_en : in std_logic;
          data_in  : in  std_logic_vector(WIDTH-1 downto 0);
          miso     : in  std_logic;
          mosi     : out std_logic;
          data_out : out std_logic_vector(WIDTH-1 downto 0);
          done     : out std_logic);
end entity;
architecture rtl of spi_shift_reg is
    signal shift : std_logic_vector(WIDTH-1 downto 0);
    signal cnt   : integer range 0 to WIDTH := 0;
begin
    process(clk) begin
        if rising_edge(clk) then
            done <= '0';
            if rst='1' then shift<=data_in; cnt<=0; mosi<='0';
            elsif load='1' then shift<=data_in; cnt<=0;
            elsif sclk_en='1' and cnt<WIDTH then
                mosi  <= shift(WIDTH-1);
                shift <= shift(WIDTH-2 downto 0) & miso;
                cnt   <= cnt + 1;
                if cnt=WIDTH-1 then data_out<=shift(WIDTH-2 downto 0)&miso; done<='1'; end if;
            end if;
        end if;
    end process;
end architecture;
