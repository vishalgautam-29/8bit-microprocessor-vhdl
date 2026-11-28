
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity cpu_top is
    Port (
        clk               : in  STD_LOGIC;
        reset             : in  STD_LOGIC;

        -- Register file initialization / test interface
        write_en          : in  STD_LOGIC;
        write_addr        : in  STD_LOGIC_VECTOR(1 downto 0);
        write_data        : in  STD_LOGIC_VECTOR(7 downto 0);

        -- Debug outputs
        pc_debug          : out STD_LOGIC_VECTOR(7 downto 0);
        instruction_debug : out STD_LOGIC_VECTOR(7 downto 0);
        ir_debug          : out STD_LOGIC_VECTOR(7 downto 0);
        acc_debug         : out STD_LOGIC_VECTOR(7 downto 0);
        alu_debug         : out STD_LOGIC_VECTOR(7 downto 0);
        reg1_debug        : out STD_LOGIC_VECTOR(7 downto 0);
        reg2_debug        : out STD_LOGIC_VECTOR(7 downto 0)
    );
end cpu_top;

architecture Structural of cpu_top is

    signal opcode       : STD_LOGIC_VECTOR(3 downto 0);
    signal operand      : STD_LOGIC_VECTOR(3 downto 0);

    signal pc_enable    : STD_LOGIC;
    signal ir_load      : STD_LOGIC;
    signal acc_load     : STD_LOGIC;
    signal reg_read     : STD_LOGIC;
    signal alu_enable   : STD_LOGIC;
    signal imm_select   : STD_LOGIC;
    signal pc_load      : STD_LOGIC;
    signal mem_read     : STD_LOGIC;
    signal mem_write    : STD_LOGIC;
    signal alu_op       : STD_LOGIC_VECTOR(2 downto 0);

    signal nop          : STD_LOGIC;
    signal mov          : STD_LOGIC;
    signal add_op       : STD_LOGIC;
    signal sub_op       : STD_LOGIC;
    signal and_op       : STD_LOGIC;
    signal or_op        : STD_LOGIC;
    signal xor_op       : STD_LOGIC;
    signal ldi          : STD_LOGIC;
    signal store_op     : STD_LOGIC;
    signal load_op      : STD_LOGIC;
    signal jump_op      : STD_LOGIC;
    signal jz_op        : STD_LOGIC;

    signal read_addr1   : STD_LOGIC_VECTOR(1 downto 0);
    signal read_addr2   : STD_LOGIC_VECTOR(1 downto 0);
    signal immediate    : STD_LOGIC_VECTOR(7 downto 0);
    signal ir_value     : STD_LOGIC_VECTOR(7 downto 0);
    signal zero_flag    : STD_LOGIC;        

begin
    ir_debug <= ir_value;

    -- Decode fields from the instruction register
    opcode     <= ir_value(7 downto 4);
    operand    <= ir_value(3 downto 0);

    -- Current instruction format uses the lower two operand bits
    read_addr1 <= operand(1 downto 0);
    read_addr2 <= operand(1 downto 0);

    -- Zero-extend the 4-bit immediate to 8 bits
    immediate <= "0000" & operand;

    -- Instruction fetch
    -- Instruction fetch
FETCH_UNIT : entity work.cpu_fetch
    port map (
        clk               => clk,
        reset             => reset,
        pc_enable         => pc_enable,
        pc_load           => pc_load,
        pc_load_data      => immediate,
        ir_load           => ir_load,
        pc_debug          => pc_debug,
        instruction_debug => instruction_debug,
        ir_debug          => ir_value
    );
    -- Instruction decoder
    DECODER_UNIT : entity work.instruction_decoder
        port map (
            opcode => opcode,
            nop    => nop,
            mov    => mov,
            add    => add_op,
            sub    => sub_op,
            and_op => and_op,
            or_op  => or_op,
            xor_op => xor_op,
            ldi    => ldi,
            store  => store_op,
            load   => load_op,
            jump   => jump_op,
            jz     => jz_op
        );

    -- Control unit
    CONTROL_UNIT : entity work.control_unit
    port map (
        clk        => clk,
        reset      => reset,
        opcode     => opcode,
        zero_flag  => zero_flag,
        pc_enable  => pc_enable,
        ir_load    => ir_load,
        acc_load   => acc_load,
        reg_read   => reg_read,
        alu_enable => alu_enable,
        imm_select => imm_select,
        pc_load    => pc_load,
        mem_read   => mem_read,
        mem_write  => mem_write,
        alu_op     => alu_op
    );
    -- Register file + accumulator + ALU
    DATAPATH_UNIT : entity work.datapath_system
        port map (
            clk        => clk,
            reset      => reset,
            write_en   => write_en,
            write_addr => write_addr,
            write_data => write_data,
            read_addr1 => read_addr1,
            read_addr2 => read_addr2,
            acc_load   => acc_load,
            reg_read   => reg_read,
            imm_select => imm_select,
            alu_enable => alu_enable,
            alu_op     => alu_op,
            immediate  => immediate,
            read_data1 => reg1_debug,
            read_data2 => reg2_debug,
            acc_out    => acc_debug,
            alu_result => alu_debug,
            zero_flag => zero_flag
            
        );

end Structural;
