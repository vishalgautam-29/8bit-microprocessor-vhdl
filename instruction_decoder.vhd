

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity instruction_decoder is
    Port ( opcode : in STD_LOGIC_VECTOR(3 downto 0);
           nop : out STD_LOGIC;
           mov : out STD_LOGIC;
           add : out STD_LOGIC;
           sub : out STD_LOGIC;
           and_op : out STD_LOGIC;
           or_op : out STD_LOGIC;
           xor_op : out STD_LOGIC;
           ldi : out STD_LOGIC;
           store : out STD_LOGIC;
           load : out STD_LOGIC;
           jump : out STD_LOGIC;
           jz : out STD_LOGIC);
end instruction_decoder;

architecture Behavioral of instruction_decoder is

begin
    process(opcode)
    begin
        --Default : all instructions inactive
        nop <= '0';
        mov <= '0';
        add <= '0';
        sub <= '0';
        and_op <= '0';
        or_op <= '0';
        xor_op <= '0';
        ldi <= '0';
        store <= '0';
        load <= '0';
        jump <= '0';
        jz <= '0';
        
        case opcode is
            when "0000" =>
                nop <= '1';
            when "0001" =>
                mov <= '1';
            when "0010" =>
                add <= '1';
            when "0011" =>
                sub <= '1';
            when "0100" =>
                and_op <= '1';
            when "0101" =>
                or_op <= '1';
            when "0110" =>
                xor_op <= '1';
            when "0111" =>
                ldi <= '1';
            when "1000" =>
                store <= '1';
            when "1001" =>
                load <= '1';
            when "1010" =>
                jump <= '1';
            when "1011" =>
                jz <= '1';
            when others =>
                null;
        end case;
    end process;
            
end Behavioral;
