library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity debounce_tb is
end debounce_tb;

architecture Behavioral of debounce_tb is
    signal clk   : STD_LOGIC := '0';
    signal btn   : STD_LOGIC := '0';
    signal dbnc  : STD_LOGIC;

    constant CLK_PERIOD : time := 8 ns; 

    component debounce
        Port (
            clk   : in  STD_LOGIC;
            btn   : in  STD_LOGIC;
            dbnc  : out STD_LOGIC
        );
    end component;

begin
    uut: debounce port map (clk  => clk, btn  => btn, dbnc => dbnc);

    process
    begin
        while now < 2.5 sec loop
            clk <= '0';            wait for CLK_PERIOD / 2;
            clk <= '1';            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    process
    begin
        wait for 10 ms;
        btn <= '1';        wait for 1 ms;
        btn <= '0';        wait for 2 ms;
        btn <= '1';        wait for 1 ms;
        btn <= '0';        wait for 5 ms;
        btn <= '1';        wait for 40 ms; -- Stable press
        btn <= '0';        wait for 170 ms; -- Stable release
        btn <= '1';        wait for 20 ms; -- Stable press
        btn <= '0'; -- Stable release
        wait;
    end process;

end Behavioral;