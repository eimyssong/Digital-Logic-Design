library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity testbench is
    
end testbench;

architecture Behavioral of testbench is

    component Top_File is
        port(Clk: in std_logic;
           Reset: in std_logic; 
		   Start: in std_logic;
		   Done: out std_logic;
		   A: in std_logic_vector(3 downto 0);
		   B:in std_logic_vector (3 downto 0);
		   Sel: in std_logic_vector(1 downto 0);
           a_to_g:out std_logic_vector(7 downto 0);
           an:out std_logic_vector(7 downto 0)
--           probe_add: out std_logic;
--           probe_sub: out std_logic;
--           probe_mul: out std_logic;
--           probe_A_conver : out std_logic_vector(3 downto 0);
--           probe_B_conver : out std_logic_vector(3 downto 0);
--           probe_state : out std_logic_vector(3 downto 0);
--           probe_Cout: out std_logic;
--           probe_SUM: out std_logic_vector(4 downto 0);
--           probe_Mi: out std_logic;
--           probe_st: out std_logic_vector(3 downto 0);
--           probe_C: out integer;
--           probe_product: out std_logic_vector(7 downto 0);
--           probe_x: out std_logic_vector(20 downto 0);
--           probe_state2: out std_logic_vector(3 downto 0)
            );
    end component;
    
    signal sys_clk: std_logic:= '0';
    signal sys_reset: std_logic:= '0';
    signal sys_start: std_logic:= '1';
    signal sys_done: std_logic:= '0';
    signal data_a: std_logic_vector(3 downto 0):= (others => '0');
    signal data_b: std_logic_vector(3 downto 0):= (others => '0');
    signal data_sel: std_logic_vector(1 downto 0):= (others => '0');
    signal data_a_to_g: std_logic_vector(7 downto 0):= (others => '0');
    signal data_an: std_logic_vector(7 downto 0):= (others => '0');
    
--    signal data_add: std_logic;
--    signal data_sub: std_logic;
--    signal data_mul: std_logic;
--    signal data_A_conver: std_logic_vector(3 downto 0):= (others => '0');
--    signal data_B_conver: std_logic_vector(3 downto 0):= (others => '0');
--    signal data_state: std_logic_vector(3 downto 0):= (others => '0');
--    signal data_sum: std_logic_vector(4 downto 0):= (others => '0');
--    signal data_Cout: std_logic:= '0';
--    signal data_product: std_logic_vector(7 downto 0):= (others => '0');
--    signal data_Mi: std_logic:= '0';
--    signal data_st: std_logic_vector(3 downto 0):= (others => '0');
--    signal data_C: integer:= 0;
--    signal data_x: std_logic_vector(20 downto 0):= (others => '0');
--    signal data_state2: std_logic_vector(3 downto 0);
    
    constant sys_clk_period: time := 100ns;
    
begin
    
    final: Top_File port map
        (Clk => sys_clk,
         Reset => sys_reset,
         Start => sys_start,
         Done => sys_done,
         A => data_a,
         B => data_b,
         Sel => data_sel,
         a_to_g => data_a_to_g,
         an => data_an
--         probe_add => data_add,
--         probe_sub => data_sub,
--         probe_mul => data_mul,
--         probe_A_conver => data_A_conver,
--         probe_B_conver => data_B_conver,
--         probe_state => data_state,
--         probe_Cout => data_Cout,
--         probe_SUM => data_sum,
--         probe_Mi => data_Mi,
--         probe_st => data_st,
--         probe_C => data_C,
--         probe_product => data_product,
--         probe_x => data_x,
--         probe_state2 => data_state2
         );
    
    sys_clk <= not sys_clk after sys_clk_period/2;
    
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

wait for 2000 ns;
            sys_reset <= '1';
            sys_start <= '0';     
 
wait for 2000 ns;
            sys_reset <= '0';
            sys_start <= '1';
            data_a <= "1010";
            data_b <= "0011";
            data_sel <= "00";
            
wait for 2000 ns;
            sys_reset <= '1';
            sys_start <= '0';
         
wait for 2000 ns;
            sys_reset <= '0';
            sys_start <= '1';
            data_a <= "1010";
            data_b <= "0011";
            data_sel <= "01";
            
wait for 2000 ns;
            sys_reset <= '1';
            sys_start <= '0';
            
wait for 2000 ns;
            sys_reset <= '0';
            sys_start <= '1';
            data_a <= "1010";
            data_b <= "0011";
            data_sel <= "10";

wait for 2000 ns;
            sys_reset <= '1';
            sys_start <= '0';
            
wait for 2000 ns;
            sys_reset <= '0';
            sys_start <= '1';
            data_a <= "1011";
            data_b <= "1101";
            data_sel <= "10";
            
wait for 2000 ns;
            sys_reset <= '1';
            sys_start <= '0';
            
wait for 2000 ns;
            sys_reset <= '0';
            sys_start <= '1';
            data_a <= "1011";
            data_b <= "1101";
            data_sel <= "01";
            
wait for 2000 ns;
            sys_reset <= '1';
            sys_start <= '0';
            
wait for 2000 ns;
            sys_reset <= '0';
            sys_start <= '1';
            data_a <= "1011";
            data_b <= "1101";
            data_sel <= "00";
            
wait for 2000 ns;
            sys_reset <= '1';
            sys_start <= '0';
            
wait for 2000 ns;
            sys_reset <= '0';
            sys_start <= '1';
            data_a <= "1111";
            data_b <= "1001";
            data_sel <= "01";
            
wait for 2000 ns;
            sys_reset <= '1';
            sys_start <= '0';
            
wait for 2000 ns;
            sys_reset <= '0';
            sys_start <= '1';
            data_a <= "1111";
            data_b <= "1001";
            data_sel <= "00";
            
wait for 2000 ns;
            sys_reset <= '1';
            sys_start <= '0';
            
wait for 2000 ns;
            sys_reset <= '0';
            sys_start <= '1';
            data_a <= "1111";
            data_b <= "1001";
            data_sel <= "10";
            
wait for 2000 ns;
            sys_reset <= '1';
            sys_start <= '0';
            
wait for 2000 ns;
            sys_reset <= '0';
            sys_start <= '1';
            data_a <= "1010";
            data_b <= "0011";
            data_sel <= "10";
            
   --     wait for sys_clk_period*10;
   --         data_a <= "0101";
   --         data_b <= "1010";
   --         data_sel <= "01";
            
 --       wait for sys_clk_period*10;
   --         data_a <= "0101";
   --         data_b <= "1010";
     --       data_sel <= "10";
            
    end process;
    
end Behavioral;
