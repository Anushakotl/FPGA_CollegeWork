LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY Circuit IS
    PORT (
        X, Y, Z  : IN  STD_LOGIC_VECTOR(7 DOWNTO 0); -- 8-bit inputs
        MS       : IN  STD_LOGIC_VECTOR(1 DOWNTO 0); -- 2-bit mode select
        DS       : IN  STD_LOGIC;  -- Decoder select
        CLK      : IN  STD_LOGIC;  -- Clock signal
        RA, RB   : OUT STD_LOGIC_VECTOR(7 DOWNTO 0) -- 8-bit register outputs
    );
END Circuit;

ARCHITECTURE Structural OF Circuit IS

    -- Internal signals
    SIGNAL MUX_OUT, RA_OUT, RB_OUT : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL DEC_OUT_A, DEC_OUT_B : STD_LOGIC;

    -- Component Declarations
    COMPONENT MUX_4to1 IS
        PORT (
            A, B, C, D : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
            SEL        : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
            Y          : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT DECODER_1to2 IS
        PORT (
            SEL   : IN  STD_LOGIC;
            Y0, Y1: OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT REG_UNIT IS
        PORT (
            D    : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
            CLK, LOAD : IN  STD_LOGIC;
            Q    : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

BEGIN

    -- Instantiate 4:1 Multiplexer
    MUX1: MUX_4to1 
        PORT MAP (
            A   => X,
            B   => Y,
            C   => Z,
            D   => (OTHERS => '0'), -- Constant zero
            SEL => MS,
            Y   => MUX_OUT
        );

    -- Instantiate 1:2 Decoder
    DEC1: DECODER_1to2 
        PORT MAP (
            SEL => DS,
            Y0  => DEC_OUT_A,
            Y1  => DEC_OUT_B
        );

    -- Instantiate Registers
    REG_A: REG_UNIT 
        PORT MAP (
            D    => MUX_OUT,
            CLK  => CLK,
            LOAD => DEC_OUT_A,
            Q    => RA_OUT
        );

    REG_B: REG_UNIT 
        PORT MAP (
            D    => MUX_OUT,
            CLK  => CLK,
            LOAD => DEC_OUT_B,
            Q    => RB_OUT
        );

    -- Assign outputs
    RA <= RA_OUT;
    RB <= RB_OUT;

END Structural;

-- Multiplexer Definition
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY MUX_4to1 IS
    PORT (
        A, B, C, D : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
        SEL        : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
        Y          : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END MUX_4to1;

ARCHITECTURE Behavior OF MUX_4to1 IS
BEGIN
    PROCESS (SEL, A, B, C, D)
    BEGIN
        CASE SEL IS
            WHEN "00" => Y <= A;
            WHEN "01" => Y <= B;
            WHEN "10" => Y <= C;
            WHEN "11" => Y <= D;
            WHEN OTHERS => Y <= (OTHERS => '0');
        END CASE;
    END PROCESS;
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
