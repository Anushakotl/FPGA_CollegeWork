library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use std.textio.ALL;

entity top_module_tb is
end top_module_tb;

architecture Behavioral of top_module_tb is

    signal clk   : STD_LOGIC := '0';
    signal btn   : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal sw    : STD_LOGIC_VECTOR(3 downto 0) := "1100"; -- Set to 'C' initially
    signal led   : STD_LOGIC_VECTOR(3 downto 0);

    constant CLK_PERIOD : time := 8 ns; -- 125 MHz clock
    
    component top_module
        Port (
            clk  : in  STD_LOGIC;
            btn  : in  STD_LOGIC_VECTOR(3 downto 0);
            sw   : in  STD_LOGIC_VECTOR(3 downto 0);
            led  : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

begin
    -- Instantiate the top module
    uut: top_module port map ( clk => clk, btn => btn, sw => sw, led => led );

    -- Clock generation process
    process
    begin
        while now < 10 sec loop
            clk <= '0'; wait for CLK_PERIOD / 2;
            clk <= '1'; wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    process
    begin
        -- **Test 1: Reset**
        btn(0) <= '1'; -- Reset Active
        wait for 25 ms;
        btn(0) <= '0'; -- Release Reset
        wait for 50 ms;

        -- **Test 2: Load Value C (1100)**
        sw <= "1100";  
        btn(3) <= '1'; -- Load Active
        wait for 25 ms;
        btn(3) <= '0'; -- Load Released
        wait for 50 ms;

        -- **Test 3: Enable Counting UP**
        btn(1) <= '1'; -- Enable Counter
        btn(2) <= '1'; -- Up Count
        wait for 500 ms; -- Observe counting up

        -- **Test 4: Change to Counting DOWN**
        btn(2) <= '0'; -- Down Count
        wait for 500 ms; -- Observe counting down

        -- **Test 5: Hold Counter Value**
        btn(1) <= '0'; -- Disable counting
        wait for 50 ms;

        -- **Test 6: Load Different Value D (1101)**
        sw <= "1101";  
        btn(3) <= '1'; -- Load Active
        wait for 25 ms;
        btn(3) <= '0'; -- Load Released
        wait for 50 ms;

        -- **Test 7: Enable Counting UP again**
        btn(1) <= '1'; -- Enable Counter
        btn(2) <= '1'; -- Up Count
        wait for 500 ms;

        -- **Test 8: Change to Counting DOWN**
        btn(1) <= '1'; -- Enable Counter
        btn(2) <= '0'; -- Down Count
        wait for 500 ms;

        -- **Test 9: Stop Counting**
        btn(1) <= '0';
        wait for 50 ms;


        wait;
    end process;

end Behavioral;