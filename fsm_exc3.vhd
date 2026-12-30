library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Define the FSM entity
entity fsm_exc3 is
    Port (
        clk       : in  STD_LOGIC;
        reset     : in  STD_LOGIC;
        Z         : out STD_LOGIC;
        X1        : out STD_LOGIC;
        X2        : out STD_LOGIC;
        state_out : out STD_LOGIC_VECTOR(2 downto 0) -- Encoded state output
    );
end fsm_exc3;

architecture Behavioral of fsm_exc3 is
    -- Define states
    type state_type is (S0, S1, S2);
    signal current_state, next_state : state_type;

begin
    -- Process for state update
    process (clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                current_state <= S0;
            else
                current_state <= next_state;
            end if;
        end if;
    end process;

    -- Process for state transitions
    process (current_state)
    begin
        case current_state is
            when S0 => next_state <= S1;
            when S1 => next_state <= S2;
            when S2 => next_state <= S0;
            when others => next_state <= S0;
        end case;
    end process;

    -- Process for outputs based on state
    process (current_state)
    begin
        -- Default values
        Z  <= '0';
        X1 <= '0';
        X2 <= '0';

        case current_state is
            when S0 =>
                Z  <= '1';
            when S1 =>
                X1 <= '1';
            when S2 =>
                X2 <= '1';
            when others =>
                null; -- No change
        end case;
    end process;

    -- Output state encoding
    process (current_state)
    begin
        case current_state is
            when S0 => state_out <= "001";
            when S1 => state_out <= "010";
            when S2 => state_out <= "100";
            when others => state_out <= "000";
        end case;
    end process;

end Behavioral;
