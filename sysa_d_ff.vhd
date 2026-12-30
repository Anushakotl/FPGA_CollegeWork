LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY d_flip_flop_ce IS
    PORT(
        clk           : IN  STD_LOGIC;  -- Clock signal
        reset         : IN  STD_LOGIC;  -- Reset signal
        clock_enable  : IN  STD_LOGIC;  -- Clock Enable
        d             : IN  STD_LOGIC;  -- Data input
        q             : OUT STD_LOGIC   -- Output
    );
END d_flip_flop_ce;

ARCHITECTURE Behavioral OF d_flip_flop_ce IS
BEGIN
    PROCESS(clk)
    BEGIN
        IF (clk'event AND clk = '0') THEN  -- Falling edge trigger
            IF (reset = '1') THEN
                q <= '0';  -- Reset output to 0
            ELSIF (clock_enable = '1') THEN
                q <= d;  -- Update output only if clock enable is high
            END IF;
        END IF;
    END PROCESS;
END Behavioral;
