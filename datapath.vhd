
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity datapath is
    Port (
        clk          : in  STD_LOGIC;
        reset        : in  STD_LOGIC;
        acc_load     : in  STD_LOGIC;
        reg_read     : in  STD_LOGIC;
        imm_select   : in  STD_LOGIC;
        alu_enable   : in  STD_LOGIC;
        alu_op       : in  STD_LOGIC_VECTOR(2 downto 0);
        register_data: in  STD_LOGIC_VECTOR(7 downto 0);
        immediate    : in  STD_LOGIC_VECTOR(7 downto 0);
        acc_out      : out STD_LOGIC_VECTOR(7 downto 0);
        alu_result   : out STD_LOGIC_VECTOR(7 downto 0);
        zero_flag    : out STD_LOGIC
    );
end datapath;

architecture structural of datapath is

    signal acc    : STD_LOGIC_VECTOR(7 downto 0);
    signal alu_a  : STD_LOGIC_VECTOR(7 downto 0);
    signal alu_b  : STD_LOGIC_VECTOR(7 downto 0);
    signal result : STD_LOGIC_VECTOR(7 downto 0);

begin

    -- ALU inputs
    alu_a <= acc;

    alu_b <= register_data when reg_read = '1'
             else (others => '0');

    -- ALU
    ALU_UNIT : entity work.alu
        port map (
            A      => alu_a,
            B      => alu_b,
            ALU_OP => alu_op,
            RESULT => result
        );

    -- ACCUMULATOR
    process(clk, reset)
    begin
        if reset = '1' then
            acc <= (others => '0');

        elsif rising_edge(clk) then
            if acc_load = '1' then

                if imm_select = '1' then
                    acc <= immediate;

                elsif alu_enable = '1' then
                    acc <= result;

                elsif reg_read = '1' then
                    acc <= register_data;

                end if;

            end if;
        end if;
    end process;

    -- OUTPUTS
    acc_out    <= acc;
    alu_result <= result;

    -- ZERO FLAG
    zero_flag <= '1' when acc = "00000000" else '0';

end structural;
