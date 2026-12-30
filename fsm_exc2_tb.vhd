library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fsm_exc2_tb is
end fsm_exc2_tb;

architecture behavior of fsm_exc2_tb is
    signal clk, reset, X, Z2 : STD_LOGIC := '0';
    signal Y1, Y0 : STD_LOGIC;

    component fsm_exc2
        Port ( clk   : in STD_LOGIC;
               reset : in STD_LOGIC;
               X     : in STD_LOGIC;
               Z2    : out STD_LOGIC;
               Y1, Y0: out STD_LOGIC);
    end component;

begin
    -- Instantiate the FSM
    UUT: fsm_exc2 port map (clk, reset, X, Z2, Y1, Y0);

    -- Clock Process (50 MHz -> 10ns period, 5ns high, 5ns low)
    process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    -- Stimulus Process
    process
    begin
        -- Initialize signals
        reset <= '1';
        X <= '0';  -- Ensure X starts at a known value
        wait for 15 ns;  -- Keep reset active for at least one clock cycle
        reset <= '0';  -- Release reset
        
        -- Test sequence based on FSM transitions
        wait for 10 ns;  -- Allow FSM to stabilize
        
        -- Moving through states:
        X <= '0'; wait for 20 ns;  -- Transition from S00 to S10
        X <= '1'; wait for 20 ns;  -- Transition from S10 to S01
        X <= '0'; wait for 20 ns;  -- Transition from S01 to S10
        X <= '0'; wait for 20 ns;  -- Transition from S10 to S11
        X <= '1'; wait for 20 ns;  -- Transition from S11 to S01
        X <= '1'; wait for 20 ns;  -- Stay in S01
        X <= '0'; wait for 20 ns;  -- Transition from S01 to S10
        X <= '1'; wait for 20 ns;  -- Transition from S10 to S01
        X <= '0'; wait for 20 ns;  -- Transition from S01 to S10
        X <= '0'; wait for 20 ns;  -- Transition from S10 to S11
        X <= '1'; wait for 20 ns;  -- Transition from S11 to S01
        X <= '0'; wait for 20 ns;  -- Transition from S01 to S10

        wait;
    end process;
end behavior;