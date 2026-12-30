LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY syn_low_d_ff_ce IS
    PORT(
        clk           : IN  STD_LOGIC;  -- Clock signal
        reset_n       : IN  STD_LOGIC;  -- Active Low Reset signal
        clock_enable  : IN  STD_LOGIC;  -- Clock Enable
        d             : IN  STD_LOGIC;  -- Data input
        q             : OUT STD_LOGIC   -- Output
    );
END syn_low_d_ff_ce;

ARCHITECTURE Behavioral OF syn_low_d_ff_ce IS
BEGIN
    PROCESS(clk)
    BEGIN
        IF (clk'event AND clk = '0') THEN  -- Falling edge trigger
            IF (reset_n = '0') THEN        -- Active Low Reset
                q <= '0';                  -- Reset output to 0
            ELSIF (clock_enable = '1') THEN
                q <= d;                     -- Update output only if clock enable is high
            END IF;
        END IF;
    END PROCESS;
END Behavioral;
