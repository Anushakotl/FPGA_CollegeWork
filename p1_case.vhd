library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Truth Table:
-- A B C | D
-- ------------
-- 0 0 0 | 0
-- 0 0 1 | 0
-- 0 1 0 | 0
-- 0 1 1 | 1
-- 1 0 0 | 1
-- 1 0 1 | 1
-- 1 1 0 | 0
-- 1 1 1 | 1

entity prob1 is
    Port (
        A, B, C : in STD_LOGIC;
        D       : out STD_LOGIC
    );
end prob1;

-- 1(a) Case Statement Implementation
architecture Case_Imp of prob1 is
begin
    process (A, B, C)
    begin
        case std_logic_vector'(A & B & C) is
            when "000" => D <= '0';
            when "001" => D <= '0';
            when "010" => D <= '0';
            when "011" => D <= '1';
            when "100" => D <= '1';
            when "101" => D <= '1';
            when "110" => D <= '0';
            when "111" => D <= '1';
            when others => D <= '0';
        end case;
    end process;
end Case_Imp;

