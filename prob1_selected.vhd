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

-- 1(e) Selected Signal Assignment
architecture Selected_ds of prob1 is
    signal ABC : STD_LOGIC_VECTOR(2 downto 0);
begin 
    ABC <= A & B & C;     
    with ABC select
        D <= '0' when "000",
             '0' when "001",
             '0' when "010",
             '1' when "011",
             '1' when "100",
             '1' when "101",
             '0' when "110",
             '1' when "111",
             '0' when others;
end Selected_ds;
