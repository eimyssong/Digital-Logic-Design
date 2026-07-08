library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity Multiplier is
    Port(
        clk             : in std_logic;
        reset           : in std_logic;
        start           : in std_logic;
        A_conver        : in std_logic_vector(3 downto 0); --multiplicand
        B_conver        : in std_logic_vector(3 downto 0); --multiplier
        mul             : in std_logic;
        product         : out std_logic_vector(7 downto 0);
        done_mul        : out std_logic
 --       Mi              : out std_logic;
 --       st              : out std_logic_vector(3 downto 0);
  --      C               : out integer
        );
end Multiplier;

architecture Behavioral of Multiplier is

component Adder
Port ( 
add_A   : in std_logic_vector(4 downto 0);
add_B   : in std_logic_vector(4 downto 0);
-- Cin : in std_logic;
add  : in std_logic;
Cout : out std_logic;
SUM : out std_logic_vector (4 downto 0);
done_add    : out std_logic
);
end component;

signal state: std_logic_vector(3 downto 0) := (others => '0');
signal temp : std_logic_vector(8 downto 0);
signal tempA : std_logic_vector(4 downto 0);
signal sum : std_logic_vector(4 downto 0);
signal Cout : std_logic;
signal A_con : std_logic_vector(4 downto 0);
signal B_con : std_logic_vector(4 downto 0);
signal count : integer;
signal dummy : std_logic;
alias m: std_logic is temp(0);
    
begin
    process (reset, clk)
    begin
        if reset = '1' then
            state <= "0000";
            temp(8 downto 0) <= "000000000";
            count <= 0;
        elsif rising_edge(clk) then
            if mul = '1' then
                case state is
                    when "0000" =>
                            temp <= "00000" & B_conver;
                    --    m <= temp(0);
                            state <= "0010";
                    when "0010" =>
                        if m = '1' then 
                            if count /= 4 then
                                temp(8 downto 4) <= tempA(4 downto 0);
                      --      m <= temp(0);
                                state <= "0100";
                            else
                                state <= "1000";
                            end if;
                        elsif (m = '0') then
                            if count /= 4 then
                                temp <= '0' & temp(8 downto 1);
                    --            m <= temp(0);
                                count <= count + 1;
                            elsif count >= 4 then
                                state <= "1000";
                            end if;                          
                        end if;
                    when "0100" => 
                        temp <= '0' & temp(8 downto 1);
                 --       m <= temp(0);
                        count <= count + 1;
                        if count >= 4 then
                            state <= "1000";
                        else state <= "0010";
                        end if;
                    when "1000" =>
                        if start = '0' then
                            state <= "0000";
                        else
                            state <= "1000";
                        end if;
                    when others =>
                        state <= "1000";
                end case;
                end if;
         --   end if;
        end if;
    end process;
    
    done_mul <= '1' when state = "1000" else '0';
    product <= temp(7 downto 0);
    A_con <= '0' & A_conver;
    B_con <= '0' & temp(7 downto 4);
    Adder1: Adder port map(A_con, B_con, '1', Cout, sum(4 downto 0), dummy); 
    tempA(4 downto 0) <= sum(4 downto 0);
 --   st <= state;
  --  Mi <= m;
   -- C <= count;
    
        
end Behavioral;
