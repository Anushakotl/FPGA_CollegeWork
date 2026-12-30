library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fsm_exc3_tb is
end fsm_exc3_tb;

architecture behavior of fsm_exc3_tb is
    signal clk, reset, X1, X2, Z : STD_LOGIC := '0';
    signal Y2, Y1, Y0 : STD_LOGIC;

    component fsm_exc3
        Port ( clk   : in STD_LOGIC;
               reset : in STD_LOGIC;
               X1    : in STD_LOGIC;
               X2    : in STD_LOGIC;
               Z     : out STD_LOGIC;
               Y2, Y1, Y0: out STD_LOGIC);
    end component;
    
begin
    -- Instantiate the FSM module
    UUT: fsm_exc3 port map (clk, reset, X1, X2, Z, Y2, Y1, Y0);
    
    -- Clock process: 10 ns period (100 MHz)
    process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;
    
    -- Stimulus process
    process
    begin
        -- Reset the FSM for one clock cycle
        reset <= '1';
        wait for 20 ns;  -- Hold reset active for two clock cycles
        reset <= '0';

        -- Test different state transitions
        wait for 10 ns;   -- Wait for a rising edge
        
        -- Input sequence to test transitions
        X1 <= '0'; X2 <= '0'; wait for 20 ns;
        X1 <= '1'; X2 <= '0'; wait for 20 ns;
        X1 <= '0'; X2 <= '1'; wait for 20 ns;
        X1 <= '1'; X2 <= '1'; wait for 20 ns;
        X1 <= '0'; X2 <= '0'; wait for 20 ns;
        
        -- Stop simulation
        wait;
    end process;
    
end behavior;