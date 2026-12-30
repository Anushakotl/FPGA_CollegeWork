LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY eight_bit_comparator IS
    PORT(
        clk     : IN  STD_LOGIC;                         -- Clock signal
        A, B    : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);     -- 8-bit inputs
        A_EQ_B  : OUT STD_LOGIC;                        -- Output (1 if A = B, else 0)
        A_GT_B  : OUT STD_LOGIC;                        -- Output (1 if A > B, else 0)
        A_LT_B  : OUT STD_LOGIC                         -- Output (1 if A < B, else 0)
    );
END eight_bit_comparator;

ARCHITECTURE Behavioral OF eight_bit_comparator IS
BEGIN
    PROCESS(clk)
    BEGIN
        -- Rising edge of the clock
        IF (clk'event AND clk = '1') THEN
            IF (A = B) THEN
                A_EQ_B <= '1';
                A_GT_B <= '0';
                A_LT_B <= '0';
            ELSIF (A > B) THEN
                A_EQ_B <= '0';
                A_GT_B <= '1';
                A_LT_B <= '0';
            ELSE
                A_EQ_B <= '0';
                A_GT_B <= '0';
                A_LT_B <= '1';
            END IF;
        END IF;
    END PROCESS;
END Behavioral;
