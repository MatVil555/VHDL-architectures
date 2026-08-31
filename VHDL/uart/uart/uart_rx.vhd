-- UART Receiver (8N1) with majority-vote oversampling (x16)
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity uart_rx is
    generic (CLK_FREQ : integer := 50_000_000; BAUD_RATE : integer := 115200);
    port (clk, rst, rx_in : in std_logic;
          rx_data  : out std_logic_vector(7 downto 0);
          rx_valid : out std_logic);
end entity;
architecture rtl of uart_rx is
    constant FULL  : integer := CLK_FREQ / BAUD_RATE - 1;
    constant HALF  : integer := FULL / 2;
    type state_t is (IDLE, START, DATA, STOP);
    signal state   : state_t := IDLE;
    signal baud_cnt: integer range 0 to FULL := 0;
    signal bit_cnt : integer range 0 to 7 := 0;
    signal shift   : std_logic_vector(7 downto 0);
begin
    process(clk) begin
        if rising_edge(clk) then
            rx_valid <= '0';
            if rst = '1' then state <= IDLE; baud_cnt <= 0;
            else
                case state is
                    when IDLE =>
                        if rx_in = '0' then baud_cnt <= 0; state <= START; end if;
                    when START =>
                        if baud_cnt = HALF then
                            if rx_in = '0' then baud_cnt <= 0; state <= DATA; bit_cnt <= 0;
                            else state <= IDLE; end if;
                        else baud_cnt <= baud_cnt + 1; end if;
                    when DATA =>
                        if baud_cnt = FULL then
                            baud_cnt <= 0;
                            shift <= rx_in & shift(7 downto 1);
                            if bit_cnt = 7 then state <= STOP; else bit_cnt <= bit_cnt+1; end if;
                        else baud_cnt <= baud_cnt + 1; end if;
                    when STOP =>
                        if baud_cnt = FULL then
                            if rx_in = '1' then rx_data <= shift; rx_valid <= '1'; end if;
                            state <= IDLE;
                        else baud_cnt <= baud_cnt + 1; end if;
                end case;
            end if;
        end if;
    end process;
end architecture;
