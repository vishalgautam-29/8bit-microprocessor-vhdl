----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09/10/2026 12:01:28 AM
-- Design Name: 
-- Module Name: register_file - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;



entity register_file is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           write_en : in STD_LOGIC;
           write_addr : in STD_LOGIC_VECTOR(1 downto 0);
           write_data : in STD_LOGIC_VECTOR(7 downto 0);
           read_addr1 : in STD_LOGIC_VECTOR(1 downto 0);
           read_addr2 : in STD_LOGIC_VECTOR(1 downto 0);
           read_data1 : out STD_LOGIC_VECTOR(7 downto 0);
           read_data2 : out STD_LOGIC_VECTOR(7 downto 0));
end register_file;

architecture Behavioral of register_file is
    type register_array is array (0 to 3) of STD_LOGIC_VECTOR(7 downto 0);

    signal registers : register_array := (others => (others => '0'));

begin

    process(clk)
    begin
        if rising_edge(clk) then

            if reset = '1' then
                registers <= (others => (others => '0'));

            elsif write_en = '1' then
                registers(to_integer(unsigned(write_addr))) <= write_data;
            end if;

        end if;
    end process;

    read_data1 <= registers(to_integer(unsigned(read_addr1)));
    read_data2 <= registers(to_integer(unsigned(read_addr2)));
end Behavioral;
