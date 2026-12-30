library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux8_1bit is
    Port (
        D   : in  STD_LOGIC_VECTOR(7 downto 0);
        sel : in  STD_LOGIC_VECTOR(2 downto 0);
        Y   : out STD_LOGIC
    );
end mux8_1bit;

-- 3. Case-Based Implementation 
architecture Case_Imp of prob2_design is
begin
    process (D, sel)
    begin
        case sel is
            when "000" => Y <= D(0);
            when "001" => Y <= D(1);
            when "010" => Y <= D(2);
            when "011" => Y <= D(3);
            when "100" => Y <= D(4);
            when "101" => Y <= D(5);
            when "110" => Y <= D(6);
            when "111" => Y <= D(7);
            when others => Y <= '0';
        end case;
    end process;
end Case_Imp;
