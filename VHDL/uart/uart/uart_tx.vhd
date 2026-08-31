-- UART Transmitter (8N1)
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity uart_tx is
    port (clk, rst, tick, tx_start : in std_logic;
          tx_data : in std_logic_vector(7 downto 0);
          tx_out  : out std_logic; tx_busy : out std_logic);
end entity;
architecture rtl of uart_tx is
    type state_t is (IDLE, START, DATA, STOP);
    signal state : state_t := IDLE;
    signal shift_reg : std_logic_vector(7 downto 0);
    signal bit_cnt   : integer range 0 to 7 := 0;
begin
    process(clk) begin
        if rising_edge(clk) then
            if rst = '1' then state <= IDLE; tx_out <= '1'; tx_busy <= '0';
            else
                case state is
                    when IDLE =>
                        tx_out <= '1'; tx_busy <= '0';
                        if tx_start = '1' then
                            shift_reg <= tx_data; state <= START; tx_busy <= '1';
                        end if;
                    when START =>
                        if tick = '1' then tx_out <= '0'; state <= DATA; bit_cnt <= 0; end if;
                    when DATA =>
                        if tick = '1' then
                            tx_out <= shift_reg(0);
                            shift_reg <= '0' & shift_reg(7 downto 1);
                            if bit_cnt = 7 then state <= STOP; else bit_cnt <= bit_cnt+1; end if;
                        end if;
                    when STOP =>
                        if tick = '1' then tx_out <= '1'; state <= IDLE; end if;
                end case;
            end if;
        end if;
    end process;
end architecture;
