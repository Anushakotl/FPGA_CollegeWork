library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity fancy_counter is
    Port (
        clk     : in  STD_LOGIC;  
        clk_en  : in  STD_LOGIC;  
        dir     : in  STD_LOGIC;  
        en      : in  STD_LOGIC;  
        ld      : in  STD_LOGIC;  
        rst     : in  STD_LOGIC;  
        updn    : in  STD_LOGIC;  
        val     : in  STD_LOGIC_VECTOR(3 downto 0); 
        cnt     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end fancy_counter;

architecture Behavioral of fancy_counter is
    signal count_reg : STD_LOGIC_VECTOR(3 downto 0) := "0000"; 
    signal dir_reg   : STD_LOGIC := '0';

begin

    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                count_reg <= "0000";  
                dir_reg   <= '0';
            elsif clk_en = '1' then  
                if ld = '1' then
                    count_reg <= val;  -- Load value from switches
                elsif en = '1' then
                    if updn = '1' then
                        dir_reg <= dir;  -- Update direction on updn
                    end if;

                    if dir_reg = '1' then
                        -- Count up and roll over to 0000 if val is reached
                        if count_reg = val then
                            count_reg <= "0000";
                        else
                            count_reg <= count_reg + 1;
                        end if;
                    else
                        -- Count down and roll over to val on underflow
                        if count_reg = "0000" then
                            count_reg <= val;
                        else
                            count_reg <= count_reg - 1;
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process;

    cnt <= count_reg;

end Behavioral;