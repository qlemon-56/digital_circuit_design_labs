library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DEBOUNCER_tb is
--  Port ( );
end DEBOUNCER_tb;

architecture Behavioral of DEBOUNCER_tb is
    
    signal sig, sig_deb, clk: STD_LOGIC;
    constant clk_period: time := 10ns;
    
begin
    
    -- UUT instantiation and port mapping
    UUT: entity work.DEBOUNCER
        Port Map(
            sig => sig,
            sig_deb => sig_deb,
            clk => clk        
        );
    
    -- clk process
    clk_process: process
    begin
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
    end process clk_process;
    
    test: process
    begin
        
        -- need to wait for 100ns
        wait for 100ns;
        
        -- then do reset sequence and initialise all vars to 0
        sig <= '0';
        
        
        
    end process test;

end Behavioral;
