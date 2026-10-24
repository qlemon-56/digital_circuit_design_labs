library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TENS_SEVEN_SEGMENT_DISPLAY_tb is
--  Port ( );
end TENS_SEVEN_SEGMENT_DISPLAY_tb;

architecture Behavioral of TENS_SEVEN_SEGMENT_DISPLAY_tb is
    signal pb_1, pb_2, osc: STD_LOGIC;
    constant clk_period: time := 10ns;
begin
    
    
    -- do uut instantiation
    UUT: entity work.TENS_SEVEN_SEGMENT_DISPLAY 
    -- do port mapping here
        Port Map(
            pb_1 => pb_1,
            pb_2 => pb_2,
            osc => osc
        );
        
     -- define clk process
     clk_process: process 
     begin
        osc <= '0';
        wait for clk_period/2;
        osc <= '1';
        wait for clk_period/2;
     end process clk_process;
     
     -- define test process
     
     test: process
     begin
        
        -- wait for 100ns
        wait for 100ns;
        
        -- initialise vals to 0
        pb_1 <= '0';
        pb_2 <= '0';
        
        wait for clk_period;
        pb_2 <= '1';
        wait for clk_period*2;
        pb_2 <= '0';
        
        -- increment the counter to 100
        pulse_count: for i in 0 to 99 loop
            pb_1 <= '1';
            wait for clk_period*2;
            pb_1 <= '0';
            wait for clk_period*2;
        end loop pulse_count;
        
        -- test reset
        wait for clk_period;
        pb_2 <= '1';
        
        
        wait;
     end process test;
     

end Behavioral;
