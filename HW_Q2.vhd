LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY Circuit IS
    PORT (
        A, B, C  : IN  STD_LOGIC_VECTOR(7 DOWNTO 0); -- 8-bit inputs
        SEL1, SEL2, CLK : IN  STD_LOGIC; -- Control signals
        RAP, RBP  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0) -- 8-bit register outputs
    );
END Circuit;

ARCHITECTURE Structural OF Circuit IS

    -- Internal signals
    SIGNAL MUX_OUT, REG_A_OUT, REG_B_OUT : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL DEC_OUT_A, DEC_OUT_B : STD_LOGIC;

    -- 2:1 Multiplexer Component
    COMPONENT MUX_2to1 IS
        PORT (
            A, B  : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
            SEL   : IN  STD_LOGIC;
            Y     : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    -- 1:2 Decoder Component
    COMPONENT DECODER_1to2 IS
        PORT (
            SEL   : IN  STD_LOGIC;
            Y0, Y1: OUT STD_LOGIC
        );
    END COMPONENT;

    -- Register Component
    COMPONENT REG_UNIT IS
        PORT (
            D    : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
            CLK, LOAD : IN  STD_LOGIC;
            Q    : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

BEGIN

    -- Instantiate 2:1 Multiplexer
    MUX1: MUX_2to1 
        PORT MAP (
            A   => A,
            B   => B,
            SEL => SEL1,
            Y   => MUX_OUT
        );

    -- Instantiate 1:2 Decoder
    DEC1: DECODER_1to2 
        PORT MAP (
            SEL => SEL2,
            Y0  => DEC_OUT_A,
            Y1  => DEC_OUT_B
        );

    -- Instantiate Registers
    REG_A: REG_UNIT
        PORT MAP (
            D    => MUX_OUT,
            CLK  => CLK,
            LOAD => DEC_OUT_A,
            Q    => REG_A_OUT
        );

    REG_B: REG_UNIT 
        PORT MAP (
            D    => C,
            CLK  => CLK,
            LOAD => DEC_OUT_B,
            Q    => REG_B_OUT
        );

    -- Assign outputs
    RAP <= REG_A_OUT;
    RBP <= REG_B_OUT;

END Structural;

-- Multiplexer Definition
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY MUX_2to1 IS
    PORT (
        A, B  : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
        SEL   : IN  STD_LOGIC;
        Y     : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END MUX_2to1;

ARCHITECTURE Behavior OF MUX_2to1 IS
BEGIN
    Y <= A WHEN SEL = '1' ELSE B;
END Behavior;

-- Decoder Definition
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY DECODER_1to2 IS
    PORT (
        SEL   : IN  STD_LOGIC;
        Y0, Y1: OUT STD_LOGIC
    );
END DECODER_1to2;

ARCHITECTURE Behavior OF DECODER_1to2 IS
BEGIN
    Y0 <= NOT SEL;
    Y1 <= SEL;
END Behavior;

-- Register Definition
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY REG_UNIT IS
    PORT (
        D    : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
        CLK, LOAD : IN  STD_LOGIC;
        Q    : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END REG_UNIT;

ARCHITECTURE Behavior OF REG_UNIT IS
BEGIN
    PROCESS (CLK)
    BEGIN
        IF RISING_EDGE(CLK) THEN
            IF LOAD = '1' THEN
                Q <= D;
            END IF;
        END IF;
    END PROCESS;
END Behavior;
