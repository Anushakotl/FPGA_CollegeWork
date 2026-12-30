LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_TEXTIO.ALL;

ENTITY syn_low_d_ff_tb IS
END syn_low_d_ff_tb;

ARCHITECTURE test OF syn_low_d_ff_tb IS
    -- Component Declaration
    COMPONENT syn_low_d_ff
        PORT(
            clk     : IN  STD_LOGIC;  -- Clock signal
            reset_n : IN  STD_LOGIC;  -- Active Low Reset signal
            d       : IN  STD_LOGIC;  -- Data input
            q       : OUT STD_LOGIC   -- Output
        );
    END COMPONENT;

    -- Signals for simulation
    SIGNAL clk_tb    : STD_LOGIC := '0';
    SIGNAL reset_n_tb: STD_LOGIC := '1';  -- Active Low Reset
    SIGNAL d_tb      : STD_LOGIC := '0';
    SIGNAL q_tb      : STD_LOGIC;

    -- Clock period definition
    CONSTANT clk_period : TIME := 10 ns;

BEGIN
    -- Instantiate the D Flip-Flop with Active Low Reset
    UUT: syn_low_d_ff PORT MAP (
        clk     => clk_tb,
        reset_n => reset_n_tb,
        d       => d_tb,
        q       => q_tb
    );

    -- Clock Process (Generating Falling Edges)
    CLK_PROCESS: PROCESS
    BEGIN
        WHILE TRUE LOOP
            clk_tb <= '1';
            WAIT FOR clk_period / 2;
            clk_tb <= '0';  -- Falling edge occurs here
            WAIT FOR clk_period / 2;
        END LOOP;
    END PROCESS;

    -- Stimulus Process
    STIMULUS: PROCESS
    BEGIN
        -- Apply Reset (Expect q = 0)
        reset_n_tb <= '0';  -- Active low reset
        WAIT FOR clk_period;
        reset_n_tb <= '1';  -- Disable reset
        WAIT FOR clk_period;

        -- Test Case 1: d = 0 (Expect q = 0 after falling edge)
        d_tb <= '0';
        WAIT FOR clk_period;

        -- Test Case 2: d = 1 (Expect q = 1 after falling edge)
        d_tb <= '1';
        WAIT FOR clk_period;

        -- Test Case 3: d = 0 (Expect q = 0 after falling edge)
        d_tb <= '0';
        WAIT FOR clk_period;

        -- Test Case 4: Apply Reset Again (Expect q = 0)
        reset_n_tb <= '0';
        WAIT FOR clk_period;
        reset_n_tb <= '1';  -- Release reset
        WAIT FOR clk_period;

        -- Test Case 5: d = 1 (Expect q = 1 after falling edge)
        d_tb <= '1';
        WAIT FOR clk_period;

        -- Stop Simulation
        WAIT;
    END PROCESS;
END test;
