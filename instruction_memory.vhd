
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;



entity instruction_memory is
    Port ( address : in STD_LOGIC_VECTOR(3 downto 0);
           instruction : out STD_LOGIC_VECTOR(7 downto 0));
end instruction_memory;

architecture Behavioral of instruction_memory is
    type memory_array is array(0 to 15) of STD_LOGIC_VECTOR(7 downto 0);
    
    signal memory : memory_array := (
        0 => "01110001",
        1 => "00100001",
        2 => "00110010",
        3 => "10100111",
        4 => "00000000",
        5 => "00000000",
        6 => "00000000",
        7 => "00000000",
        8 => "00000000",
        9 => "00000000",
        10 => "00000000",
        11 => "00000000",
        12 => "00000000",
        13 => "00000000",
        14 => "00000000",
        15 => "00000000"
    );

begin
    instruction <= memory(to_integer(unsigned(address)));


end Behavioral;
