library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Adder is
    Port ( 
        add_A    : in std_logic_vector(4 downto 0);
        add_B    : in std_logic_vector(4 downto 0);
  --      Cin         : in std_logic;
        add         : in std_logic;
        Cout        : out std_logic;
        SUM         : out std_logic_vector (4 downto 0);
        done_add    : out std_logic
    );
end Adder;

architecture Behavioral of Adder is

component FullAdder
Port(
    A   : in std_logic;
    B   : in std_logic;
    Cin : in std_logic;
    G   : out std_logic;
    P   : out std_logic;
    SUM : out std_logic);
end component;

signal C1, C2, C3, C4: std_logic;
signal p0, p1, p2, p3, p4: std_logic;
signal g0, g1, g2, g3, g4: std_logic;
signal s0, s1, s2, s3, s4: std_logic;

begin
    Adder1: FullAdder port map(add_A(0), add_B(0), '0', g0, p0, s0);
    C1 <= g0 or (p0 and '0');
    Adder2: FullAdder port map(add_A(1), add_B(1), C1, g1, p1, s1);
    C2 <= g1 or (p1 and g0) or (p1 and p0 and '0');
    Adder3: FullAdder port map(add_A(2), add_B(2), C2, g2, p2, s2);
    C3 <= g2 or (p2 and g1) or (p2 and p1 and g0) or (p2 and p1 and p0 and '0');
    Adder4: FullAdder port map(add_A(3), add_B(3), C3, g3, p3, s3);
    C4  <= g3 or (p3 and g2) or (p3 and p2 and g1) or (p3 and p2 and p1 and g0) or (p3 and p2 and p1 and p0 and '0');
    Adder5: FullAdder port map(add_A(4), add_B(4), C4, g4, p4, s4);
    Cout  <= g4 or (p4 and g3) or (p4 and p3 and g2) or (p4 and p3 and p2 and g1) or (p4 and p3 and p2 and p1 and g0) or (p4 and p3 and p2 and p1 and p0 and '0');
    Sum(0) <= s0;
    Sum(1) <= s1;
    Sum(2) <= s2;
    Sum(3) <= s3;
    Sum(4) <= s4;
    
    done_add <= '0' when add = '0' else
                '1' when add = '1' else
                '0';
    
end Behavioral;
