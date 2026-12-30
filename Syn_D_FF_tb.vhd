LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_TEXTIO.ALL;

ENTITY Syn_D_FF_tb IS
END Syn_D_FF_tb;

ARCHITECTURE test OF Syn_D_FF_tb IS
    -- Component Declaration
    COMPONENT Syn_D_FF
        PORT(
            clk    : IN  STD_LOGIC;  -- Clock signal
            reset  : IN  STD_LOGIC;  -- Reset signal
            d      : IN  STD_LOGIC;  -- Data input
            q      : OUT STD_LOGIC   -- Output
        );
    END COMPONENT;

    -- Signals for simulation
    SIGNAL clk_tb   : STD_LOGIC := '0';
    SIGNAL reset_tb : STD_LOGIC := '0';
    SIGNAL d_tb     : STD_LOGIC := '0';
    SIGNAL q_tb     : STD_LOGIC;

    -- Clock period definition
    CONSTANT clk_period : TIME := 10 ns;

BEGIN
    -- Instantiate the D Flip-Flop
    UUT: Syn_D_FF PORT MAP (
        clk    => clk_tb,
        reset  => reset_tb,
        d      => d_tb,
        q      => q_tb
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
        -- Apply Reset
        reset_tb <= '1';
        WAIT FOR clk_period;
        reset_tb <= '0';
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

        -- Test Case 4: d = 1 (Expect q = 1 after falling edge)
        d_tb <= '1';
        WAIT FOR clk_period;

        -- Stop Simulation
        WAIT;
    END PROCESS;
END test;
