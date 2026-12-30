library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity clk_div_tb is
end clk_div_tb;

architecture Behavioral of clk_div_tb is
    signal clk : STD_LOGIC := '0';
    signal div : STD_LOGIC;
    constant CLK_PERIOD : time := 8 ns;
begin
    uut: entity work.clk_div
        port map (
            clk => clk,
            div => div
        );

    process
    begin
        while now < 2.5 sec loop
            clk <= '0'; wait for CLK_PERIOD / 2;
            clk <= '1'; wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;
end Behavioral;