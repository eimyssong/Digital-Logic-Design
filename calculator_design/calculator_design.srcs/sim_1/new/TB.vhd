----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2024/11/30 23:52:09
-- Design Name: 
-- Module Name: TB - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity TB is
--  Port ( );
end TB;

architecture Behavioral of TB is

    component Adder is
        port(
        A   : in std_logic_vector(3 downto 0);
        B   : in std_logic_vector(3 downto 0);
        Cin : in std_logic;
        Cout : out std_logic;
        SUM : out std_logic_vector (3 downto 0) 
			  );
    end component;

    signal data_A: std_logic_vector(3 downto 0):= (others => '0');
    signal data_B: std_logic_vector(3 downto 0):= (others => '0');
    signal data_Cin: std_logic := '0';
    signal data_Cout: std_logic := '0';
    signal data_SUM: std_logic_vector(3 downto 0):= (others => '0');

begin

    final: Adder port map
        (A => data_A,
         B => data_B,
         Cin => data_Cin,
         Cout => data_Cout,
         SUM => data_SUM);
        
 --   stimulus_clk: process
 --   begin
    
   --     sys_clk <= '0';
  --      wait for 50ns;
   --     sys_clk <= '1';
   --     wait for 50ns;
    
 --   end process stimulus_clk;
        
    
    stim_proc: process
    begin
    
  --      sys_start <= '1';
        
  --      wait for 500ns;
  --          sys_start <= '1';
 -- wait for 50ns;
           
  
 wait for 20ns;
            data_A <= "1000";
            data_B <= "1000";
            data_Cin <= '0';

 wait for 20ns;

            data_A <= "1000";
            data_B <= "1000";
            data_Cin <= '1';

    end process;
    
end Behavioral;
