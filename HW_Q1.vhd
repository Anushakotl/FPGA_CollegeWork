library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity D_Latch_Struct is
    port (
        D, EN : in STD_LOGIC;
        Q, Q_bar : out STD_LOGIC
    );
end D_Latch_Struct;

architecture structural of D_Latch_Struct is
    signal u1_out, u2_out, u3_out, u4_out, u5_out, u6_out, u7_out : STD_LOGIC;

begin
    u1_out <= NOT EN;      
    u2_out <= NOT (EN AND u1_out);  
    u3_out <= NOT D;

    u4_out <= NOT (D AND u2_out);   
    u6_out <= NOT (u3_out AND u2_out); 
    u5_out <= NOT (u4_out AND u7_out);
    u7_out <= NOT (u6_out AND u5_out);

    Q <= u5_out;
    Q_bar <= u7_out;

end structural;