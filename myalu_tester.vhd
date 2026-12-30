library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity myalu_tester is
    Port (
        clk  : in  STD_LOGIC;                     -- 125 MHz clock
        btn  : in  STD_LOGIC_VECTOR(3 downto 0);  -- Buttons (btn0, btn1, btn2, btn3)
        sw   : in  STD_LOGIC_VECTOR(3 downto 0);  -- Switches (sw0, sw1, sw2, sw3)
        led  : out STD_LOGIC_VECTOR(3 downto 0)   -- LEDs (led0, led1, led2, led3)
    );
end myalu_tester;

architecture Behavioral of myalu_tester is
    -- Internal signals
    signal A, B, Y : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal opcode  : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal btn_db  : STD_LOGIC_VECTOR(3 downto 0) := (others => '0'); -- Debounced buttons

    -- Component declarations
    component my_alu
        Port (
            A      : in  STD_LOGIC_VECTOR(3 downto 0);
            B      : in  STD_LOGIC_VECTOR(3 downto 0);
            opcode : in  STD_LOGIC_VECTOR(3 downto 0);
            Y      : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    component debounce
        Port (
            clk  : in  STD_LOGIC;
            btn  : in  STD_LOGIC;
            dbnc : out STD_LOGIC
        );
    end component;

begin
    -- Instantiate the ALU
    alu_inst: my_alu
        port map (
            A      => A,
            B      => B,
            opcode => opcode,
            Y      => Y
        );

    -- Instantiate debounce modules for each button
    debounce_btn0: debounce
        port map (
            clk  => clk,
            btn  => btn(0),
            dbnc => btn_db(0)
        );

    debounce_btn1: debounce
        port map (
            clk  => clk,
            btn  => btn(1),
            dbnc => btn_db(1)
        );

    debounce_btn2: debounce
        port map (
            clk  => clk,
            btn  => btn(2),
            dbnc => btn_db(2)
        );

    debounce_btn3: debounce
        port map (
            clk  => clk,
            btn  => btn(3),
            dbnc => btn_db(3)
        );

    -- Process to control inputs based on debounced button presses
    process (clk)
    begin
        if rising_edge(clk) then
            -- Button 0: Load A from switches
            if btn_db(0) = '1' then
                A <= sw;
            end if;

            -- Button 1: Load B from switches
            if btn_db(1) = '1' then
                B <= sw;
            end if;

            -- Button 2: Load opcode from switches
            if btn_db(2) = '1' then
                opcode <= sw;
            end if;

            -- Button 3: Clear all inputs (A, B, opcode)
            if btn_db(3) = '1' then
                A <= (others => '0');
                B <= (others => '0');
                opcode <= (others => '0');
            end if;
        end if;
    end process;

    -- Assign ALU output to LEDs
    led <= Y;

end Behavioral;