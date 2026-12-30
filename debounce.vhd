library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity debounce is
    Port (
        clk   : in  STD_LOGIC;  
        btn   : in  STD_LOGIC;  
        dbnc  : out STD_LOGIC   
    );
end debounce;

architecture Behavioral of debounce is
    constant DELAY : integer := 1250000; -- 10ms debounce time (125MHz / 1250000)
    signal counter : integer := 0;
    signal btn_reg : STD_LOGIC := '0';
begin

    process (clk)
    begin
        if rising_edge(clk) then
            if btn /= btn_reg then
                counter <= 0; 
            elsif counter < DELAY then
                counter <= counter + 1;
            end if;

            if counter = DELAY then
                btn_reg <= btn;
            end if;
        end if;
    end process;

    dbnc <= btn_reg;

end Behavioral;