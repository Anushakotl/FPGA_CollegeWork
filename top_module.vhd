library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity top_module is
    Port (
        clk  : in  STD_LOGIC;
        btn  : in  STD_LOGIC_VECTOR(3 downto 0); 
        sw   : in  STD_LOGIC_VECTOR(3 downto 0); 
        led  : out STD_LOGIC_VECTOR(3 downto 0)  
    );
end top_module;

architecture Behavioral of top_module is

    signal clk_en  : STD_LOGIC;  
    signal dbnc_btn : STD_LOGIC_VECTOR(3 downto 0); 
    signal cnt_out : STD_LOGIC_VECTOR(3 downto 0);  

    -- Component Declarations
    component clk_div
        Port (
            clk  : in  STD_LOGIC;
            div  : out STD_LOGIC
        );
    end component;

    component debounce
        Port (
            clk   : in  STD_LOGIC;
            btn   : in  STD_LOGIC;
            dbnc  : out STD_LOGIC
        );
    end component;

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

begin
    clk_div_inst: clk_div port map ( clk  => clk, div  => clk_en );

    debounce_btn0: debounce port map (clk => clk, btn => btn(0), dbnc => dbnc_btn(0)); -- Direction
    debounce_btn1: debounce port map (clk => clk, btn => btn(1), dbnc => dbnc_btn(1)); -- Enable
    debounce_btn2: debounce port map (clk => clk, btn => btn(2), dbnc => dbnc_btn(2)); -- Load
    debounce_btn3: debounce port map (clk => clk, btn => btn(3), dbnc => dbnc_btn(3)); -- Reset

    fancy_counter_inst: fancy_counter
        port map (
            clk     => clk,
            clk_en  => clk_en,
            dir     => sw(0), -- Direction
            en      => dbnc_btn(1), -- Enable
            ld      => dbnc_btn(3), -- Load value from switches
            rst     => dbnc_btn(0), -- Reset
            updn    => dbnc_btn(2), -- Up/down (same as direction)
            val     => sw,          -- Input value from switches
            cnt     => cnt_out      -- Counter output
        );

    led <= cnt_out;

end Behavioral;