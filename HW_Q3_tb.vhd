LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Circuit_TB IS
END Circuit_TB;

ARCHITECTURE Testbench OF Circuit_TB IS

    -- Component Declaration
    COMPONENT Circuit
        PORT (
            D     : IN  STD_LOGIC;
            CE    : IN  STD_LOGIC;
            CLK   : IN  STD_LOGIC;
            RESET : IN  STD_LOGIC;
            Q     : OUT STD_LOGIC
        );
    END COMPONENT;

    -- Test Signals
    SIGNAL D_tb, CE_tb, CLK_tb, RESET_tb, Q_tb : STD_LOGIC := '0';

BEGIN

    -- Instantiate the Circuit
    UUT: Circuit
        PORT MAP (
            D     => D_tb,
            CE    => CE_tb,
            CLK   => CLK_tb,
            RESET => RESET_tb,
            Q     => Q_tb
        );

    -- Clock Process: 50 MHz (20 ns period)
    CLK_PROCESS: PROCESS
    BEGIN
        WHILE TRUE LOOP
            CLK_tb <= '0';
            WAIT FOR 10 ns;
            CLK_tb <= '1';
            WAIT FOR 10 ns;
        END LOOP;
    END PROCESS;

    -- Stimulus Process
    STIMULUS: PROCESS
    BEGIN
        -- Initial Condition: Reset Active
        RESET_tb <= '1';
        D_tb     <= '0';
        CE_tb    <= '0';
        WAIT FOR 40 ns;

        -- Release Reset, CE = 1, D = 1
        RESET_tb <= '0';
        D_tb     <= '1';
        CE_tb    <= '1';
        WAIT FOR 40 ns;

        -- Change Data (D = 0), CE = 1 (should update Q)
        D_tb     <= '0';
        WAIT FOR 40 ns;

        -- Disable Clock Enable (CE = 0), Q should hold
        CE_tb    <= '0';
        D_tb     <= '1';  -- D changes, but Q should not update
        WAIT FOR 40 ns;

        -- Enable CE again, Q should now update
        CE_tb    <= '1';
        WAIT FOR 40 ns;

        -- Activate Reset, Q should be 0
        RESET_tb <= '1';
        WAIT FOR 40 ns;

        -- Release Reset, Check if Q updates correctly
        RESET_tb <= '0';
        D_tb     <= '1';
        CE_tb    <= '1';
        WAIT FOR 40 ns;

        -- End Simulation
        WAIT;
    END PROCESS;

END Testbench;
