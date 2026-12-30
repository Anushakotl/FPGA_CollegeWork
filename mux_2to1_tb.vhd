LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_TEXTIO.ALL;

ENTITY mux_2to1_tb IS
END mux_2to1_tb;

ARCHITECTURE test OF mux_2to1_tb IS
    -- Component Declaration
    COMPONENT mux_2to1
        PORT(
            A, B  : IN  STD_LOGIC;
            S     : IN  STD_LOGIC;
            Y     : OUT STD_LOGIC
        );
    END COMPONENT;

    -- Signals for simulation
    SIGNAL A_tb, B_tb, S_tb, Y_tb : STD_LOGIC;

BEGIN
    -- Instantiate the MUX under test
    UUT: mux_2to1 PORT MAP (
        A => A_tb,
        B => B_tb,
        S => S_tb,
        Y => Y_tb
    );

    -- Stimulus Process
    STIMULUS: PROCESS
    BEGIN
        -- Test Case 1: S = 0, A = 0, B = 1
        A_tb <= '0'; B_tb <= '1'; S_tb <= '0';
        WAIT FOR 10 ns;
        
        -- Test Case 2: S = 1, A = 0, B = 1
        S_tb <= '1';
        WAIT FOR 10 ns;

        -- Test Case 3: S = 0, A = 1, B = 0
        A_tb <= '1'; B_tb <= '0'; S_tb <= '0';
        WAIT FOR 10 ns;

        -- Test Case 4: S = 1, A = 1, B = 0
        S_tb <= '1';
        WAIT FOR 10 ns;

        -- End simulation
        WAIT;
    END PROCESS;
END test;
