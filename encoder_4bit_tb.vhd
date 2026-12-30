LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_TEXTIO.ALL;

ENTITY encoder_4bit_tb IS
END encoder_4bit_tb;

ARCHITECTURE test OF encoder_4bit_tb IS
    -- Component Declaration
    COMPONENT encoder_4bit
        PORT(
            clk    : IN  STD_LOGIC;                      -- Clock signal
            reset  : IN  STD_LOGIC;                      -- Reset signal
            input  : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);   -- 4-bit input
            output : OUT STD_LOGIC_VECTOR(1 DOWNTO 0)    -- 2-bit encoded output
        );
    END COMPONENT;

    -- Signals for simulation
    SIGNAL clk_tb     : STD_LOGIC := '0';
    SIGNAL reset_tb   : STD_LOGIC := '0';
    SIGNAL input_tb   : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL output_tb  : STD_LOGIC_VECTOR(1 DOWNTO 0);

    -- Clock period definition
    CONSTANT clk_period : TIME := 10 ns;

BEGIN
    -- Instantiate the Encoder
    UUT: encoder_4bit PORT MAP (
        clk    => clk_tb,
        reset  => reset_tb,
        input  => input_tb,
        output => output_tb
    );

    -- Clock Process
    CLK_PROCESS: PROCESS
    BEGIN
        WHILE TRUE LOOP
            clk_tb <= '0';
            WAIT FOR clk_period / 2;
            clk_tb <= '1';
            WAIT FOR clk_period / 2;
        END LOOP;
    END PROCESS;

    -- Stimulus Process
    STIMULUS: PROCESS
    BEGIN
        -- Apply Reset
        reset_tb <= '1';
        WAIT FOR clk_period;
        reset_tb <= '0';
        WAIT FOR clk_period;

        -- Test Case 1: input = 0001 (Expect output = 00)
        input_tb <= "0001";
        WAIT FOR clk_period;

        -- Test Case 2: input = 0010 (Expect output = 01)
        input_tb <= "0010";
        WAIT FOR clk_period;

        -- Test Case 3: input = 0100 (Expect output = 10)
        input_tb <= "0100";
        WAIT FOR clk_period;

        -- Test Case 4: input = 1000 (Expect output = 11)
        input_tb <= "1000";
        WAIT FOR clk_period;

        -- Test Case 5: input = 0000 (Expect output = 00, Default case)
        input_tb <= "0000";
        WAIT FOR clk_period;

        -- Stop Simulation
        WAIT;
    END PROCESS;
END test;
