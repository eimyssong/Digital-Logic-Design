library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity encoder is
    port(A           : in std_logic_vector(3 downto 0);
         B           : in std_logic_vector(3 downto 0);
         Sel         : in std_logic_vector(1 downto 0);
         clk         : in std_logic;
         reset       : in std_logic;
         start       : in std_logic;
  --     sign: in std_logic;
         done_add         : in std_logic;
         done_sub         : in std_logic;
         done_mul         : in std_logic;
         done        : in std_logic;
         Cout        : in std_logic;
         SUM         : in std_logic_vector(4 downto 0);
         DIFF        : in std_logic_vector(4 downto 0);
         product     : in std_logic_vector(7 downto 0);
         x           : out std_logic_vector(20 downto 0));
       --   state2 : out std_logic_vector(3 downto 0));
end encoder;

architecture Behavioral of encoder is
 --   signal comb: std_logic_vector(31 downto 0);
 --   signal A_conver: std_logic_vector(3 downto 0);
 --   signal B_conver: std_logic_vector(3 downto 0);
 --   signal A_sign_conver: std_logic_vector(3 downto 0);
 --   signal B_sign_conver: std_logic_vector(3 downto 0);
 --   signal OP_CODE_conver: std_logic_vector(3 downto 0);
 --   signal output1_sign_conver: std_logic_vector(3 downto 0);
 --   signal output2_sign_conver: std_logic_vector(3 downto 0);
 --   signal out2_conver_addsub: std_logic_vector(3 downto 0);
 --   signal out1_conver_addsub: std_logic_vector(3 downto 0);
 --   signal out2_conver_mul: std_logic_vector(3 downto 0);
 --   signal out1_conver_mul: std_logic_vector(3 downto 0);
    type state_type is (INIT, ADDER, SUBTRACTOR, MULTIPLIER);
    signal state: state_type:= INIT;
    signal add_sign_output: std_logic;
    signal sub_sign_output: std_logic;
    signal mul_sign_output: std_logic;
    signal add_output: std_logic_vector(4 downto 0);
    signal sub_output: std_logic_vector(4 downto 0);
    signal output: std_logic_vector(7 downto 0);
    signal x_A: std_logic_vector(3 downto 0);
    signal x_B: std_logic_vector(3 downto 0);
    signal x_C: std_logic_vector(6 downto 0);
    signal x_20: std_logic;
    signal x_15: std_logic;
    signal x_10: std_logic;
    signal x_op: std_logic_vector(2 downto 0);
    
begin

    process (reset, clk)
    begin
        if reset = '1' then
            state <= INIT;
        elsif rising_edge(clk) then
            case state is
                when INIT =>
                    if start = '1' then
                    if Sel = "00" then
                        state <= ADDER;
                    elsif Sel = "01" then
                        state <= SUBTRACTOR;
                    elsif Sel = "10" then
                        state <= MULTIPLIER;
                    end if;
                    else
                       state <= INIT;
                    end if;
                when ADDER =>
                    if Sel = "00" then
                        state <= ADDER;
                    elsif Sel = "01" then
                        state <= SUBTRACTOR;
                    elsif Sel = "10" then
                        state <= MULTIPLIER;
                    else
                        state <= ADDER;
                    end if;
                when SUBTRACTOR =>
                    if Sel = "00" then
                        state <= ADDER;
                    elsif Sel = "01" then
                        state <= SUBTRACTOR;
                    elsif Sel = "10" then
                        state <= MULTIPLIER;
                    else
                        state <= SUBTRACTOR;
                    end if;
                when MULTIPLIER =>
                    if Sel = "00" then
                        state <= ADDER;
                    elsif Sel = "01" then
                        state <= SUBTRACTOR;
                    elsif Sel = "10" then
                        state <= MULTIPLIER;
                    else
                        state <= MULTIPLIER;
                    end if;
                when others =>
                    state <= INIT;
            end case;
        end if;
    end process;
    
