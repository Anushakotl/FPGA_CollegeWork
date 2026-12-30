LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Circuit_TB IS
END Circuit_TB;

ARCHITECTURE Testbench OF Circuit_TB IS

    -- Component Declaration
    COMPONENT Circuit
        PORT (
            X, Y, Z  : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
            MS       : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
            DS       : IN  STD_LOGIC;
            CLK      : IN  STD_LOGIC;
            RA, RB   : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    -- Test Signals
    SIGNAL X_tb, Y_tb, Z_tb, RA_tb, RB_tb : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL MS_tb : STD_LOGIC_VECTOR(1 DOWNTO 0);
    SIGNAL DS_tb, CLK_tb : STD_LOGIC := '0';

BEGIN

    -- Instantiate the Circuit
    UUT: Circuit 
        PORT MAP (
            X   => X_tb,
            Y   => Y_tb,
            Z   => Z_tb,
            MS  => MS_tb,
            DS  => DS_tb,
            CLK => CLK_tb,
            RA  => RA_tb,
            RB  => RB_tb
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
        X_tb <= "10101010"; -- 8-bit input X
        Y_tb <= "11001100"; -- 8-bit input Y
        Z_tb <= "11110000"; -- 8-bit input Z
        MS_tb <= "00";  -- Select X
        DS_tb <= '0';  -- Enable RA
        WAIT FOR 40 ns;

        -- Change MUX selection to Y, Load into RA
        MS_tb <= "01";
        WAIT FOR 40 ns;

        -- Change Decoder selection to RB
        DS_tb <= '1';
        WAIT FOR 40 ns;

        -- Load Z into RB
        MS_tb <= "10";
        WAIT FOR 40 ns;

        -- Load constant 0 into RB
        MS_tb <= "11";
        WAIT FOR 40 ns;

        -- Final verification step
        WAIT FOR 50 ns;
        
        -- Stop simulation
        WAIT;
    END PROCESS;

END Testbench;
