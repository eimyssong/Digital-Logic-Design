library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Subtractor_tb is

end Subtractor_tb;

architecture Behavioral of Subtractor_tb is

    
    component Subtractor
        Port (
            A         : in std_logic_vector(3 downto 0);  -- Operand A
            B         : in std_logic_vector(3 downto 0);  -- Operand B
            sub       : in std_logic;                    -- Subtraction enable signal
            Result    : buffer std_logic_vector(3 downto 0); -- Result of subtraction
            Underflow : out std_logic;                   -- Underflow flag
            done_sub  : out std_logic                    -- Subtraction done signal
        );
    end component;

    -- Signals for testing
    signal A_tb         : std_logic_vector(3 downto 0);
    signal B_tb         : std_logic_vector(3 downto 0);
    signal sub_tb       : std_logic;
    signal Result_tb    : std_logic_vector(3 downto 0);
    signal Underflow_tb : std_logic;
    signal done_sub_tb  : std_logic;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: Subtractor
        Port map (
            A => A_tb,
            B => B_tb,
            sub => sub_tb,
            Result => Result_tb,
            Underflow => Underflow_tb,
            done_sub => done_sub_tb
        );

    -- Stimulus Process
    stim_proc: process
    begin
        -- Test Case 1: A = 5, B = 3, sub = 1 (5 - 3)
        A_tb <= "0101"; -- 5
        B_tb <= "0011"; -- 3
        sub_tb <= '1';
        wait for 20 ns;

        -- Test Case 2: A = 3, B = 5, sub = 1 (3 - 5, underflow)
        A_tb <= "0011"; -- 3
        B_tb <= "0101"; -- 5
        sub_tb <= '1';
        wait for 20 ns;

        -- Test Case 3: A = 0, B = 0, sub = 1 (0 - 0)
        A_tb <= "0000"; -- 0
        B_tb <= "0000"; -- 0
        sub_tb <= '1';
        wait for 20 ns;

        -- Test Case 4: A = 8, B = 4, sub = 1 (8 - 4)
        A_tb <= "1000"; -- 8
        B_tb <= "0100"; -- 4
        sub_tb <= '1';
        wait for 20 ns;

        -- Test Case 5: A = 7, B = 7, sub = 1 (7 - 7)
        A_tb <= "0111"; -- 7
        B_tb <= "0111"; -- 7
        sub_tb <= '1';
        wait for 20 ns;

        -- Test Case 6: A = 6, B = 2, sub = 0 (Subtraction disabled)
        A_tb <= "0110"; -- 6
        B_tb <= "0010"; -- 2
        sub_tb <= '0';
        wait for 20 ns;

        -- Stop simulation
        wait;
    end process;

end Behavioral;
