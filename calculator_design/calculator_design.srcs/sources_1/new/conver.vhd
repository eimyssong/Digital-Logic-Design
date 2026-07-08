library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity conver is
    port(A: in std_logic_vector(3 downto 0);
         B: in std_logic_vector(3 downto 0);
         add_A: out std_logic_vector(4 downto 0);
         add_B: out std_logic_vector(4 downto 0);
         A_conver: out std_logic_vector(3 downto 0);
         B_conver: out std_logic_vector(3 downto 0));
end conver;

architecture Behavioral of conver is

begin

    add_A <= A(3) & A;
    
    add_B <= B(3) & B;
    
    A_conver <= "0001" when A = "1111" else
              "0010" when A = "1110" else
              "0011" when A = "1101" else
              "0100" when A = "1100" else
              "0101" when A = "1011" else
              "0110" when A = "1010" else
              "0111" when A = "1001" else
              "1000" when A = "1000" else
              A;
              
    B_conver <= "0001" when B = "1111" else
              "0010" when B = "1110" else
              "0011" when B = "1101" else
              "0100" when B = "1100" else
              "0101" when B = "1011" else
              "0110" when B = "1010" else
              "0111" when B = "1001" else
              "1000" when B = "1000" else
              B;

end Behavioral;
