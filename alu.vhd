

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    Port ( A : in STD_LOGIC_VECTOR (7 downto 0);
           B : in STD_LOGIC_VECTOR (7 downto 0);
           ALU_OP : in STD_LOGIC_VECTOR (2 downto 0);
           RESULT : out STD_LOGIC_VECTOR (7 downto 0));
end alu;

architecture Behavioral of alu is
begin
    process(A, B, ALU_OP)
    begin
        case ALU_OP is 
            when "000" =>
                RESULT <= std_logic_vector(unsigned(A) + unsigned(b));
            when "001" =>
                RESULT <= std_logic_vector(unsigned(A) - unsigned(B));
            when "010" =>
                RESULT <= A and B;
            when "011" =>
                RESULT <= A or B;
            when "100" =>
                RESULT <= A xor B;
            when others =>
                RESULT <= (others => '0');
        end case;
    end process;
    


end Behavioral;
