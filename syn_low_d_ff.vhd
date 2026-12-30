LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY syn_low_d_ff IS
    PORT(
        clk     : IN  STD_LOGIC;  -- Clock signal
        reset_n : IN  STD_LOGIC;  -- Active Low Reset signal
        d       : IN  STD_LOGIC;  -- Data input
        q       : OUT STD_LOGIC   -- Output
    );
END syn_low_d_ff;

ARCHITECTURE Behavioral OF syn_low_d_ff IS
BEGIN
    PROCESS(clk)
    BEGIN
        IF (clk'event AND clk = '0') THEN  -- Falling edge trigger
            IF (reset_n = '0') THEN        -- Active Low Reset
                q <= '0';                  -- Reset output to 0
            ELSE
                q <= d;                     -- Latch input to output
            END IF;
        END IF;
    END PROCESS;
END Behavioral;
