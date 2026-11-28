
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_unit is
    Port (
        clk        : in  STD_LOGIC;
        reset      : in  STD_LOGIC;
        opcode     : in  STD_LOGIC_VECTOR(3 downto 0);
        zero_flag  : in  STD_LOGIC;

        pc_enable  : out STD_LOGIC;
        ir_load    : out STD_LOGIC;
        acc_load   : out STD_LOGIC;
        reg_read   : out STD_LOGIC;
        alu_enable : out STD_LOGIC;
        imm_select : out STD_LOGIC;
        pc_load    : out STD_LOGIC;
        mem_read   : out STD_LOGIC;
        mem_write  : out STD_LOGIC;
        alu_op     : out STD_LOGIC_VECTOR(2 downto 0)
    );
end control_unit;

architecture Behavioral of control_unit is

    type state_type is (
        FETCH_STATE,
        DECODE_STATE,
        EXECUTE_STATE
    );

    signal current_state : state_type := FETCH_STATE;

begin

    process(clk, reset)
    begin

        if reset = '1' then

            current_state <= FETCH_STATE;

            pc_enable  <= '0';
            ir_load    <= '0';
            acc_load   <= '0';
            reg_read   <= '0';
            alu_enable <= '0';
            imm_select <= '0';
            pc_load    <= '0';
            mem_read   <= '0';
            mem_write  <= '0';
            alu_op     <= "000";

        elsif rising_edge(clk) then

            -- Default control signals
            pc_enable  <= '0';
            ir_load    <= '0';
            acc_load   <= '0';
            reg_read   <= '0';
            alu_enable <= '0';
            imm_select <= '0';
            pc_load    <= '0';
            mem_read   <= '0';
            mem_write  <= '0';

            case current_state is

                ------------------------------------------------
                -- FETCH
                ------------------------------------------------
                when FETCH_STATE =>

                    ir_load   <= '1';
                    pc_enable <= '1';

                    current_state <= DECODE_STATE;


                ------------------------------------------------
                -- DECODE
                ------------------------------------------------
                when DECODE_STATE =>

                    current_state <= EXECUTE_STATE;


                ------------------------------------------------
                -- EXECUTE
                ------------------------------------------------
                when EXECUTE_STATE =>

                    case opcode is

                        -- NOP
                        when "0000" =>
                            null;

                        -- MOV ACC, Rn
                        when "0001" =>

                            reg_read <= '1';
                            acc_load <= '1';


                        -- ADD ACC, Rn
                        when "0010" =>

                            reg_read   <= '1';
                            alu_enable <= '1';
                            acc_load   <= '1';
                            alu_op     <= "000";


                        -- SUB ACC, Rn
                        when "0011" =>

                            reg_read   <= '1';
                            alu_enable <= '1';
                            acc_load   <= '1';
                            alu_op     <= "001";


                        -- AND ACC, Rn
                        when "0100" =>

                            reg_read   <= '1';
                            alu_enable <= '1';
                            acc_load   <= '1';
                            alu_op     <= "010";


                        -- OR ACC, Rn
                        when "0101" =>

                            reg_read   <= '1';
                            alu_enable <= '1';
                            acc_load   <= '1';
                            alu_op     <= "011";


                        -- XOR ACC, Rn
                        when "0110" =>

                            reg_read   <= '1';
                            alu_enable <= '1';
                            acc_load   <= '1';
                            alu_op     <= "100";


                        -- LDI ACC, immediate
                        when "0111" =>

                            imm_select <= '1';
                            acc_load   <= '1';


                        -- STORE
                        when "1000" =>

                            mem_write <= '1';


                        -- LOAD
                        when "1001" =>

                            mem_read <= '1';
                            acc_load <= '1';


                        -- JMP
                        when "1010" =>

                            pc_load <= '1';


                        -- JZ: Jump only if ACC is zero
                        when "1011" =>

                            if zero_flag = '1' then
                                pc_load <= '1';
                            end if;


                        -- Invalid/reserved instruction
                        when others =>

                            null;

                    end case;

                    current_state <= FETCH_STATE;

            end case;

        end if;

    end process;

end Behavioral;
