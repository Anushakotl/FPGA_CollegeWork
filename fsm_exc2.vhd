library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Define the FSM entity
entity fsm_exc2 is
    Port (
        clk       : in  STD_LOGIC;
        reset     : in  STD_LOGIC;
        X         : in  STD_LOGIC;
        Z1        : out STD_LOGIC;
        Z2        : out STD_LOGIC;
        state_out : out STD_LOGIC_VECTOR(1 downto 0)
    );
end fsm_exc2;

architecture Behavioral of fsm_exc2 is
    -- Define states
    type state_type is (S0, S1, S2, S3);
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

    -- Process for state transitions and outputs
    process (current_state, X)
    begin
        -- Default assignments
        next_state := current_state;
        Z1 := '0';
        Z2 := '0';

        case current_state is
            when S0 =>
                Z1 := '1';
                Z2 := '0';
                if X = '0' then
                    next_state := S2;
                end if;
                
            when S1 =>
                Z1 := '0';
                Z2 := '0';
                if X = '0' then
                    next_state := S3;
                end if;
                
            when S2 =>
                Z1 := '1';
                Z2 := '0';
                if X = '0' then
                    next_state := S1;
                else
                    next_state := S0;
                end if;
                
            when S3 =>
                if X = '1' then
                    next_state := S1;
                    Z1 := '0';
                    Z2 := '0';
                else
                    next_state := S0;
                    Z1 := '0';
                    Z2 := '1';
                end if;
                
            when others =>
                next_state := S0;
        end case;
    end process;

    -- Output state encoding
    process (current_state)
    begin
        case current_state is
            when S0 => state_out <= "00";
            when S1 => state_out <= "01";
            when S2 => state_out <= "10";
            when S3 => state_out <= "11";
            when others => state_out <= "00";
        end case;
    end process;

end Behavioral;