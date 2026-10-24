library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DEBOUNCER is
    Port ( sig : in STD_LOGIC;
           clk : in STD_LOGIC;
           sig_deb : out STD_LOGIC);
end DEBOUNCER;

architecture Behavioral of DEBOUNCER is
    
    -- declare internal signals here
    signal bit0, bit1, bit2: STD_LOGIC;    
    
begin
    
    -- seems no need to name the process here because we have only one
    process (CLK) is
    begin
        if (rising_edge(CLK)) then 
            -- essentially three DtypeFFs in series
            bit0 <= sig;
            bit1 <= bit0;
            bit2 <= bit1;
        end if;
    end process;
    
    -- finally set the output to the int signal
    
    -- sig_deb is 1 when bits are 110
    sig_deb <= bit0 and bit1 and (not bit2);

end Behavioral;
