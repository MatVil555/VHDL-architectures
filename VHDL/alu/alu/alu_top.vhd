-- 8-bit ALU Top-Level
-- opcode: 000=ADD 001=SUB 010=AND 011=OR 100=XOR 101=NOT 110=SHL 111=SHR
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity alu_top is
    generic (WIDTH : integer := 8);
    port (clk, rst : in  std_logic;
          a, b     : in  std_logic_vector(WIDTH-1 downto 0);
          opcode   : in  std_logic_vector(2 downto 0);
          shamt    : in  integer range 0 to WIDTH-1;
          result   : out std_logic_vector(WIDTH-1 downto 0);
          zero     : out std_logic;
          carry    : out std_logic;
          overflow : out std_logic;
          negative : out std_logic);
end entity;
architecture structural of alu_top is
    signal add_res : signed(WIDTH-1 downto 0);
    signal log_res, sft_res : std_logic_vector(WIDTH-1 downto 0);
    signal carry_i, ovf_i   : std_logic;
    signal mux_out : std_logic_vector(WIDTH-1 downto 0);
    signal reg_out : std_logic_vector(WIDTH-1 downto 0);
    component adder_sub  is generic(WIDTH:integer); port(a,b:in signed(WIDTH-1 downto 0);sub:in std_logic;result:out signed(WIDTH-1 downto 0);carry,overflow:out std_logic); end component;
    component logic_unit is generic(WIDTH:integer); port(a,b:in std_logic_vector(WIDTH-1 downto 0);op:in std_logic_vector(1 downto 0);result:out std_logic_vector(WIDTH-1 downto 0)); end component;
    component shifter     is generic(WIDTH:integer); port(a:in std_logic_vector(WIDTH-1 downto 0);shamt:in integer range 0 to WIDTH-1;dir:in std_logic_vector(1 downto 0);result:out std_logic_vector(WIDTH-1 downto 0)); end component;
begin
    u_add: adder_sub  generic map(WIDTH) port map(signed(a),signed(b),opcode(0),add_res,carry_i,ovf_i);
    u_log: logic_unit generic map(WIDTH) port map(a,b,opcode(1 downto 0),log_res);
    u_sft: shifter    generic map(WIDTH) port map(a,shamt,'0'&opcode(0),sft_res);

    with opcode select mux_out <=
        std_logic_vector(add_res) when "000"|"001",
        log_res                   when "010"|"011"|"100"|"101",
        sft_res                   when others;

    process(clk) begin
        if rising_edge(clk) then
            if rst='1' then reg_out<=(others=>'0'); carry<='0'; overflow<='0';
            else reg_out<=mux_out; carry<=carry_i; overflow<=ovf_i; end if;
        end if;
    end process;
    result   <= reg_out;
    zero     <= '1' when reg_out=(reg_out'range=>'0') else '0';
    negative <= reg_out(WIDTH-1);
end architecture;
