library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity fsm_exc1_tb is
end entity;

architecture testbench of fsm_exc1_tb is
    -- Component declaration of FSM
    component fsm_exc1
        port (
            clk, reset : in std_logic;
            X1, X2 : in std_logic;
            Y1, Y0 : out std_logic;
            Z : out std_logic
        );
    end component;

    -- Signals for testbench
    signal clk, reset : std_logic := '0';
    signal X1, X2 : std_logic := '0';
    signal Y1, Y0, Z : std_logic;

    -- Clock period definition
    constant clk_period : time := 10 ns;
begin
    -- Instantiate FSM
    uut: fsm_exc1 port map (
        clk => clk,
        reset => reset,
        X1 => X1,
        X2 => X2,
        Y1 => Y1,
        Y0 => Y0,
        Z => Z
    );

    -- Clock process
    clk_process: process
    begin
        while now < 200 ns loop  -- Run for 200 ns
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
        wait;
    end process;

    -- Stimulus process
    stim_proc: process
    begin
        -- Reset FSM
        reset <= '1';
        wait for 20 ns;
        reset <= '0';
        wait for 10 ns;

        -- Test transitions according to FSM diagram

        -- State A (10), X2=0 → Stay in A
        X1 <= '0'; X2 <= '0'; wait for 20 ns;
        
        -- X2 = 1 → Move to C (01)
        X1 <= '0'; X2 <= '1'; wait for 20 ns;

        -- State C (01), X1 = 0 → Move to B (11)
        X1 <= '0'; X2 <= '0'; wait for 20 ns;

        -- State B (11), X2 = 0 → Move to C (01)
        X1 <= '0'; X2 <= '0'; wait for 20 ns;

        -- State C (01), X1 = 1 → Move to A (10)
        X1 <= '1'; X2 <= '0'; wait for 20 ns;

        -- End simulation
        wait;
    end process;

end architecture testbench;