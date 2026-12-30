LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY four_bit_decoder IS
    PORT(
        clk    : IN  STD_LOGIC;                     -- Clock signal
        reset  : IN  STD_LOGIC;                     -- Reset signal
        input  : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);  -- 2-bit input
        output : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)   -- 4-bit decoded output
    );
END four_bit_decoder;

ARCHITECTURE Behavioral OF four_bit_decoder IS
BEGIN
    PROCESS(clk)
    BEGIN
        IF (clk'event AND clk = '1') THEN  -- Trigger on rising edge of clock
            IF (reset = '1') THEN
                output <= "0000";  -- Reset condition
            ELSE
                CASE input IS
                    WHEN "00" => output <= "0001";  -- Decoding 00 → 0001
                    WHEN "01" => output <= "0010";  -- Decoding 01 → 0010
                    WHEN "10" => output <= "0100";  -- Decoding 10 → 0100
                    WHEN "11" => output <= "1000";  -- Decoding 11 → 1000
                    WHEN OTHERS => output <= "0000";  -- Default case
                END CASE;
            END IF;
        END IF;
    END PROCESS;
END Behavioral;
