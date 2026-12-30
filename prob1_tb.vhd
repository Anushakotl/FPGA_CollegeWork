library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_prob1 is
end tb_prob1;

architecture tb of tb_prob1 is
    signal A, B, C, D: std_logic;

    component prob1
        port (
            A, B, C : in std_logic;
            D       : out std_logic
        );
    end component;

begin
    uut: prob1 port map(
        A => A,
        B => B,
        C => C,
        D => D
    );

    process
    begin
        for i in 0 to 7 loop
            (A, B, C) <= std_logic_vector(to_unsigned(i, 3));
            wait for 10 ns;
        end loop;

        wait;
    end process;
end tb;
