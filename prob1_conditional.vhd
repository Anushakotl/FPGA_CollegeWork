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


-- 1(d) Conditional Signal Assignment
architecture Conditional_ds of prob1 is
begin
    D <= '1' when (A = '1' and B = '0') or (B = '1' and C = '1') else '0';
end Conditional_ds;

