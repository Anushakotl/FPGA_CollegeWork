library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_mux8_1bit is
end tb_mux8_1bit;

architecture tb of tb_mux8_1bit is
    signal D   : STD_LOGIC_VECTOR(7 downto 0) := "10101010"; 
    signal sel : STD_LOGIC_VECTOR(2 downto 0);
    signal Y   : STD_LOGIC;

    component mux8_1bit
        Port (D : in STD_LOGIC_VECTOR(7 downto 0);
              sel : in STD_LOGIC_VECTOR(2 downto 0);
              Y : out STD_LOGIC);
    end component;

begin
    uut: mux8_1bit port map(D => D, sel => sel, Y => Y);

    process
    begin
        for i in 0 to 7 loop
            sel <= std_logic_vector(to_unsigned(i, 3));  
            wait for 10 ns;
        end loop;

        wait;
    end process;
end tb;
