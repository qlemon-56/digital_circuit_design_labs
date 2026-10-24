library IEEE;
use IEEE.NUMERIC_STD.ALL;

entity DECODER is
    Port ( decoder_input : in UNSIGNED(3 downto 0);
           decoder_output : out UNSIGNED(6 downto 0));
end DECODER;

architecture Behavioral of DECODER is

begin
    
    decoder_output <= "1111110" when decoder_input = "0000" else -- 0
        "0110000" when decoder_input = "0001" else -- 1
        "1101101" when decoder_input = "0010" else -- 2
        "1111001" when decoder_input = "0011" else -- 3 
        "0110011" when decoder_input = "0100" else -- 4
        "1011011" when decoder_input = "0101" else -- 5
        "1011111" when decoder_input = "0110" else -- 6
        "1110000" when decoder_input = "0111" else -- 7
        "1111111" when decoder_input = "1000" else -- 8
        "1111011" when decoder_input = "1001" else -- 9
        "1001111"; -- displays E

end Behavioral;
