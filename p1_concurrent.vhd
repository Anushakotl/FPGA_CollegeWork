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



-- 1(c) Concurrent Signal Assignment
architecture Concurrent_ds of prob1 is
begin
    D <= (A and (not B)) or (B and C);
end Concurrent_ds;

