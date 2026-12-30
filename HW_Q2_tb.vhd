LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY Circuit_TB IS
END Circuit_TB;

ARCHITECTURE Testbench OF Circuit_TB IS

    -- Component Declaration
    COMPONENT Circuit
        PORT (
            A, B, C  : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
            SEL1, SEL2, CLK : IN  STD_LOGIC;
            RAP, RBP  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    -- Test Signals
    SIGNAL A_tb, B_tb, C_tb, RAP_tb, RBP_tb : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL SEL1_tb, SEL2_tb, CLK_tb : STD_LOGIC := '0';

BEGIN

    -- Instantiate the Circuit
    UUT: Circuit 
        PORT MAP (
            A   => A_tb,
            B   => B_tb,
            C   => C_tb,
            SEL1 => SEL1_tb,
            SEL2 => SEL2_tb,
            CLK  => CLK_tb,
            RAP  => RAP_tb,
            RBP  => RBP_tb
        );

    -- Clock Process (50 MHz = 20 ns period)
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
        -- Initial Values
        A_tb    <= "10100001";  -- 8-bit input A
        B_tb    <= "11001110";  -- 8-bit input B
        C_tb    <= "11110000";  -- 8-bit input C
        SEL1_tb <= '0';  -- Select B initially
        SEL2_tb <= '0';  -- Select REG A to load
        WAIT FOR 30 ns;

        -- Change MUX selection (A should be selected)
        SEL1_tb <= '1';
        WAIT FOR 30 ns;

        -- Enable REG B instead of REG A
        SEL2_tb <= '1';
        WAIT FOR 30 ns;

        -- Change inputs to verify REG B holds C correctly
        C_tb <= "00001111";
        WAIT FOR 30 ns;

        -- Test storing new values
        SEL1_tb <= '0';  -- Select B again
        WAIT FOR 30 ns;

        -- Final state
        WAIT FOR 50 ns;
        
        -- Stop simulation
        WAIT;
    END PROCESS;

END Testbench;
