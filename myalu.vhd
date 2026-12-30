library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity my_alu is
    Port (
        A      : in  STD_LOGIC_VECTOR(3 downto 0);
        B      : in  STD_LOGIC_VECTOR(3 downto 0);
        opcode : in  STD_LOGIC_VECTOR(3 downto 0);
        Y      : out STD_LOGIC_VECTOR(3 downto 0)
    );
end my_alu;

architecture Behavioral of my_alu is
    signal adder_result : STD_LOGIC_VECTOR(3 downto 0);
    signal carry_out    : STD_LOGIC;

    component ripple_adder
        Port (
            A    : in  STD_LOGIC_VECTOR(3 downto 0);
            B    : in  STD_LOGIC_VECTOR(3 downto 0);
            Cin  : in  STD_LOGIC;
            S    : out STD_LOGIC_VECTOR(3 downto 0);
            Cout : out STD_LOGIC
        );
    end component;
    
begin
    ripple_adder_inst: ripple_adder
        port map (
            A    => A,
            B    => B,
            Cin  => '0', 
            S    => adder_result,
            Cout => carry_out
        );

    process (A, B, opcode)
    begin
        case opcode is
            when "0000" => Y <= adder_result; -- A + B
            when "0001" => Y <= std_logic_vector(unsigned(A) - unsigned(B)); -- A - B
            when "0010" => Y <= std_logic_vector(unsigned(A) + 1); -- A + 1
            when "0011" => Y <= std_logic_vector(unsigned(A) - 1); -- A - 1
            when "0100" => Y <= std_logic_vector(0 - unsigned(A)); -- 0 - A
            when "0101" => -- A > B
                if unsigned(A) > unsigned(B) then
                    Y <= "0001";
                else
                    Y <= "0000";
                end if;
            when "0110" => Y <= std_logic_vector(shift_left(unsigned(A), 1)); -- A << 1
            when "0111" => Y <= std_logic_vector(shift_right(unsigned(A), 1)); -- A >> 1
            when "1000" => Y <= std_logic_vector(shift_right(signed(A), 1)); -- A >>> 1 (arithmetic shift right)
            when "1001" => Y <= not A; -- not A
            when "1010" => Y <= A and B; -- A and B
            when "1011" => Y <= A or B; -- A or B
            when "1100" => Y <= A xor B; -- A xor B
            when "1101" => Y <= A xnor B; -- A xnor B
            when "1110" => Y <= A nand B; -- A nand B
            when "1111" => Y <= A nor B; -- A nor B
            when others => Y <= (others => '0'); 
        end case;
    end process;
    
end Behavioral;