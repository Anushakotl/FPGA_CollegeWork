library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity clk_div is
    generic (
        F_IN : integer := 125000000; -- 125 MHz
        F_OUT : integer := 2         -- 2 Hz
    );
    port (
        clk : in STD_LOGIC;
        div : out STD_LOGIC
    );
end clk_div;

architecture Behavioral of clk_div is
    constant DIV_FACTOR : integer := F_IN / (2 * F_OUT);
    signal counter : integer := 0;
    signal div_pulse : STD_LOGIC := '0';
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if counter = DIV_FACTOR - 1 then
                counter <= 0;
                div_pulse <= '1'; -- Pulse high for one cycle
            else
                counter <= counter + 1;
                div_pulse <= '0'; -- Stay low for other cycles
            end if;
        end if;
    end process;

    div <= div_pulse;
end Behavioral;