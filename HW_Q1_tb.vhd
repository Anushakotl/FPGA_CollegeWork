library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity D_Latch_Testbench is
end D_Latch_Testbench;

architecture test of D_Latch_Testbench is
    component D_Latch_Struct
        port (
            D, EN : in STD_LOGIC;
            Q, Q_bar : out STD_LOGIC
        );
    end component;

    signal D_tb, EN_tb : STD_LOGIC := '0';
    signal Q_tb, Q_bar_tb : STD_LOGIC;

begin
    uut: D_Latch_Struct port map (
        D => D_tb, EN => EN_tb, Q => Q_tb, Q_bar => Q_bar_tb
    );

    process
    begin
        D_tb <= '0'; EN_tb <= '0';        wait for 10 ns;
        D_tb <= '1'; EN_tb <= '1';        wait for 10 ns;
        EN_tb <= '0';                     wait for 10 ns;
        D_tb <= '0';                      wait for 10 ns;
        EN_tb <= '1';                     wait for 10 ns;
        EN_tb <= '0';                     wait for 10 ns;
        EN_tb <= '1'; D_tb <= '1';        wait for 5 ns;
        D_tb <= '0';                      wait for 5 ns;
        D_tb <= '1';                      wait for 5 ns;
        D_tb <= '0';                      wait for 5 ns;
        EN_tb <= '0';                     wait for 10 ns;
        wait;
    end process;

end test;