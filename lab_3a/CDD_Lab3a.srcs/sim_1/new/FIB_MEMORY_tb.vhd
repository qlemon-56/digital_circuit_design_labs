library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- no need for entity definition
entity FIB_MEMORY_tb is
end FIB_MEMORY_tb;

architecture Behavioral of FIB_MEMORY_tb is
    signal clk, rst, count: STD_LOGIC;
    constant clk_period: time := 10ns;
begin
    
    -- UUT instantiation
    UUT: entity work.FIB_MEMORY Port Map(
        clk => clk, 
        rst => rst, 
        count => count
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
    test_process: process
    begin
        -- NOTE: debouncer inputs (en, rst) need to be high for at least 2 clk cylces to trigger them
        
        -- wait for 100ns
        wait for 100ns;
        
        -- do synchronisation
        wait until falling_edge(clk);
        
        -- do the global reset sequence and initialise all values to 0
        count <= '0';
        rst <= '0';
        wait for clk_period;
        rst <= '1';
        wait for clk_period*2;
        rst <= '0';
        
        -- reset sequence ends
        
        -- can finally begin testing
        
        -- set count high for 20 clk periods
        
        for i in 0 to 20 loop
            count <= '1';
            wait for clk_period*2;
            count <= '0';
            wait for clk_period;
        end loop;
        
        -- do reset
        rst <= '0';
        wait for clk_period;
        rst <= '1';
        wait for clk_period*2;
        rst <= '0';
        
        for i in 0 to 10 loop
            count <= '1';
            wait for clk_period*2;
            count <= '0';
            wait for clk_period;
        end loop;
        
        
        wait;
    end process test_process;    

end Behavioral;
