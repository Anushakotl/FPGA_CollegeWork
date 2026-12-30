library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use std.textio.ALL;

entity fancy_counter_tb is
end fancy_counter_tb;

architecture Behavioral of fancy_counter_tb is
    signal clk     : STD_LOGIC := '0';
    signal clk_en  : STD_LOGIC := '0';
    signal dir     : STD_LOGIC := '0';
    signal en      : STD_LOGIC := '0';
    signal ld      : STD_LOGIC := '0';
    signal rst     : STD_LOGIC := '0';
    signal updn    : STD_LOGIC := '0';
    signal val     : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal cnt     : STD_LOGIC_VECTOR(3 downto 0);

    constant CLK_PERIOD : time := 8 ns;

    component fancy_counter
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
    end component;

    -- Function to Convert STD_LOGIC_VECTOR to String for Logging
    function to_string (slv : STD_LOGIC_VECTOR) return string is
        variable result : string(1 to slv'length);
    begin
        for i in slv'range loop
            if slv(i) = '1' then
                result(i + 1 - slv'low) := '1';
            else
                result(i + 1 - slv'low) := '0';
            end if;
        end loop;
        return result;
    end function;

begin
    uut: fancy_counter 
        port map (
            clk     => clk,
            clk_en  => clk_en,
            dir     => dir,
            en      => en,
            ld      => ld,
            rst     => rst,
            updn    => updn,
            val     => val,
            cnt     => cnt
        );

    -- Clock Generation Process
    process
    begin
        while now < 1 sec loop  
            clk <= '0'; wait for CLK_PERIOD / 2;
            clk <= '1'; wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    -- Fancy Counter Test Sequence
    process
        variable log_line : line;
    begin
        -- Reset Test
        rst <= '1';  
        wait for 20 ns;
        rst <= '0';
        write(log_line, string'("Test: Reset -> Count should be 0000")); writeline(output, log_line);
        wait for 20 ns;

        -- Load Test with 3 Different Values
        for i in 0 to 2 loop
            case i is
                when 0 => val <= "0011";  -- Load 3
                when 1 => val <= "1010";  -- Load 10
                when 2 => val <= "1101";  -- Load 13
            end case;
            ld <= '1';  
            wait for 10 ns;
            ld <= '0';
            write(log_line, string'("Test: Load Value = ") & to_string(val)); writeline(output, log_line);
            wait for 20 ns;

            -- Enable and Clock Enable Test
            en <= '1';
            clk_en <= '1';
            wait for 10 ns;
            en <= '0';
            write(log_line, string'("Test: Enable and Clock Enable -> Counter should increment or hold")); writeline(output, log_line);
            wait for 20 ns;

            -- Count Up Test
            en   <= '1';
            updn <= '1';
            dir  <= '1';  
            wait for 100 ns;
            write(log_line, string'("Test: Counting Up from ") & to_string(val)); writeline(output, log_line);

            -- Change Direction to Count Down
            updn <= '1';
            dir  <= '0';  
            wait for 100 ns;
            write(log_line, string'("Test: Counting Down from Current Value")); writeline(output, log_line);

            -- Stop Counting
            en <= '0';
            wait for 50 ns;
            write(log_line, string'("Test: Stop Counting -> Counter should hold its last value")); writeline(output, log_line);
        end loop;

        wait;
    end process;
end Behavioral;