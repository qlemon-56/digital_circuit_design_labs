library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity debouncer_test_circuit is
    -- declare generic here
    generic (DEBOUNCE_LIMIT : NATURAL := 50000000);
    
    -- port mapping goes here
    Port ( clk : in STD_LOGIC;
           en_btn : in STD_LOGIC;
           rst_btn : in STD_LOGIC;
           led : out STD_LOGIC_VECTOR (7 downto 0));
end debouncer_test_circuit;

architecture Behavioral of debouncer_test_circuit is
    
    signal en1, en2: STD_LOGIC;
    signal count_out_debouncer, count_out_xilinx: UNSIGNED(3 downto 0);
    
begin

    param_debouncer: entity work.parameterizable_debouncer
        generic map (DEBOUNCE_LIMIT => DEBOUNCE_LIMIT)
        Port Map(
            clk => clk,
            sig => en_btn,
            deb_sig => en1
        );
    
    xil_debouncer: entity work.xilinx_debouncer
        Port Map(
            clk => clk,
            sig => en_btn,
            deb_sig => en2
        );
        
    counter_one: entity work.parameterizable_counter 
        generic map (LIMIT => 16)
        Port Map(
            clk => clk,
            rst => rst_btn,
            en => en1,
            count_out => count_out_debouncer
        );
    
    counter_two: entity work.parameterizable_counter 
        generic map (LIMIT => 16)
        Port Map(
            clk => clk,
            rst => rst_btn,
            en => en2,
            count_out => count_out_xilinx
        );  
        
    -- finally assign the led bits to the corresponding 4 bit counter outputs
    led(3 downto 0) <= STD_LOGIC_VECTOR(count_out_debouncer);
    led(7 downto 4) <= STD_LOGIC_VECTOR(count_out_xilinx);
    
end Behavioral;
