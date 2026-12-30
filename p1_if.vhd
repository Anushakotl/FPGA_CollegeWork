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

-- 1(b) If-Else Statement Implementation
architecture If_else of prob1 is
begin
    process (A, B, C)
    begin
        if (A = '1' and B = '0') then
            D <= '1';
        elsif (B = '1' and C = '1') then
            D <= '1';
        else
            D <= '0';
        end if;
    end process;
end If_else;



