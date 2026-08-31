-- I2C Master FSM: generates START, address+R/W, data bytes, STOP
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity i2c_fsm is
    port (clk, rst, q_tick, start : in  std_logic;
          addr     : in  std_logic_vector(6 downto 0);
          rw       : in  std_logic;
          tx_data  : in  std_logic_vector(7 downto 0);
          sda_out  : out std_logic;
          sda_oe   : out std_logic;   -- '1' = drive bus
          sda_in   : in  std_logic;
          rx_data  : out std_logic_vector(7 downto 0);
          busy     : out std_logic;
          ack_err  : out std_logic;
          done     : out std_logic);
end entity;
architecture rtl of i2c_fsm is
    type state_t is (IDLE, S_START, S_ADDR, S_ACK, S_DATA, S_DACK, S_STOP);
    signal state   : state_t := IDLE;
    signal shift   : std_logic_vector(8 downto 0);
    signal bit_cnt : integer range 0 to 8 := 0;
    signal phase   : unsigned(1 downto 0) := "00";
begin
    process(clk) begin
        if rising_edge(clk) then
            done<='0'; ack_err<='0';
            if rst='1' then state<=IDLE; sda_out<='1'; sda_oe<='1'; busy<='0';
            else
                if q_tick='1' then phase<=phase+1; end if;
                case state is
                    when IDLE =>
                        sda_out<='1'; sda_oe<='1'; busy<='0';
                        if start='1' then state<=S_START; busy<='1'; phase<="00"; end if;
                    when S_START =>
                        if q_tick='1' and phase="01" then
                            sda_out<='0'; -- SDA low while SCL still high = START
                            shift <= addr & rw & '1';
                            bit_cnt<=8; state<=S_ADDR;
                        end if;
                    when S_ADDR =>
                        if q_tick='1' and phase="00" then
                            sda_out<=shift(8); shift<=shift(7 downto 0)&'0';
                            if bit_cnt=0 then state<=S_ACK; sda_oe<='0';
                            else bit_cnt<=bit_cnt-1; end if;
                        end if;
                    when S_ACK =>
                        if q_tick='1' and phase="10" then
                            if sda_in='1' then ack_err<='1'; state<=S_STOP;
                            else
                                sda_oe<='1';
                                if rw='0' then shift<=tx_data&'1'; bit_cnt<=8; state<=S_DATA;
                                else state<=S_DATA; bit_cnt<=8; sda_oe<='0'; end if;
                            end if;
                        end if;
                    when S_DATA =>
                        if q_tick='1' and phase="00" then
                            if rw='0' then sda_out<=shift(8); shift<=shift(7 downto 0)&'0';
                            else shift<=shift(7 downto 0)&sda_in; end if;
                            if bit_cnt=0 then
                                if rw='1' then rx_data<=shift(7 downto 0); end if;
                                state<=S_DACK; sda_oe <= not rw;
                            else bit_cnt<=bit_cnt-1; end if;
                        end if;
                    when S_DACK =>
                        if q_tick='1' and phase="10" then
                            state<=S_STOP; sda_out<='0'; sda_oe<='1';
                        end if;
                    when S_STOP =>
                        if q_tick='1' and phase="01" then
                            sda_out<='1'; done<='1'; state<=IDLE;
                        end if;
                end case;
            end if;
        end if;
    end process;
end architecture;
