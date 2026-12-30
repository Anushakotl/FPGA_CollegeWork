LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Circuit IS
    PORT (
        D     : IN  STD_LOGIC;  -- Data input
        CE    : IN  STD_LOGIC;  -- Clock Enable
        CLK   : IN  STD_LOGIC;  -- Clock signal
        RESET : IN  STD_LOGIC;  -- Reset signal
        Q     : OUT STD_LOGIC   -- Output Q
    );
END Circuit;

ARCHITECTURE Structural OF Circuit IS

    -- Internal signals
    SIGNAL RESET_N, MUX_OUT, AND_OUT, Q_FEEDBACK : STD_LOGIC;
    
    -- Component Declarations
    COMPONENT NOT_GATE
        PORT (A : IN STD_LOGIC; Y : OUT STD_LOGIC);
    END COMPONENT;

    COMPONENT MUX_2to1
        PORT (
            A, B  : IN  STD_LOGIC;
            SEL   : IN  STD_LOGIC;
            Y     : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT AND_GATE
        PORT (A, B : IN STD_LOGIC; Y : OUT STD_LOGIC);
    END COMPONENT;

    COMPONENT D_FLIPFLOP
        PORT (
            D   : IN  STD_LOGIC;
            CLK : IN  STD_LOGIC;
            Q   : OUT STD_LOGIC
        );
    END COMPONENT;

BEGIN

    -- Invert RESET signal
    U4: NOT_GATE PORT MAP (A => RESET, Y => RESET_N);

    -- 2:1 MUX selects between D and Q_FEEDBACK based on CE
    U5: MUX_2to1 PORT MAP (A => Q_FEEDBACK, B => D, SEL => CE, Y => MUX_OUT);

    -- AND gate combines RESET_N and MUX_OUT
    U2: AND_GATE PORT MAP (A => RESET_N, B => MUX_OUT, Y => AND_OUT);

    -- D Flip-Flop
    U1: D_FLIPFLOP PORT MAP (D => AND_OUT, CLK => CLK, Q => Q_FEEDBACK);

    -- Assign output
    Q <= Q_FEEDBACK;

END Structural;

-- NOT Gate Definition
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY NOT_GATE IS
    PORT (A : IN STD_LOGIC; Y : OUT STD_LOGIC);
END NOT_GATE;

ARCHITECTURE Behavior OF NOT_GATE IS
BEGIN
    Y <= NOT A;
END Behavior;

-- Multiplexer Definition
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY MUX_2to1 IS
    PORT (
        A, B  : IN  STD_LOGIC;
        SEL   : IN  STD_LOGIC;
        Y     : OUT STD_LOGIC
    );
END MUX_2to1;

ARCHITECTURE Behavior OF MUX_2to1 IS
BEGIN
    Y <= A WHEN SEL = '0' ELSE B;
END Behavior;

-- AND Gate Definition
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY AND_GATE IS
    PORT (A, B : IN STD_LOGIC; Y : OUT STD_LOGIC);
END AND_GATE;

ARCHITECTURE Behavior OF AND_GATE IS
BEGIN
    Y <= A AND B;
END Behavior;

-- D Flip-Flop Definition
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY D_FLIPFLOP IS
    PORT (
        D   : IN  STD_LOGIC;
        CLK : IN  STD_LOGIC;
        Q   : OUT STD_LOGIC
    );
END D_FLIPFLOP;

ARCHITECTURE Behavior OF D_FLIPFLOP IS
BEGIN
    PROCESS (CLK)
    BEGIN
        IF RISING_EDGE(CLK) THEN
            Q <= D;
        END IF;
    END PROCESS;
END Behavior;
