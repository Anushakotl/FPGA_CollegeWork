library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Define the entity for the FSM
entity fsm_exc1 is
    Port (
        clk       : in  STD_LOGIC;
        reset     : in  STD_LOGIC;
        X1        : in  STD_LOGIC;
        X2        : in  STD_LOGIC;
        Z         : out STD_LOGIC;
        state_out : out STD_LOGIC_VECTOR(1 downto 0)
    );
end fsm_exc1;

architecture Behavioral of fsm_exc1 is
    -- Define states
    type state_type is (S0, S1, S2);
    signal current_state, next_state : state_type;

begin
    -- Process that updates the state on clock edge
    process (clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then  -- Reset condition
                current_state <= S0;
                Z <= '0';
            else
                current_state <= next_state;
            end if;
        end if;
    end process;

    -- Process that defines state transitions and output logic
    process (current_state, X1, X2)
    begin
        -- Default assignments
        next_state := current_state;
        Z := '0';
        
        case current_state is
            when S0 =>
                if X1 = '1' then
                    next_state := S1;
                end if;
                
            when S1 =>
                if X2 = '1' then
                    next_state := S2;
                else
                    next_state := S0;
                    Z := '1';
                end if;
                
            when S2 =>
                if X2 = '0' then
                    next_state := S0;
                    Z := '1';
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
            when others => state_out <= "00";
        end case;
    end process;

end Behavioral;