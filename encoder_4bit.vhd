LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY four_bit_encoder IS
    PORT(
        clk    : IN  STD_LOGIC;                      -- Clock signal
        reset  : IN  STD_LOGIC;                      -- Reset signal
        input  : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);   -- 4-bit input
        output : OUT STD_LOGIC_VECTOR(1 DOWNTO 0)    -- 2-bit encoded output
    );
END four_bit_encoder;

ARCHITECTURE Behavioral OF four_bit_encoder IS
BEGIN
    PROCESS(clk)
    BEGIN
        IF (clk'event AND clk = '1') THEN  -- Trigger on rising edge of clock
            IF (reset = '1') THEN
                output <= "00";  -- Reset condition
            ELSE
                CASE input IS
                    WHEN "0001" => output <= "00";  -- Encoding 0001 → 00
                    WHEN "0010" => output <= "01";  -- Encoding 0010 → 01
                    WHEN "0100" => output <= "10";  -- Encoding 0100 → 10
                    WHEN "1000" => output <= "11";  -- Encoding 1000 → 11
                    WHEN OTHERS => output <= "00";  -- Default case
                END CASE;
            END IF;
        END IF;
    END PROCESS;
END Behavioral;
