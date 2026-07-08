library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity controller is
    port(
        clk         : in std_logic;
        reset       : in std_logic;
        start       : in std_logic;
        Sel         : in std_logic_vector(1 downto 0);
        done_add    : in std_logic;
        done_sub    : in std_logic;
        done_mul    : in std_logic;
        done        : out std_logic;
        add         : out std_logic;
        sub         : out std_logic;
        mul         : out std_logic
    --    probe_state : out std_logic_vector(3 downto 0)
);
end controller;

architecture Behavioral of controller is
    type state_type is (IDLE, ADDER, SUBTRACTOR, MULTIPLIER, DONE1);
    signal state: state_type:= IDLE;
--    signal initial: std_logic:= '0';
--    signal sig_add: std_logic:= '0';
--    signal sig_sub: std_logic:= '0';
--    signal sig_mul: std_logic:= '0';
--    signal sig_done: std_logic:= '0';
begin
    process(clk, reset)
    begin
        if reset = '1' then
            state <= IDLE;
        elsif rising_edge(clk) then
                case state is
                    when IDLE =>
                        if start = '0' then
                            state <= IDLE;
                        elsif (Sel = "00") then
                            state <= ADDER;
                        elsif (Sel = "01") then
                            state <= SUBTRACTOR;
                        elsif (Sel = "10") then
                            state <= MULTIPLIER;
                        end if;
                    when ADDER =>
                        if start = '0' then
                            state <= IDLE;
                        elsif done_add = '1' then
                            state <= DONE1;
                        else
                            state <= ADDER;                  
                        end if;
                    when SUBTRACTOR =>
                        if start = '0' then
                            state <= IDLE;
                        elsif done_sub = '1' then
                            state <= DONE1;
                        else
                            state <= SUBTRACTOR;
                        end if;
                    when MULTIPLIER =>
                        if start = '0' then
                            state <= IDLE;
                        elsif done_mul = '1' then
                            state <= DONE1;
                        else                        
                            state <= MULTIPLIER;
                        end if;
                    when DONE1 =>
                        if start = '0' then
                            state <= IDLE;
                        else
                            state <= DONE1;
                        end if;
                    when others =>
                        state <= IDLE;
                end case;
        end if;
    end process;
    
    add <= '1' when (state = ADDER AND start = '1') else '0';
    sub <= '1' when (state = SUBTRACTOR AND start = '1') else '0';
    mul <= '1' when (state = MULTIPLIER AND start = '1') else '0';
    done <= '1' when state = DONE1 else
            '0' when state = IDLE else
            '0';
--    add <= sig_add;
--    sub <= sig_sub;
--    mul <= sig_mul;
--    done <= sig_done;
--    probe_state <= "0000" when state = IDLE else
  --                 "0001" when state = ADDER else
    --               "0010" when state = SUBTRACTOR else
      --             "0100" when state = MULTIPLIER else
        --           "1000" when state = DONE1 else
          --         "0000";
        
end Behavioral;
