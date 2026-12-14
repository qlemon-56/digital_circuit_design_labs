library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity parameterizable_full_adder is
    Generic (N: NATURAL:= 1);
    Port ( A, B : in STD_LOGIC_VECTOR (N-1 downto 0);
           S : out STD_LOGIC_VECTOR (N-1 downto 0);
           Cout : out STD_LOGIC;
           Cin : in STD_LOGIC);
end parameterizable_full_adder;

architecture Behavioral of parameterizable_full_adder is
    
    -- declare internal signals    
    signal carry: STD_LOGIC_VECTOR(N downto 0);
    
begin

    full_adder_bank: for i in 0 to N-1 generate
        one_bit_FA: entity work.one_bit_full_adder
        Port map(
            addend0 => A(i),
            addend1 => B(i),
            carry_in => carry(i),
            carry_out => carry(i+1),
            sum => S(i)
        );
        
    end generate;
    
    -- do something
    carry(0) <= Cin;
    Cout <= carry(N);

end Behavioral;
