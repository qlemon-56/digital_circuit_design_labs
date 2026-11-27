library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Minimal debouncer circuit as defined by Xilinx in its documentation.
-- The circuit performs the double function of debouncer and edge detector.
-- All inputs on the Sig input are ignored unless they are high for at least
-- two rising edges of the clock (debouncing).
-- The output is high for exactly one clock cycle irrespective of the duration
-- of the (non-ignored) input pulses (edge detection), with a two-cycle delay
-- with respect to the input.

entity Debouncer is
 Port ( 
     CLK : in STD_LOGIC;
     Sig : in STD_LOGIC; -- Input signal
     Deb_Sig : out STD_LOGIC -- Output signal (debounced)
     ); 
end Debouncer;

architecture Behavioral of Debouncer is

-- Internal signals
signal Q0, Q1, Q2 : STD_LOGIC;

begin

-- The circuit is implemented as three D-type FFs connected in series
-- (rising edge, no reset)
    process (CLK) is
    begin
        if rising_edge(CLK) then
            Q0 <= Sig;
            Q1 <= Q0;
            Q2 <= Q1;
        end if;
    end process;
    
-- The ouput goes high when the outputs of the FFs are 110
-- The 11 in the first two FFs implements the debouncing feature
-- The 0 in the third FF implements the edge detection

Deb_Sig <= Q0 and Q1 and (not Q2);

end Behavioral;