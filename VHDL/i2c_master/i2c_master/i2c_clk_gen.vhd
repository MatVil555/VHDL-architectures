-- I2C Clock Generator: produces SCL at CLK/(4*DIV) and quarter-cycle ticks
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity i2c_clk_gen is
    generic (CLK_FREQ:integer:=50_000_000; I2C_FREQ:integer:=100_000);
    port (clk, rst : in  std_logic;
          scl       : out std_logic;
          q_tick    : out std_logic);  -- quarter-period tick (4× SCL)
end entity;
architecture rtl of i2c_clk_gen is
    constant QDIV : integer := CLK_FREQ / (I2C_FREQ * 4) - 1;
    signal q_cnt : integer range 0 to QDIV := 0;
    signal ph    : unsigned(1 downto 0) := "00";
begin
    process(clk) begin
        if rising_edge(clk) then
            q_tick <= '0';
            if rst='1' then q_cnt<=0; ph<="00"; scl<='1';
            elsif q_cnt=QDIV then
                q_cnt<=0; q_tick<='1';
                ph<=ph+1;
                scl <= ph(1); -- SCL high on phases 1&2, low on 0&3
            else q_cnt<=q_cnt+1; end if;
        end if;
    end process;
end architecture;
