library IEEE;  
use IEEE.STD_LOGIC_1164.ALL;

entity Subtractor is
    Port (
        add_A     : in std_logic_vector(4 downto 0); 
        add_B     : in std_logic_vector(4 downto 0);  
        sub       : in std_logic;                    
        DIFF      : out std_logic_vector(4 downto 0);       
        done_sub  : out std_logic                   
    );
end Subtractor;

architecture Structural of Subtractor is

    signal B_complement : std_logic_vector(4 downto 0); -- 2's complement of B
--    signal carry_out    : std_logic;                   -- Carry out from the adder
--    signal done_add     : std_logic;                   -- Done signal from Adder
--    signal sum : std_logic_vector(4 downto 0);
    signal Cout : std_logic;
    signal dummy : std_logic;
    signal not_B : std_logic_vector(4 downto 0);

    component Adder is
        Port (
            add_A : in std_logic_vector(4 downto 0);
            add_B : in std_logic_vector(4 downto 0);
            add      : in std_logic;
            Cout     : out std_logic;
            SUM      : out std_logic_vector(4 downto 0);
            done_add : out std_logic
        );
    end component;

begin
    
    not_B <= not add_B;
    Adder1: Adder port map("00001", not_B, '1', Cout, B_complement, dummy);
    Adder2: Adder port map(add_A, B_complement, '1', Cout, DIFF, dummy);
    done_sub <= '0' when sub = '0' else
                '1' when sub = '1' else
                '0';

end Structural;