library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity FullAdder is
    Port (
        A   : in std_logic;
        B   : in std_logic;
        Cin : in std_logic;
        G   : out std_logic;
        P   : out std_logic;
        SUM : out std_logic        
    );
end FullAdder;

architecture Behavioral of FullAdder is
 
begin
    G <= A and B;
    P <= A xor B;
    SUM <= A xor B xor Cin;
end Behavioral;
