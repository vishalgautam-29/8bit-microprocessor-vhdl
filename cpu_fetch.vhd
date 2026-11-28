
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity cpu_fetch is
    Port (
        clk                 : in  STD_LOGIC;
        reset               : in  STD_LOGIC;
        pc_enable           : in  STD_LOGIC;
        pc_load             : in  STD_LOGIC;
        pc_load_data        : in  STD_LOGIC_VECTOR(7 downto 0);
        ir_load             : in  STD_LOGIC;
        pc_debug            : out STD_LOGIC_VECTOR(7 downto 0);
        instruction_debug   : out STD_LOGIC_VECTOR(7 downto 0);
        ir_debug            : out STD_LOGIC_VECTOR(7 downto 0)
    );
end cpu_fetch;

architecture structural of cpu_fetch is

    signal pc_signal          : STD_LOGIC_VECTOR(7 downto 0);
    signal instruction_signal : STD_LOGIC_VECTOR(7 downto 0);
    signal ir_signal          : STD_LOGIC_VECTOR(7 downto 0);

begin

    PC_UNIT : entity work.program_counter
        port map (
            clk       => clk,
            reset     => reset,
            enable    => pc_enable,
            load      => pc_load,
            load_data => pc_load_data,
            pc_out    => pc_signal
        );

    IM_UNIT : entity work.instruction_memory
        port map (
            address     => pc_signal(3 downto 0),
            instruction => instruction_signal
        );

    IR_UNIT : entity work.instruction_register
        port map (
            clk             => clk,
            reset           => reset,
            load            => ir_load,
            instruction_in  => instruction_signal,
            instruction_out => ir_signal
        );

    pc_debug          <= pc_signal;
    instruction_debug <= instruction_signal;
    ir_debug          <= ir_signal;

end structural;
