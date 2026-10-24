library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity COUNT_tb is

end COUNT_tb;

architecture Behavioral of COUNT_tb is
    signal en, rst, clk: STD_LOGIC;
    signal counter_units_out : UNSIGNED(3 downto 0);
    signal counter_tens_out: UNSIGNED(3 downto 0);
    constant clk_period: time := 10ns;
begin
    
    -- UUT instantiation
    UUT: entity work.COUNT
        -- do port maping within the UUT instantiation
        
        Port Map(
            en => en,
            clk => clk,
            rst => rst,
            counter_units_out => counter_units_out,
            counter_tens_out => counter_tens_out
        );
    
    -- clk process
    clk_process : process 
    begin
    
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
        
    end process clk_process;

    -- test process
    test: process
    begin
        -- always wait for 100 ns before starting
        wait for 100ns;
        
        -- do reset sequence and initialise all variables to 0
        en <= '0';
        rst <= '0';
        wait for clk_period;
        
        rst <= '1';
        wait for clk_period;
        
        rst <= '0';
        -- reset sequence ends
        
        en <= '1';
        
        wait;
        
    end process test;
    
end Behavioral;
