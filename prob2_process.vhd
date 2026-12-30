library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux8_1bit is
    Port (
        D   : in  STD_LOGIC_VECTOR(7 downto 0);
        sel : in  STD_LOGIC_VECTOR(2 downto 0);
        Y   : out STD_LOGIC
    );
end mux8_1bit;

-- 1. Process-Based Implementation 
architecture Process_Imp of prob2_design is
begin
    process (D, sel)
    begin
        Y <= '0'; -- Default value
        if sel = "000" then
            Y <= D(0);
        elsif sel = "001" then
            Y <= D(1);
        elsif sel = "010" then
            Y <= D(2);
        elsif sel = "011" then
            Y <= D(3);
        elsif sel = "100" then
            Y <= D(4);
        elsif sel = "101" then
            Y <= D(5);
        elsif sel = "110" then
            Y <= D(6);
        elsif sel = "111" then
            Y <= D(7);
        end if;
    end process;
end Process_Imp;

