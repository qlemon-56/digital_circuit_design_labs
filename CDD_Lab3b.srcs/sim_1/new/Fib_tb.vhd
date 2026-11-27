library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Fib_tb is

end Fib_tb;

architecture Behavioral of Fib_tb is
    
    signal nxt, rst, clk: STD_LOGIC;
    signal fib_out: STD_LOGIC_VECTOR (15 downto 0);
    constant clk_period: time := 10ns;
    
begin
    -- UUT instantiation
    UUT: entity work.Fibonacci_wrapper Port Map(
        clk => clk,
        nxt => nxt,
        rst => rst,
        fib_out => fib_out
        );
    
    -- clk process
    clk_process: process 
    begin
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
    end process clk_process;
    
    -- test process
    test: process
    begin
        -- NOTE: debouncer inputs (en, rst) need to be high for at least 2 clk cylces to trigger them
        -- initialise all values to 0
        nxt <= '0';
        rst <= '0';
        -- wait for 100ns
        wait for 100ns;
        
        -- do synchronisation
        wait until falling_edge(clk);
        
        -- do the global reset sequence        
        wait for clk_period;
        rst <= '1';
        wait for clk_period*2;
        rst <= '0';
        
        -- reset sequence ends
        
        -- can finally begin testing
        
        
        wait for 5*clk_period;
        -- press 1: IDLE -> GEN_0
        nxt <= '1';
        wait for clk_period*2;   -- hold
        nxt <= '0';
        wait for clk_period*2;   -- release
        
        -- press 2:
        nxt <= '1';
        wait for clk_period*2;   -- hold
        nxt <= '0';
        wait for clk_period*2;   -- release
        
        
        -- press 3
        nxt <= '1';
        wait for clk_period*2;   -- hold
        nxt <= '0';
        wait for clk_period*2;   -- release
        
        for i in 0 to 28 loop
            nxt <= '1';
            wait for clk_period*2;   -- hold
            nxt <= '0';
            wait for clk_period*2;   -- release
                
        end loop;
        
        
        -- test reset while its counting
        rst <= '1';
        wait for clk_period*2;
        rst <= '0';
        
        
        -- another loop to test counting after the reset
        for i in 0 to 12 loop
        
            nxt <= '1';
            wait for clk_period*2;   -- hold
            nxt <= '0';
            wait for clk_period*2;   -- release
            
        end loop;
        
        
        wait;     
                
    end process test;
end Behavioral;
