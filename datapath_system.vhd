
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity datapath_system is
    Port (
        clk          : in  STD_LOGIC;
        reset        : in  STD_LOGIC;

        write_en     : in  STD_LOGIC;
        write_addr   : in  STD_LOGIC_VECTOR(1 downto 0);
        write_data   : in  STD_LOGIC_VECTOR(7 downto 0);

        read_addr1   : in  STD_LOGIC_VECTOR(1 downto 0);
        read_addr2   : in  STD_LOGIC_VECTOR(1 downto 0);

        acc_load     : in  STD_LOGIC;
        reg_read     : in  STD_LOGIC;
        imm_select   : in  STD_LOGIC;
        alu_enable   : in  STD_LOGIC;
        alu_op       : in  STD_LOGIC_VECTOR(2 downto 0);
        immediate    : in  STD_LOGIC_VECTOR(7 downto 0);

        read_data1   : out STD_LOGIC_VECTOR(7 downto 0);
        read_data2   : out STD_LOGIC_VECTOR(7 downto 0);
        acc_out      : out STD_LOGIC_VECTOR(7 downto 0);
        alu_result   : out STD_LOGIC_VECTOR(7 downto 0);
        zero_flag    : out STD_LOGIC
    );
end datapath_system;

architecture structural of datapath_system is

    signal reg_data1 : STD_LOGIC_VECTOR(7 downto 0);
    signal reg_data2 : STD_LOGIC_VECTOR(7 downto 0);

begin

    -- REGISTER FILE
    REG_FILE : entity work.register_file
        port map (
            clk        => clk,
            reset      => reset,
            write_en   => write_en,
            write_addr => write_addr,
            write_data => write_data,
            read_addr1 => read_addr1,
            read_addr2 => read_addr2,
            read_data1 => reg_data1,
            read_data2 => reg_data2
        );

    -- DATAPATH
    DATAPATH_UNIT : entity work.datapath
        port map (
            clk           => clk,
            reset         => reset,
            acc_load      => acc_load,
            reg_read      => reg_read,
            imm_select    => imm_select,
            alu_enable    => alu_enable,
            alu_op        => alu_op,
            register_data => reg_data1,
            immediate     => immediate,
            acc_out       => acc_out,
            alu_result    => alu_result,
            zero_flag     => zero_flag
        );

    -- REGISTER FILE OUTPUTS
    read_data1 <= reg_data1;
    read_data2 <= reg_data2;

end structural;
