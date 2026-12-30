LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_TEXTIO.ALL;

ENTITY decoder_4bit_tb IS
END decoder_4bit_tb;

ARCHITECTURE test OF decoder_4bit_tb IS
    -- Component Declaration
    COMPONENT decoder_4bit
        PORT(
            clk    : IN  STD_LOGIC;                     -- Clock signal
            reset  : IN  STD_LOGIC;                     -- Reset signal
            input  : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);  -- 2-bit input
            output : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)   -- 4-bit decoded output
        );
    END COMPONENT;

    -- Signals for simulation
    SIGNAL clk_tb     : STD_LOGIC := '0';
    SIGNAL reset_tb   : STD_LOGIC := '0';
    SIGNAL input_tb   : STD_LOGIC_VECTOR(1 DOWNTO 0);
    SIGNAL output_tb  : STD_LOGIC_VECTOR(3 DOWNTO 0);

    -- Clock period definition
    CONSTANT clk_period : TIME := 10 ns;

BEGIN
    -- Instantiate the Decoder
    UUT: decoder_4bit PORT MAP (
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

        -- Test Case 1: input = 00 (Expect output = 0001)
        input_tb <= "00";
        WAIT FOR clk_period;

        -- Test Case 2: input = 01 (Expect output = 0010)
        input_tb <= "01";
        WAIT FOR clk_period;

        -- Test Case 3: input = 10 (Expect output = 0100)
        input_tb <= "10";
        WAIT FOR clk_period;

        -- Test Case 4: input = 11 (Expect output = 1000)
        input_tb <= "11";
        WAIT FOR clk_period;

        -- Test Case 5: Default case (Expect output = 0000)
        input_tb <= "XX";  -- Undefined input case
        WAIT FOR clk_period;

        -- Stop Simulation
        WAIT;
    END PROCESS;
END test;
