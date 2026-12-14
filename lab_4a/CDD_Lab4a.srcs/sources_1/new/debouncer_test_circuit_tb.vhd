library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity debouncer_test_circuit_tb is
end debouncer_test_circuit_tb;

architecture Behavioral of debouncer_test_circuit_tb is
    
    -- signal and constant declaration
    constant clk_period: time := 10 ns;
    signal clk, en_btn, rst_btn: STD_LOGIC := '0'; -- initialises all values to 0
    
begin

    -- UUT instantiation goes here
    UUT: entity work.debouncer_test_circuit 
    generic map (DEBOUNCE_LIMIT => 6)
    port map(
        clk => clk,
        en_btn => en_btn,
        rst_btn => rst_btn
    );
    
    -- define the clk process
    clk_process: process
    begin
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
    end process clk_process;
    
    -- define the test process
    test: process
    begin
        -- test strategy
        -- essentially the test strategy is to try button presses shorter than the required cycles
        -- then try button presses longer than the required cycles
        
        -- wait 100ns
        wait for 100 ns;
        
        -- perform reset sequence
        rst_btn <= '0';
        wait for clk_period;
        rst_btn <= '1';
        wait for clk_period;
        rst_btn <= '0';
        
       -- perform test
       
        -- hold for 4 
        en_btn <= '1';
        wait for clk_period*4;
        en_btn <= '0';
        wait for clk_period;
        
        -- hold for 5
        en_btn <= '1';
        wait for clk_period*5;
        en_btn <= '0';
        wait for clk_period;
        
        -- hold for 6
        en_btn <= '1';
        wait for clk_period*6;
        en_btn <= '0';
        wait for clk_period;        
        
        -- hold for 9
        en_btn <= '1';
        wait for clk_period*9;
        en_btn <= '0';
        wait for clk_period;
        
        -- hold for 10
        en_btn <= '1';
        wait for clk_period*10;
        en_btn <= '0';
        wait for clk_period;
        
        -- wait indefinitely
        wait;
    end process test;
    
    
end Behavioral;
