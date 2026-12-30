library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ripple_adder is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        Cin  : in  STD_LOGIC;
        S    : out STD_LOGIC_VECTOR(3 downto 0);
        Cout : out STD_LOGIC
    );
end ripple_adder;

architecture Structural of ripple_adder is
    component adder
        Port (
            A    : in  STD_LOGIC;
            B    : in  STD_LOGIC;
            Cin  : in  STD_LOGIC;
            Y    : out STD_LOGIC;
            Cout : out STD_LOGIC
        );
    end component;

    signal C : STD_LOGIC_VECTOR(3 downto 0);
begin
    U0: adder port map (A => A(0), B => B(0), Cin => Cin,   Y => S(0), Cout => C(0));
    U1: adder port map (A => A(1), B => B(1), Cin => C(0),  Y => S(1), Cout => C(1));
    U2: adder port map (A => A(2), B => B(2), Cin => C(1),  Y => S(2), Cout => C(2));
    U3: adder port map (A => A(3), B => B(3), Cin => C(2),  Y => S(3), Cout => Cout);
end Structural;