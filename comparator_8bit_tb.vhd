LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_TEXTIO.ALL;

ENTITY eight_bit_comparator_tb IS
END eight_bit_comparator_tb;

ARCHITECTURE test OF eight_bit_comparator_tb IS
    -- Component Declaration
    COMPONENT eight_bit_comparator
        PORT(
            clk     : IN  STD_LOGIC;
            A, B    : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
            A_EQ_B  : OUT STD_LOGIC;
            A_GT_B  : OUT STD_LOGIC;
            A_LT_B  : OUT STD_LOGIC
        );
    END COMPONENT;

    -- Signals for simulation
    SIGNAL clk_tb      : STD_LOGIC := '0';
    SIGNAL A_tb, B_tb  : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL A_EQ_B_tb   : STD_LOGIC;
    SIGNAL A_GT_B_tb   : STD_LOGIC;
    SIGNAL A_LT_B_tb   : STD_LOGIC;

    -- Clock period definition
    CONSTANT clk_period : TIME := 10 ns;

BEGIN
    -- Instantiate the Comparator
    UUT: eight_bit_comparator PORT MAP (
        clk    => clk_tb,
        A      => A_tb,
        B      => B_tb,
        A_EQ_B => A_EQ_B_tb,
        A_GT_B => A_GT_B_tb,
        A_LT_B => A_LT_B_tb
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
        -- Test Case 1: A = 5, B = 5 (Expect A_EQ_B = 1)
        A_tb <= "00000101"; B_tb <= "00000101";
        WAIT FOR clk_period;

        -- Test Case 2: A = 10, B = 5 (Expect A_GT_B = 1)
        A_tb <= "00001010"; B_tb <= "00000101";
        WAIT FOR clk_period;

        -- Test Case 3: A = 3, B = 7 (Expect A_LT_B = 1)
        A_tb <= "00000011"; B_tb <= "00000111";
        WAIT FOR clk_period;

        -- Test Case 4: A = 255, B = 0 (Expect A_GT_B = 1)
        A_tb <= "11111111"; B_tb <= "00000000";
        WAIT FOR clk_period;

        -- Test Case 5: A = 0, B = 255 (Expect A_LT_B = 1)
        A_tb <= "00000000"; B_tb <= "11111111";
        WAIT FOR clk_period;

        -- Stop Simulation
        WAIT;
    END PROCESS;
END test;
