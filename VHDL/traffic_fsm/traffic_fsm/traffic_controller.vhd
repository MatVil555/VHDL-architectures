-- Traffic Light FSM (NS and EW directions)
-- States: NS_GREEN → NS_YELLOW → EW_GREEN → EW_YELLOW → ...
library ieee; use ieee.std_logic_1164.all;
entity traffic_controller is
    port (clk, rst, expired : in  std_logic;
          load_timer  : out std_logic;
          phase_time  : out integer range 0 to 255;
          ns_state    : out std_logic_vector(1 downto 0); -- 00=RED 01=GREEN 10=YELLOW
          ew_state    : out std_logic_vector(1 downto 0));
end entity;
architecture rtl of traffic_controller is
    type state_t is (NS_GREEN, NS_YELLOW, EW_GREEN, EW_YELLOW);
    signal state : state_t := NS_GREEN;
    constant T_GREEN  : integer := 30;
    constant T_YELLOW : integer := 5;
begin
    process(clk) begin
        if rising_edge(clk) then
            load_timer<='0';
            if rst='1' then state<=NS_GREEN; load_timer<='1'; phase_time<=T_GREEN;
            elsif expired='1' then
                load_timer<='1';
                case state is
                    when NS_GREEN  => state<=NS_YELLOW; phase_time<=T_YELLOW;
                    when NS_YELLOW => state<=EW_GREEN;  phase_time<=T_GREEN;
                    when EW_GREEN  => state<=EW_YELLOW; phase_time<=T_YELLOW;
                    when EW_YELLOW => state<=NS_GREEN;  phase_time<=T_GREEN;
                end case;
            end if;
        end if;
    end process;
    ns_state <= "01" when state=NS_GREEN else "10" when state=NS_YELLOW else "00";
    ew_state <= "01" when state=EW_GREEN else "10" when state=EW_YELLOW else "00";
end architecture;
