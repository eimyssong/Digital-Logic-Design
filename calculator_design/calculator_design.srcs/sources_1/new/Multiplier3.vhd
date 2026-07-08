library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Multiplier is
    Port (
        Clk : in std_logic;  -- Clock signal
        Reset : in std_logic; -- Reset signal
        Start : in std_logic; -- Start signal
        A : in std_logic_vector(3 downto 0);   -- Multiplicand
        B : in std_logic_vector(3 downto 0);   -- Multiplier
        Result : out std_logic_vector(7 downto 0); -- 8-bit Product
        Done : out std_logic -- Done signal
    );
end Multiplier;

architecture Behavioral of Multiplier is
    signal A_ext : signed(4 downto 0);
    signal B_ext : std_logic_vector(3 downto 0);
    signal Product : signed(7 downto 0);
    signal Counter : integer range 0 to 4;
    signal Active : std_logic := '0';
begin
    process(Clk, Reset)
    begin
        if Reset = '1' then
            -- Reset all signals
            A_ext <= (others => '0');
            B_ext <= (others => '0');
            Product <= (others => '0');
            Counter <= 0;
            Done <= '0';
            Active <= '0';
        elsif rising_edge(Clk) then
            if Start = '1' and Active = '0' then
                -- Initialize
                A_ext <= signed('0' & A);
                B_ext <= B;
                Product <= (others => '0');
                Counter <= 0;
                Active <= '1';
            elsif Active = '1' then
                if Counter < 4 then
                    if B_ext(0) = '1' then
                        Product <= Product + signed('0' & A_ext); -- Add partial product
                    end if;
                    A_ext <= A_ext sll 1; -- Shift A left
                    B_ext <= '0' & B_ext(3 downto 1); -- Shift B right
                    Counter <= Counter + 1;
                else
                    Done <= '1';
                    Active <= '0';
                end if;
            end if;
        end if;
    end process;
    Result <= std_logic_vector(Product); -- Assign the product output
end Behavioral;