--    state2 <= "0001" when state = INIT else
  --            "0010" when state = ADDER else
    --          "0100" when state = SUBTRACTOR else
      --        "1000" when state = MULTIPLIER else
        --      "0000";

    x_A <= A(3 downto 0) when A(3) = '0' else
           "0001" when A = "1111" else
           "0010" when A = "1110" else
           "0011" when A = "1101" else
           "0100" when A = "1100" else
           "0101" when A = "1011" else
           "0110" when A = "1010" else
           "0111" when A = "1001" else
           "1000" when A = "1000" else
           "0000";

    x_B <= B(3 downto 0) when B(3) = '0' else
           "0001" when B = "1111" else
           "0010" when B = "1110" else
           "0011" when B = "1101" else
           "0100" when B = "1100" else
           "0101" when B = "1011" else
           "0110" when B = "1010" else
           "0111" when B = "1001" else
           "1000" when B = "1000" else
           "0000";
                       
    x_C <= "0000000" when output = "00000000" else -- 0
           "0000001" when output = "00000001" else -- 1
           "0000010" when output = "00000010" else -- 2
           "0000011" when output = "00000011" else -- 3
           "0000100" when output = "00000100" else -- 4
           "0000101" when output = "00000101" else -- 5
           "0000110" when output = "00000110" else -- 6
           "0000111" when output = "00000111" else -- 7
           "0001000" when output = "00001000" else -- 8
           "0001001" when output = "00001001" else -- 9
           "0010000" when output = "00001010" else -- 10
           "0010001" when output = "00001011" else -- 11
           "0010010" when output = "00001100" else -- 12
           "0010011" when output = "00001101" else -- 13
           "0010100" when output = "00001110" else -- 14
           "0010101" when output = "00001111" else -- 15
           "0010110" when output = "00010000" else -- 16
           "0010111" when output = "00010001" else -- 17
           "0011000" when output = "00010010" else -- 18
           "0011001" when output = "00010011" else -- 19
           "0100000" when output = "00010100" else -- 20
           "0100001" when output = "00010101" else -- 21
           "0100010" when output = "00010110" else -- 22
           "0100011" when output = "00010111" else -- 23
           "0100100" when output = "00011000" else -- 24
           "0100101" when output = "00011001" else -- 25
           "0100110" when output = "00011010" else -- 26
           "0100111" when output = "00011011" else -- 27
           "0101000" when output = "00011100" else -- 28
           "0101001" when output = "00011101" else -- 29
                     "0110000" when output = "00011110" else -- 30
                     "0110001" when output = "00011111" else -- 31
                     "0110011" when output = "00100000" else -- 32
                     "0110100" when output = "00100001" else -- 33
                     "0110010" when output = "00100010" else -- 34
                     "0110101" when output = "00100011" else -- 35
                     "0110110" when output = "00100100" else -- 36
                     "0110111" when output = "00100101" else -- 37
                     "0111000" when output = "00100110" else -- 38
                     "0111001" when output = "00100111" else -- 39
                     "1000000" when output = "00101000" else -- 40
                     "1000001" when output = "00101001" else -- 41
                     "1000010" when output = "00101010" else -- 42
                     "1000011" when output = "00101011" else -- 43
                     "1000100" when output = "00101100" else -- 44
                     "1000101" when output = "00101101" else -- 45
                     "1000110" when output = "00101110" else -- 46
                     "1000111" when output = "00101111" else -- 47
                     "1001000" when output = "00110000" else -- 48
                     "1001001" when output = "00110001" else -- 49
                     "1010000" when output = "00110010" else -- 50
                     "1010001" when output = "00110011" else -- 51
                     "1010010" when output = "00110100" else -- 52
                     "1010011" when output = "00110101" else -- 53
                     "1010100" when output = "00110110" else -- 54
                     "1010101" when output = "00110111" else -- 55
                     "1010110" when output = "00111000" else -- 56
                     "1010111" when output = "00111001" else -- 57
                     "1011000" when output = "00111010" else -- 58
                     "1011001" when output = "00111011" else -- 59
                     "1100000" when output = "00111100" else -- 60
                     "1100001" when output = "00111101" else -- 61
                     "1100010" when output = "00111110" else -- 62
                     "1100011" when output = "00111111" else -- 63
                     "1100100" when output = "01000000" else -- 64
                     "0000000";
                     
    add_sign_output <= '1' when SUM(4) = '1' else
                       '0' when SUM(4) = '0' else
                       '0';
                       
    sub_sign_output <= '1' when DIFF(4) = '1' else
                       '0' when DIFF(4) = '0' else
                       '0';

    mul_sign_output <= '1' when (A(3) XOR B(3)) = '1' else
                       '0' when (A(3) XOR B(3)) = '0' else
                       '0';
                   
    add_output <= "00001" when SUM = "11111" else -- -1
                  "00010" when SUM = "11110" else -- -2
                  "00011" when SUM = "11101" else -- -3
                  "00100" when SUM = "11100" else -- -4
                  "00101" when SUM = "11011" else -- -5
                  "00110" when SUM = "11010" else -- -6
                  "00111" when SUM = "11001" else -- -7
                  "01000" when SUM = "11000" else -- -8
                  "01001" when SUM = "10111" else -- -9
                  "01010" when SUM = "10110" else -- -10
                  "01011" when SUM = "10101" else -- -11
                  "01100" when SUM = "10100" else -- -12
                  "01101" when SUM = "10011" else -- -13
                  "01110" when SUM = "10010" else -- -14
                  "01111" when SUM = "10001" else -- -15
                  "10000" when SUM = "10000" else -- -16
                  SUM;
                  
    sub_output <= "00001" when DIFF = "11111" else -- -1
                  "00010" when DIFF = "11110" else -- -2
                  "00011" when DIFF = "11101" else -- -3
                  "00100" when DIFF = "11100" else -- -4
                  "00101" when DIFF = "11011" else -- -5
                  "00110" when DIFF = "11010" else -- -6
                  "00111" when DIFF = "11001" else -- -7
                  "01000" when DIFF = "11000" else -- -8
                  "01001" when DIFF = "10111" else -- -9
                  "01010" when DIFF = "10110" else -- -10
                  "01011" when DIFF = "10101" else -- -11
                  "01100" when DIFF = "10100" else -- -12
                  "01101" when DIFF = "10011" else -- -13
                  "01110" when DIFF = "10010" else -- -14
                  "01111" when DIFF = "10001" else -- -15
                  "10000" when DIFF = "10000" else -- -16
                  DIFF;
                   
    output <= "000" & add_output when state = ADDER else
              "000" & sub_output when state = SUBTRACTOR else
              product when state = MULTIPLIER else
              "00000000";
              
    x_20 <= '0' when A(3) = '0' else
            '1' when A(3) = '1' else
            '0';
             
    x_15 <= '0' when B(3) = '0' else
            '1' when B(3) = '1' else
            '0';
            
    x_10 <= add_sign_output when state = ADDER else
            sub_sign_output when state = SUBTRACTOR else
            mul_sign_output when state = MULTIPLIER else
            '0';
            
    x_op <= "100" when Sel = "00" else
            "101" when Sel = "01" else
            "110" when Sel = "10" else
            "111";

    x(20) <= '0' when state = INIT else
             x_20;
          
    x(19 downto 16) <= "0000" when state = INIT else
                       x_A;
                
    x(15) <= '0' when state = INIT else
             x_15;
                       
    x(14 downto 11) <= "0000" when state = INIT else
                       x_B;
             
    x(10) <= '0' when state = INIT else
             x_10;
                     
    x(9 downto 3) <= "0000000" when state = INIT else
                     x_C;

    x(2 downto 0) <= "111" when state = INIT else
                     x_op;
        
end Behavioral;
